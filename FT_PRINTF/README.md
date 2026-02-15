# ft_printf

A custom implementation of the C standard library's `printf` function, created as part of the 42 curriculum.

## Description

This project recreates the behavior of the printf function, handling various format specifiers and providing formatted output to the standard output.

## Features

Supports the following format specifiers:
- `%c` - Print a single character
- `%s` - Print a string
- `%p` - Print a pointer in hexadecimal format
- `%d` / `%i` - Print a signed decimal integer
- `%u` - Print an unsigned decimal integer
- `%x` - Print a number in hexadecimal (lowercase)
- `%X` - Print a number in hexadecimal (uppercase)
- `%%` - Print a percent sign

## Usage

### Compilation

```bash
make
```

This will create the `libftprintf.a` library.

### Linking

```bash
cc your_program.c -L. -lftprintf -I include -o your_program
```

## Makefile Rules

- `make` or `make all` - Compile the library
- `make clean` - Remove object files
- `make fclean` - Remove object files and the library
- `make re` - Recompile everything from scratch

## Project Structure

```
.
├── Makefile
├── README.md
├── include/
│   └── ft_printf.h
└── src/
    ├── ft_hexa.c
    ├── ft_print_pointer.c
    ├── ft_printf.c
    ├── ft_putchar.c
    ├── ft_putnbr.c
    ├── ft_putnbr_hex.c
    ├── ft_putnbr_unsigned.c
    └── ft_putstr.c
```

### Directory Contents

- **include/** - Header files
  - `ft_printf.h` - Main header file with function prototypes

- **src/** - Source files
  - `ft_printf.c` - Main printf implementation and format parsing
  - `ft_putchar.c` - Character output function
  - `ft_putstr.c` - String output function
  - `ft_putnbr.c` - Signed integer output function
  - `ft_putnbr_unsigned.c` - Unsigned integer output function
  - `ft_putnbr_hex.c` - Hexadecimal number output (for pointers)
  - `ft_hexa.c` - Hexadecimal format handling (lowercase/uppercase)
  - `ft_print_pointer.c` - Pointer address output function

## Author

akoaik (42 School)
