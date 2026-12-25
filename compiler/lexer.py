from dataclasses import dataclass
from enum import Enum, auto
from typing import ClassVar


class TokenType(Enum):
    """Класс Enum содержащий все типы морфем в языке"""

    LBRACKET = auto()
    RBRACKET = auto()

    NUMBER = auto()
    STRING = auto()
    IDENTIFIER = auto()

    DEFUNC = auto()
    SET = auto()
    IF = auto()
    WHILE = auto()
    REPEAT = auto()
    DO = auto()
    PROGN = auto()

    INPUT = auto()
    PRINT_STRING = auto()
    PRINT_NUMBER = auto()

    ARRAY = auto()
    AGET = auto()
    ASET = auto()

    STRING_ALLOC = auto()
    GETCHAR = auto()
    SETCHAR = auto()
    PRINT_CHAR = auto()

    PLUS = auto()
    MINUS = auto()
    MULT = auto()
    DIV = auto()
    MOD = auto()

    EQUALS = auto()
    NOTEQUALS = auto()
    LEFT = auto()
    RIGHT = auto()
    LEFTEQ = auto()
    RIGHTEQ = auto()

    LSBRACKET = auto()
    RSBRACKET = auto()

    DI = auto()
    EI = auto()


@dataclass
class Token:
    """Класс токен - минимальная единициа, хранит в себе тип морфемы и эту морфему
    :var type:      одно из значений типов enum
    :var value:     сама морфема
    """

    type: TokenType
    value: object

    def __repr__(self) -> str:
        return f"Token({self.type.name}, {self.value!r})"


