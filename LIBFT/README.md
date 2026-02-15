# Libft

A custom C library reimplementing essential standard library functions, created as part of the 42 school curriculum.

## Description

Libft is a foundational project that recreates commonly used C standard library functions. This library serves as a building block for future projects and provides a deeper understanding of basic algorithms and data structures in C.

The library includes:
- **Character functions**: Character classification and conversion
- **String functions**: String manipulation and analysis
- **Memory functions**: Memory manipulation and allocation
- **Conversion functions**: Type conversions
- **Linked list functions**: Bonus functions for linked list manipulation
- **Output functions**: File descriptor output utilities

## Project Structure

```
Myl_Libft/
├── src/              # Source files (.c)
├── includes/         # Header file (libft.h)
├── Makefile          # Build automation
└── README.md         # This file
```

## Installation

Clone the repository and compile the library:

```bash
git clone <repository-url>
cd Myl_Libft
make
```

## Usage

### Compilation

| Command | Description |
|---------|-------------|
| `make` | Compiles the library (creates `libft.a`) |
| `make bonus` | Compiles the library with bonus functions (linked list functions) |
| `make clean` | Removes object files (.o) |
| `make fclean` | Removes object files and the library |
| `make re` | Recompiles the entire library from scratch |

### Using the Library

1. **Include the header in your C file:**
   ```c
   #include "libft.h"
   ```

2. **Compile your program with the library:**
   ```bash
   cc -Wall -Wextra -Werror your_file.c -L. -lft -Iincludes -o your_program
   ```

3. **Example usage:**
   ```c
   #include "libft.h"

   int main(void)
   {
       char *str = ft_strdup("Hello, World!");
       ft_putendl_fd(str, 1);
       free(str);
       return (0);
   }
   ```

## Function Reference

### Character Functions
- `ft_isalpha` - Check if character is alphabetic
- `ft_isdigit` - Check if character is a digit
- `ft_isalnum` - Check if character is alphanumeric
- `ft_isascii` - Check if character is ASCII
- `ft_isprint` - Check if character is printable
- `ft_toupper` - Convert character to uppercase
- `ft_tolower` - Convert character to lowercase

### String Functions
- `ft_strlen` - Calculate string length
- `ft_strlcpy` - Size-bounded string copy
- `ft_strlcat` - Size-bounded string concatenation
- `ft_strchr` - Locate character in string
- `ft_strrchr` - Locate character in string (reverse)
- `ft_strncmp` - Compare strings (n bytes)
- `ft_strnstr` - Locate substring in string (n bytes)
- `ft_strdup` - Duplicate string
- `ft_substr` - Extract substring
- `ft_strjoin` - Concatenate two strings
- `ft_strtrim` - Trim characters from string
- `ft_split` - Split string by delimiter
- `ft_strmapi` - Apply function to each character
- `ft_striteri` - Apply function to each character (with index)

### Memory Functions
- `ft_memset` - Fill memory with constant byte
- `ft_bzero` - Zero out memory
- `ft_memcpy` - Copy memory area
- `ft_memmove` - Copy memory area (handles overlap)
- `ft_memchr` - Scan memory for character
- `ft_memcmp` - Compare memory areas
- `ft_calloc` - Allocate and zero memory

### Conversion Functions
- `ft_atoi` - Convert string to integer
- `ft_itoa` - Convert integer to string

### Output Functions
- `ft_putchar_fd` - Output character to file descriptor
- `ft_putstr_fd` - Output string to file descriptor
- `ft_putendl_fd` - Output string with newline to file descriptor
- `ft_putnbr_fd` - Output number to file descriptor

### Linked List Functions (Bonus)
- `ft_lstnew` - Create new list element
- `ft_lstadd_front` - Add element at beginning of list
- `ft_lstadd_back` - Add element at end of list
- `ft_lstsize` - Count list elements
- `ft_lstlast` - Get last element of list
- `ft_lstdelone` - Delete single element
- `ft_lstclear` - Delete and free list
- `ft_lstiter` - Apply function to each element
- `ft_lstmap` - Apply function and create new list

## Requirements

- GCC or compatible C compiler
- GNU Make
- Compilation flags: `-Wall -Wextra -Werror`

## Author

**akoaik** - 42 Beirut Student

## License

This project is part of the 42 school curriculum.
