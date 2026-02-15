# cFullLib

A collection of custom C libraries built as part of the 42 school curriculum. One repo, one `make` command — all three libraries ready to use.

## Libraries

| Library | Output | Description |
|---------|--------|-------------|
| **libft** | `libft.a` | 42+ reimplemented standard C functions (strings, memory, linked lists, I/O) |
| **ft_printf** | `libftprintf.a` | Custom `printf` supporting `%c %s %p %d %i %u %x %X %%` |
| **GET_NEXT_LINE** | `libgnl.a` | Reads a file descriptor line by line with configurable buffer size |

## Quick Start

```bash
git clone git@github.com:Alikoaikk/cFullLib.git
cd cFullLib
make
```

## Makefile Targets

| Command | Description |
|---------|-------------|
| `make` | Build all three libraries |
| `make libft` | Build libft only (with bonus) |
| `make printf` | Build ft_printf only |
| `make gnl` | Build get_next_line only |
| `make clean` | Remove object files |
| `make fclean` | Remove object files and libraries |
| `make re` | Full rebuild |

## Using in Your Project

```c
#include "LIBFT/includes/libft.h"
#include "FT_PRINTF/include/ft_printf.h"
#include "GET_NEXT_LINE/get_next_line.h"
```

Compile with:

```bash
cc your_file.c -L LIBFT -lft -L FT_PRINTF -lftprintf -L GET_NEXT_LINE -lgnl \
   -I LIBFT/includes -I FT_PRINTF/include -I GET_NEXT_LINE -o your_program
```

## Project Structure

```
cFullLib/
├── Makefile              # Unified build
├── README.md
├── LIBFT/                # Standard C functions library
├── FT_PRINTF/            # printf implementation
└── GET_NEXT_LINE/        # Line-by-line file reader
```

Each sub-project has its own README with detailed documentation.

## Author

**akoaik** - 42 Beirut
