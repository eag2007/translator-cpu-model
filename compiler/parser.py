from dataclasses import dataclass
from typing import cast

from compiler.lexer import Token, TokenType


class Expr:
    """Базовый класс-родитель выражения, задает общий тип"""


@dataclass
class PrognExpr(Expr):
    body: list[Expr]


@dataclass
class DiExpr(Expr):
    pass


@dataclass
class EiExpr(Expr):
    pass


@dataclass
class StringAllocExpr(Expr):
    size: Expr


@dataclass
class GetCharExpr(Expr):
    address: Expr
    index: Expr


@dataclass
class SetCharExpr(Expr):
    address: Expr
    index: Expr
    value: Expr


@dataclass
class PrintCharExpr(Expr):
    value: Expr


@dataclass
class ArrayExpr(Expr):
    size: Expr


@dataclass
class ArrayGetExpr(Expr):
    address: Expr
    index: Expr


@dataclass
class ArraySetExpr(Expr):
    address: Expr
    index: Expr
    value: Expr


@dataclass
class NumberExpr(Expr):
    """Класс выражения числа
    :var value:         число
    """

    value: int


@dataclass
class StringExpr(Expr):
    """Класс выражения строки
    :var value:         строка
    """

    value: str


@dataclass
class IdentifierExpr(Expr):
    """Класс выражения идентификатора (переменной)
    :var name:          название переменной
    """

    name: str


@dataclass
class BinaryExpr(Expr):
    """Класс выражения бинарной операции
    :var operation:     операция
    :var left:          Expr выражение, левый операнд
    :var right:         Expr выражение, правый операнд
    """

    operation: str
    left: Expr
    right: Expr


@dataclass
class SetExpr(Expr):
    """Класс выражения объявления и изменения переменной
    :var target:        IdentifierExpr выражение, переменная
    :var value:         Expr выражение, значение переменной"""

    target: IdentifierExpr
    value: Expr


@dataclass
class IfExpr(Expr):
    """Класс выражения ветвления выражений
    :var condition:     Expr выражение, условие
    :var body:          list[Expr] выражения, тело если условие верное
    :var else_body:     list[Expr] | None выражение, тело если условие неверное или если блока else нет"""

    condition: Expr
    body: list[Expr]
    else_body: list[Expr] | None


@dataclass
class WhileExpr(Expr):
    """Класс выражение цикла
    :var condition:     Expr выражение, условие
    :var body:          list[Expr] выражений, тело цикла
    """

    condition: Expr
    body: list[Expr]


@dataclass
class RepeatExpr(Expr):
    """Класс выражение цикла со счётчиком
    :var count:     Expr выражение, счётчик
    :var body:          list[Expr] выражений, тело цикла
    """

    count: Expr
    body: list[Expr]


@dataclass
class FuncCallExpr(Expr):
    """Класс выражение вызова функции
    :var name:      имя функции
    :var args:      list[Expr] выражений, список аргументов функции
    """

    name: str
    args: list[Expr]


@dataclass
class DefuncExpr(Expr):
    """Класс объявления функции
    :var name:      имя функции
    :var params:    list[IdentifierExpr] выражений, список аргументов функции
    :var body:      list[Expr] выражений, тело функции"""

    name: str
    params: list[IdentifierExpr]
    body: list[Expr]


@dataclass
class InputExpr(Expr):
    """Класс выражения ввода значения
    :var size: размер считываемой строки или None для 32-битного числа
    """

    size: Expr | None


@dataclass
class PrintStringExpr(Expr):
    """Класс выражения вывода строки"""

    value: Expr


@dataclass
class PrintNumberExpr(Expr):
    """Класс выражения вывода числа"""

    value: Expr


@dataclass
class DoExpr(Expr):
    variable: IdentifierExpr
    init: Expr
    step: Expr
    condition: Expr
    result: Expr | None
    body: list[Expr]


