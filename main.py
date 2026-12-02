import argparse
import ast
import sys
from pathlib import Path
from pprint import pprint

from compiler.binary import binary_function
from compiler.compile import Compile
from compiler.lexer import Lexer
from compiler.parser import Parser
from hardware.machine import Machine

OUTPUT_DIRS = ("asm", "bin", "expressions", "hex", "logs", "tokens", "results")


def prepare_output():
    output_path = Path("output")

    for directory in OUTPUT_DIRS:
        (output_path / directory).mkdir(parents=True, exist_ok=True)


def clear_output():
    output_path = Path("output")

    if output_path.exists():
        for path in sorted(output_path.rglob("*"), reverse=True):
            if path.is_file():
                path.unlink()
            elif path.is_dir():
                path.rmdir()

    print("папка output очищена")


def compile_program(source_path: Path, bin_path: Path):
    name = source_path.stem

    asm_path = Path("output/asm") / f"{name}.asm"
    expressions_path = Path("output/expressions") / f"{name}.conf"
    hex_path = Path("output/hex") / f"{name}.hex"
    tokens_path = Path("output/tokens") / f"{name}.conf"

    bin_path.parent.mkdir(parents=True, exist_ok=True)

    system_source = Path("compiler/system.lisp").read_text(encoding="utf-8")
    program_source = source_path.read_text(encoding="utf-8")

    lexer = Lexer()
    lexer.load_source(system_source + "\n" + program_source)
    tokens = lexer.get_tokens()

    with open(tokens_path, "w", encoding="utf-8") as file:
        pprint(tokens, stream=file, width=80, sort_dicts=False)

    program_parser = Parser()
    program_parser.load_tokens(tokens)
    ast_tree = program_parser.parse()

    with open(expressions_path, "w", encoding="utf-8") as file:
        pprint(ast_tree, stream=file, width=80, sort_dicts=False)

    compiler = Compile()
    compiler.load_ast(ast_tree)

    data = compiler.get_data()
    instructions = compiler.get_instructions()

    with open(asm_path, "w", encoding="utf-8") as file:
        for i in data:
            print(f"{i[0]:<24} {' '.join(i[1:])}".rstrip(), file=file)

        for i in instructions:
            if i[0].endswith(":"):
                print(i[0], file=file)
            else:
                print(f"    {i[0]:<8} {' '.join(i[1:])}".rstrip(), file=file)

    binary_function(data, instructions, bin_path, hex_path)

    return bin_path


def simulate_program(
    bin_path: Path,
    input_path: str | None,
    pipeline: bool,
    log_path: Path | None = None,
    result_path: Path | None = None,
):
    name = bin_path.stem

    if log_path is None:
        log_path = Path("output/logs") / f"{name}.log"

    if result_path is None:
        result_path = Path("output/results") / f"{name}.text"

    log_path.parent.mkdir(parents=True, exist_ok=True)
    result_path.parent.mkdir(parents=True, exist_ok=True)

    input_schedule = []

    if input_path:
        input_text = Path(input_path).read_text(encoding="utf-8")
        input_schedule = ast.literal_eval(input_text)

    log_path.write_text("", encoding="utf-8")

    machine = Machine(
        log_path,
        result_path,
        input_schedule,
        pipeline,
    )

    machine.load_program(bin_path)
    machine.run()


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Транслятор Lisp и модель процессора")

    parser.add_argument(
        "command",
        help="compile, simulate, run, clear или путь к исходному файлу",
    )

    parser.add_argument(
        "path",
        nargs="?",
        help="путь к исходному или бинарному файлу",
    )

    parser.add_argument(
        "--input",
        help="файл расписания ввода",
    )

    parser.add_argument(
        "--output",
        help="путь для сохранения бинарного машинного кода",
    )

    parser.add_argument(
        "--pipeline",
        nargs="?",
        const="True",
        default="False",
        choices=("True", "False"),
        help="True — с конвейером, False — без конвейера",
    )

    parser.add_argument(
        "--log",
        help="путь для журнала работы процессора",
    )

    parser.add_argument(
        "--result",
        help="путь для результата моделирования",
    )

    args = parser.parse_args()

    command = args.command
    path = args.path

    if command == "clear":
        clear_output()
        sys.exit()

    mode = command not in ("compile", "simulate", "run")

    if mode:
        if path is not None:
            parser.error("лишний позиционный аргумент")
        path = command
        command = "run"

    if path is None:
        parser.error(f"для режима {command} необходимо указать файл")

    if command == "simulate" and args.output:
        parser.error("--output доступен только для compile и run")

    prepare_output()

    pipeline_enabled = args.pipeline == "True"

    log_path = Path(args.log) if args.log else None
    result_path = Path(args.result) if args.result else None

    if command == "compile":
        source_path = Path(path)

        bin_path = (
            Path(args.output)
            if args.output
            else Path("output/bin") / f"{source_path.stem}.bin"
        )

        compile_program(source_path, bin_path)
        print(f"Машинный код сохранён: {bin_path}")

    elif command == "simulate":
        bin_path = Path(path)

        simulate_program(
            bin_path,
            args.input,
            pipeline_enabled,
            log_path,
            result_path,
        )

    elif command == "run":
        source_path = Path(path)

        bin_path = (
            Path(args.output)
            if args.output
            else Path("output/bin") / f"{source_path.stem}.bin"
        )

        compile_program(source_path, bin_path)

        simulate_program(
            bin_path,
            args.input,
            pipeline_enabled,
            log_path,
            result_path,
        )