class Lexer:
    """Класс lexer разбивает текст на последовательность токенов морфем"""

    NUMBER_PATTERN = r"-?\d+"
    STRING_PATTERN = r'"[^"\\]*(?:\\.[^"\\]*)*"'
    IDENTIFIER_PATTERN = r"[a-zA-Z_][a-zA-Z0-9_]*"

    KEYWORDS: ClassVar[dict[str, TokenType]] = {
        "(": TokenType.LBRACKET,
        ")": TokenType.RBRACKET,
        # r"-?\d+": TokenType.NUMBER,
        # r"'[^'\\]*(?:\\.[^'\\]*)*'": TokenType.STRING,
        # r'[a-zA-Z_][a-zA-Z0-9_]*': TokenType.IDENTIFIER,
        "defunc": TokenType.DEFUNC,
        "set": TokenType.SET,
        "if": TokenType.IF,
        "while": TokenType.WHILE,
        "repeat": TokenType.REPEAT,
        "do": TokenType.DO,
        "progn": TokenType.PROGN,
        "input": TokenType.INPUT,
        "print_string": TokenType.PRINT_STRING,
        "print_number": TokenType.PRINT_NUMBER,
        "array": TokenType.ARRAY,
        "aget": TokenType.AGET,
        "aset": TokenType.ASET,
        "string": TokenType.STRING_ALLOC,
        "getchar": TokenType.GETCHAR,
        "setchar": TokenType.SETCHAR,
        "print_char": TokenType.PRINT_CHAR,
        "+": TokenType.PLUS,
        "-": TokenType.MINUS,
        "*": TokenType.MULT,
        "/": TokenType.DIV,
        "%": TokenType.MOD,
        "==": TokenType.EQUALS,
        "!=": TokenType.NOTEQUALS,
        ">": TokenType.LEFT,
        "<": TokenType.RIGHT,
        ">=": TokenType.LEFTEQ,
        "<=": TokenType.RIGHTEQ,
        "[": TokenType.LSBRACKET,
        "]": TokenType.RSBRACKET,
        "_di": TokenType.DI,
        "_ei": TokenType.EI,
    }

    def __init__(self) -> None:
        """Инициализация полей лексера
        :var self.source:               исходные данные (строка текста)
        :var self.len_source:           длина исходных данных
        :var self.position:             текущая позиция в исходных данных
        :var self.tokens:               список токенов полученных после разбиения
        """
        self.source: str = ""
        self.len_source: int = 0
        self.position: int = 0
        self.tokens: list[Token] = []

    def __made_tokens(self) -> None:
        """Парсит текст и создает токены
        :return None
        """
        while self.position < self.len_source:
            mask1 = self.source[self.position]
            mask2 = self.source[self.position : self.position + 2]
            mask3 = self.source[self.position : self.position + 3]
            mask4 = self.source[self.position : self.position + 4]
            mask5 = self.source[self.position : self.position + 5]
            mask6 = self.source[self.position : self.position + 6]
            mask7 = self.source[self.position : self.position + 7]
            mask10 = self.source[self.position : self.position + 10]
            mask12 = self.source[self.position : self.position + 12]

            if mask1 in [" ", "\t", "\n"]:
                self.position += 1

            elif (
                mask1 == "-"
                and self.position + 1 < self.len_source
                and self.source[self.position + 1].isdigit()
            ):
                end = self.position + 1

                while end < self.len_source and self.source[end].isdigit():
                    end += 1

                value = self.source[self.position : end]
                self.tokens.append(Token(TokenType.NUMBER, int(value)))
                self.position = end

            elif mask12 in ["print_string", "print_number"]:
                self.position += 12
                self.tokens.append(Token(self.KEYWORDS[mask12], mask12))

            elif mask10 in ["print_char"]:
                self.position += 10
                self.tokens.append(Token(self.KEYWORDS[mask10], mask10))

            elif mask7 in ["getchar", "setchar"]:
                self.position += 7
                self.tokens.append(Token(self.KEYWORDS[mask7], mask7))

            elif mask6 in ["repeat", "defunc", "string"]:
                self.position += 6
                self.tokens.append(Token(self.KEYWORDS[mask6], mask6))

            elif mask5 in ["while", "input", "array", "progn"]:
                self.position += 5
                self.tokens.append(Token(self.KEYWORDS[mask5], mask5))

            elif mask4 in ["aget", "aset"]:
                self.position += 4
                self.tokens.append(Token(self.KEYWORDS[mask4], mask4))

            elif mask3 in ["set", "_di", "_ei"]:
                self.position += 3
                self.tokens.append(Token(self.KEYWORDS[mask3], mask3))

            elif mask2 in ["if", "==", "<=", ">=", "!="]:
                self.position += 2
                self.tokens.append(Token(self.KEYWORDS[mask2], mask2))

            elif mask1 in ["-", "+", "*", "/", "(", ")", "<", ">", "%", "[", "]"]:
                self.position += 1
                self.tokens.append(Token(self.KEYWORDS[mask1], mask1))

            elif mask1 == '"':
                end = self.position + 1

                while end < self.len_source and self.source[end] != '"':
                    end += 1

                value = self.source[self.position + 1 : end].replace("\\n", "\n")
                self.tokens.append(Token(TokenType.STRING, value))
                self.position = end + 1

            elif mask1.isdigit():
                end = self.position

                while end < self.len_source and self.source[end].isdigit():
                    end += 1

                value = self.source[self.position : end]
                self.tokens.append(Token(TokenType.NUMBER, int(value)))
                self.position = end

            elif mask1.isalpha() or mask1 == "_":
                end = self.position

                while end < self.len_source and (
                    self.source[end].isalnum() or self.source[end] == "_"
                ):
                    end += 1

                value = self.source[self.position : end]
                token_type = self.KEYWORDS.get(value, TokenType.IDENTIFIER)
                self.tokens.append(Token(token_type, value))
                self.position = end

            elif mask1 == "#":
                self.position = self.source.find("\n", self.position) + 1

            else:
                self.position += 1

    def get_tokens(self) -> list[Token]:
        """Метод получения списка токенов
        :return self.tokens:        список токенов
        """
        return self.tokens

    def load_source(self, source: str) -> None:
        """Загружает ресурсы и запускает процесс создания токенов
        :param source:              исходные данные в виде строки
        :return None
        """
        self.source = source
        self.len_source = len(source)
        self.position = 0
        self.__made_tokens()