class Parser:
    """Класс создающий AST дерево из токенов"""

    def __init__(self):
        """Инициализируем поля парсера
        :var self.tokens:               список токенов
        :var self.position:             текущая позиция
        :var self.len_tokens:           длина списка токенов
        :var self.trees:                список деревий, Expr выражений"""
        self.tokens: list[Token] = []
        self.position = 0
        self.len_tokens = 0
        self.trees = []

    def load_tokens(self, tokens: list[Token]) -> None:
        """Загружает токены в парсер
        :var tokens:                    список токенов
        :return None
        """
        self.tokens = tokens
        self.len_tokens = len(self.tokens)
        self.position = 0
        self.trees = []

    def parse(self):
        """Создает дерево и возвращает его
        :return self.tress:             list[Expr] полученный после парсинга токенов
        """
        self.__made_trees()
        return self.trees

    def __made_trees(self):
        """Создает деревья выражений из оставшихся токенов и добавляет их в self.trees
        :return None
        """
        while self.position < self.len_tokens:
            self.trees.append(self.__parse_expr())

    def __get_token(self) -> Token:
        """Возвращает текущий токен и перемещает позицию на следующий
        :return token:          текущий токен
        """
        token = self.tokens[self.position]
        self.position += 1
        return token

    def __parse_expr(self) -> Expr:
        """Возвращает текущий токен и перемещает позицию на следующий
        :return token:          текущий токен
        """
        token = self.__get_token()

        if token.type == TokenType.NUMBER:
            return NumberExpr(cast(int, token.value))

        elif token.type == TokenType.STRING:
            return StringExpr(cast(str, token.value))

        elif token.type == TokenType.IDENTIFIER:
            return IdentifierExpr(cast(str, token.value))

        elif token.type == TokenType.LBRACKET:
            token = self.__get_token()

            if token.type in [
                TokenType.PLUS,
                TokenType.MINUS,
                TokenType.MULT,
                TokenType.DIV,
                TokenType.EQUALS,
                TokenType.NOTEQUALS,
                TokenType.LEFT,
                TokenType.RIGHT,
                TokenType.LEFTEQ,
                TokenType.RIGHTEQ,
                TokenType.MOD,
            ]:
                return self.__parse_bin(token)

            elif token.type == TokenType.SET:
                return self.__parse_set(token)

            elif token.type == TokenType.INPUT:
                return self.__parse_input(token)

            elif token.type == TokenType.PRINT_STRING:
                return self.__parse_print_string(token)

            elif token.type == TokenType.PRINT_NUMBER:
                return self.__parse_print_number(token)

            elif token.type == TokenType.IF:
                return self.__parse_if(token)

            elif token.type == TokenType.REPEAT:
                return self.__parse_repeat(token)

            elif token.type == TokenType.DO:
                return self.__parse_do(token)

            elif token.type == TokenType.WHILE:
                return self.__parse_while(token)

            elif token.type == TokenType.DEFUNC:
                return self.__parse_defunc(token)

            elif token.type == TokenType.PROGN:
                return self.__parse_progn(token)

            elif token.type == TokenType.IDENTIFIER:
                return self.__parse_function(token)

            elif token.type == TokenType.ARRAY:
                return self.__parse_array(token)

            elif token.type == TokenType.AGET:
                return self.__parse_aget(token)

            elif token.type == TokenType.ASET:
                return self.__parse_aset(token)

            elif token.type == TokenType.STRING_ALLOC:
                return self.__parse_string_alloc(token)

            elif token.type == TokenType.GETCHAR:
                return self.__parse_getchar(token)

            elif token.type == TokenType.SETCHAR:
                return self.__parse_setchar(token)

            elif token.type == TokenType.PRINT_CHAR:
                return self.__parse_print_char(token)

            elif token.type == TokenType.EI:
                self.__parse_no_args()
                return EiExpr()

            elif token.type == TokenType.DI:
                self.__parse_no_args()
                return DiExpr()

            raise SyntaxError(f"Неизвестное выражение: {token}")
        raise SyntaxError(f"Неизвестное выражение: {token}")

    def __parse_no_args(self) -> None:
        token = self.__get_token()

        if token.type != TokenType.RBRACKET:
            raise SyntaxError("_di и _ei не принимают аргументов")

    def __parse_bin(self, operation) -> BinaryExpr:
        """Разбирает два операнда бинарной операции и проверяет закрывающую скобку
        :var operation:             токен бинарной операции
        :return BinaryExpr:         выражение бинарной операции
        """
        left = self.__parse_expr()
        right = self.__parse_expr()

        is_closing = self.__get_token()

        if is_closing.type != TokenType.RBRACKET:
            raise SyntaxError("Скобка не закрыта")

        return BinaryExpr(operation.value, left, right)

    def __parse_set(self, _) -> SetExpr:
        """Разбирает имя переменной и ее значение, проверяет закрывающую скобку
        :var _:                     токен set, не используется
        :return SetExpr:            выражение объявления или изменения переменной
        """
        target = self.__get_token()

        if target.type != TokenType.IDENTIFIER:
            raise SyntaxError("Переменная названа не правильно")

        value = self.__parse_expr()
        is_closing = self.__get_token()

        if is_closing.type != TokenType.RBRACKET:
            raise SyntaxError("Скобка не закрыта")

        return SetExpr(IdentifierExpr(cast(str, target.value)), value)

    def __parse_input(self, _) -> InputExpr:
        """Проверяет закрывающую скобку и создает выражение ввода
        :var _:                     токен input, не используется
        :return InputExpr:          выражение ввода значения
        """

        if self.tokens[self.position].type == TokenType.RBRACKET:
            self.__get_token()
            return InputExpr(None)

        opening = self.__get_token()
        if opening.type != TokenType.LSBRACKET:
            raise SyntaxError("Ожидалась квадратная скобка")

        size = self.__parse_expr()
        closing = self.__get_token()

        if closing.type != TokenType.RSBRACKET:
            raise SyntaxError("Квадратная скобка не закрыта")

        is_closing = self.__get_token()

        if is_closing.type != TokenType.RBRACKET:
            raise SyntaxError("Скобка input не закрыта")

        return InputExpr(size)

    def __parse_print_string(self, _) -> PrintStringExpr:
        """Разбирает выводимую строку и проверяет закрывающую скобку
        :var _:                     токен print_string, не используется
        :return PrintExpr:          выражение вывода значения
        """
        value = self.__parse_expr()
        is_closing = self.__get_token()

        if is_closing.type != TokenType.RBRACKET:
            raise SyntaxError("Скобка не закрыта")

        return PrintStringExpr(value)

    def __parse_print_number(self, _) -> PrintNumberExpr:
        """Разбирает код выводимого числа и проверяет закрывающую скобку
        :var _:                     токен print_number, не используется
        :return PrintChrExpr:       выражение вывода символа
        """
        value = self.__parse_expr()
        is_closing = self.__get_token()

        if is_closing.type != TokenType.RBRACKET:
            raise SyntaxError("Скобка не закрыта")

        return PrintNumberExpr(value)

    def __parse_progn(self, _) -> PrognExpr:
        """Группирует expression в последовательность
        :var _:                     токен progn, не используется
        :return PrognExpr:          выражение группирование действий
        """
        expressions: list[Expr] = []

        while self.position < self.len_tokens:
            if self.tokens[self.position].type == TokenType.RBRACKET:
                self.__get_token()
                return PrognExpr(expressions)

            expressions.append(self.__parse_expr())

        raise SyntaxError("Скобка progn не закрыта")

    def __parse_if(self, _) -> IfExpr:
        """Разбирает условие, тело if и блок else при его наличии
        :var _:                     токен if, не используется
        :return IfExpr:             выражение ветвления, else_body равно None если блока else нет
        """
        condition = self.__parse_expr()

        body = [self.__parse_expr()]
        else_body = None

        if self.position >= self.len_tokens:
            raise SyntaxError("Скобка if не закрыта")

        if self.tokens[self.position].type != TokenType.RBRACKET:
            else_body = [self.__parse_expr()]

        if self.position >= self.len_tokens:
            raise SyntaxError("Скобка if не закрыта")

        is_closing = self.__get_token()

        if is_closing.type != TokenType.RBRACKET:
            raise SyntaxError("Скобка if не закрыта")

        return IfExpr(condition, body, else_body)

    def __parse_function(self, name: Token) -> FuncCallExpr:
        """Разбирает вызов функции без funcall
        :var name:                  токен имени функции
        :return FuncCallExpr:       выражение вызова функции
        """
        args = []

        while self.tokens[self.position].type != TokenType.RBRACKET:
            args.append(self.__parse_expr())

        self.__get_token()

        return FuncCallExpr(cast(str, name.value), args)

    def __parse_defunc(self, _) -> DefuncExpr:
        """Разбирает имя функции, список параметров, тело и проверяет закрывающую скобку
        :var _:                     токен defunc, не используется
        :return DefuncExpr:         выражение объявления функции
        """
        name = self.__get_token()

        if name.type != TokenType.IDENTIFIER:
            raise SyntaxError("Неправильное имя функции")

        opening = self.__get_token()

        if opening.type != TokenType.LBRACKET:
            raise SyntaxError("Неправильно заданы параметры")

        params = []

        while self.tokens[self.position].type != TokenType.RBRACKET:
            param = self.__get_token()

            if param.type != TokenType.IDENTIFIER:
                raise SyntaxError("Неправильное имя параметра")

            params.append(IdentifierExpr(cast(str, param.value)))

        self.__get_token()

        body: list[Expr] = []

        while self.position < self.len_tokens:
            if self.tokens[self.position].type == TokenType.RBRACKET:
                self.__get_token()
                return DefuncExpr(cast(str, name.value), params, body)

            body.append(self.__parse_expr())

        raise SyntaxError("Функция не закрыта")

    def __parse_while(self, _) -> WhileExpr:
        """Разбирает условие и тело цикла while
        :var _:                     токен while, не используется
        :return WhileExpr:          выражение цикла с условием
        """
        condition = self.__parse_expr()
        body: list[Expr] = []

        while self.position < self.len_tokens:
            if self.tokens[self.position].type == TokenType.RBRACKET:
                self.__get_token()
                return WhileExpr(condition, body)

            body.append(self.__parse_expr())

        raise SyntaxError("Скобка while не закрыта")

    def __parse_do(self, _) -> DoExpr:
        """Разбирает переменную, условие завершения и тело цикла do
        :var _:                     токен do, не используется
        :return DoExpr:             выражение цикла do
        """
        opening = self.__get_token()
        if opening.type != TokenType.LBRACKET:
            raise SyntaxError("Ожидался список переменных do")

        opening = self.__get_token()
        if opening.type != TokenType.LBRACKET:
            raise SyntaxError("Ожидалось описание переменной do")

        variable_token = self.__get_token()
        if variable_token.type != TokenType.IDENTIFIER:
            raise SyntaxError("Неправильное имя переменной do")

        variable = IdentifierExpr(cast(str, variable_token.value))
        init = self.__parse_expr()
        step: Expr = IdentifierExpr(variable.name)

        if (
            self.position < self.len_tokens
            and self.tokens[self.position].type != TokenType.RBRACKET
        ):
            step = self.__parse_expr()

        is_closing = self.__get_token()
        if is_closing.type != TokenType.RBRACKET:
            raise SyntaxError("Описание переменной do не закрыто")

        is_closing = self.__get_token()
        if is_closing.type != TokenType.RBRACKET:
            raise SyntaxError("Список переменных do не закрыт")

        opening = self.__get_token()
        if opening.type != TokenType.LBRACKET:
            raise SyntaxError("Ожидалось условие завершения do")

        condition = self.__parse_expr()
        result = None

        if (
            self.position < self.len_tokens
            and self.tokens[self.position].type != TokenType.RBRACKET
        ):
            result = self.__parse_expr()

        is_closing = self.__get_token()
        if is_closing.type != TokenType.RBRACKET:
            raise SyntaxError("Условие завершения do не закрыто")

        body: list[Expr] = []

        while (
            self.position < self.len_tokens
            and self.tokens[self.position].type != TokenType.RBRACKET
        ):
            body.append(self.__parse_expr())

        if self.position >= self.len_tokens:
            raise SyntaxError("Цикл do не закрыт")

        is_closing = self.__get_token()
        if is_closing.type != TokenType.RBRACKET:
            raise SyntaxError("Цикл do не закрыт")

        return DoExpr(variable, init, step, condition, result, body)

    def __parse_repeat(self, _) -> RepeatExpr:
        """Разбирает количество повторений, тело цикла repeat и проверяет закрывающую скобку
        :var _:                     токен repeat, не используется
        :return RepeatExpr:         выражение цикла со счетчиком
        """
        count = self.__parse_expr()
        body: list[Expr] = []

        while (
            self.position < self.len_tokens
            and self.tokens[self.position].type != TokenType.RBRACKET
        ):
            body.append(self.__parse_expr())

        if self.position >= self.len_tokens:
            raise SyntaxError("Скобка repeat не закрыта")

        is_closing = self.__get_token()
        if is_closing.type != TokenType.RBRACKET:
            raise SyntaxError("Скобка repeat не закрыта")

        return RepeatExpr(count, body)

    def __parse_array(self, _) -> ArrayExpr:
        size = self.__parse_expr()
        is_closing = self.__get_token()

        if is_closing.type != TokenType.RBRACKET:
            raise SyntaxError("Скобка array не закрыта")

        return ArrayExpr(size)

    def __parse_aget(self, _) -> ArrayGetExpr:
        address = self.__parse_expr()
        index = self.__parse_expr()
        is_closing = self.__get_token()

        if is_closing.type != TokenType.RBRACKET:
            raise SyntaxError("Скобка aget не закрыта")

        return ArrayGetExpr(address, index)

    def __parse_aset(self, _) -> ArraySetExpr:
        address = self.__parse_expr()
        index = self.__parse_expr()
        value = self.__parse_expr()
        is_closing = self.__get_token()

        if is_closing.type != TokenType.RBRACKET:
            raise SyntaxError("Скобка aset не закрыта")

        return ArraySetExpr(address, index, value)

    def __parse_string_alloc(self, _) -> StringAllocExpr:
        size = self.__parse_expr()
        is_closing = self.__get_token()

        if is_closing.type != TokenType.RBRACKET:
            raise SyntaxError("Скобка string не закрыта")

        return StringAllocExpr(size)

    def __parse_getchar(self, _) -> GetCharExpr:
        address = self.__parse_expr()
        index = self.__parse_expr()
        is_closing = self.__get_token()

        if is_closing.type != TokenType.RBRACKET:
            raise SyntaxError("Скобка getchar не закрыта")

        return GetCharExpr(address, index)

    def __parse_setchar(self, _) -> SetCharExpr:
        address = self.__parse_expr()
        index = self.__parse_expr()
        value = self.__parse_expr()
        is_closing = self.__get_token()

        if is_closing.type != TokenType.RBRACKET:
            raise SyntaxError("Скобка setchar не закрыта")

        return SetCharExpr(address, index, value)

    def __parse_print_char(self, _) -> PrintCharExpr:
        value = self.__parse_expr()
        is_closing = self.__get_token()

        if is_closing.type != TokenType.RBRACKET:
            raise SyntaxError("Скобка print_char не закрыта")

        return PrintCharExpr(value)
