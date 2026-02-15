# Get Next Line

![Get Next Line Project](./gnl-banner.png)

## Description

**Get Next Line** is a C function that reads a line from a file descriptor. This project is part of the 42 School curriculum and focuses on static variables, memory management, and file I/O operations.

The function returns one line at a time from a file descriptor, handling multiple file descriptors simultaneously and managing memory efficiently.

## Features

- ✅ Reads from file descriptors line by line
- ✅ Handles multiple file descriptors
- ✅ Configurable buffer size
- ✅ Efficient memory management using linked list structure
- ✅ Norm compliant (42 School coding standards)

## Function Prototype

```c
char *get_next_line(int fd);
```

## Parameters

- `fd`: The file descriptor to read from

## Return Value

- Returns the line that was read (including the newline character `\n` if present)
- Returns `NULL` if there is nothing else to read or if an error occurred

## Compilation

Compile the project with your desired `BUFFER_SIZE`:

```bash
gcc -Wall -Wextra -Werror -D BUFFER_SIZE=42 get_next_line.c get_next_line_utils.c -o gnl
```

Or use the provided Makefile:

```bash
make
```

## Usage Example

```c
#include "get_next_line.h"
#include <fcntl.h>
#include <stdio.h>

int main(void)
{
    int fd;
    char *line;

    fd = open("input.txt", O_RDONLY);
    while ((line = get_next_line(fd)) != NULL)
    {
        printf("%s", line);
        free(line);
    }
    close(fd);
    return (0);
}
```

## Project Structure

```
.
├── get_next_line.c          # Main function implementation
├── get_next_line_utils.c    # Helper functions
├── get_next_line.h          # Header file
├── Makefile                 # Compilation rules
└── README.md               # Project documentation
```

## Implementation Details

The project uses a linked list structure to store characters read from the file descriptor:

- `t_char_lst`: Node structure holding a single character
- `t_char_queue`: Queue structure with head and tail pointers
- Static variable to preserve state between function calls

## Author

**akoaik** - 42 Student

## License

This project is part of the 42 School curriculum.
