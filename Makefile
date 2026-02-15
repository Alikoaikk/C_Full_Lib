# **************************************************************************** #
#                                                                              #
#    ██████╗ ███████╗██╗   ██╗██╗     ██╗     ██╗     ██╗██████╗               #
#   ██╔════╝ ██╔════╝██║   ██║██║     ██║     ██║     ██║██╔══██╗              #
#   ██║      █████╗  ██║   ██║██║     ██║     ██║     ██║██████╔╝              #
#   ██║      ██╔══╝  ██║   ██║██║     ██║     ██║     ██║██╔══██╗              #
#   ╚██████╗ ██║     ╚██████╔╝███████╗███████╗███████╗██║██████╔╝              #
#    ╚═════╝ ╚═╝      ╚═════╝ ╚══════╝╚══════╝╚══════╝╚═╝╚═════╝              #
#                                                                              #
#    By: akoaik <akoaik@student.42.fr>                                         #
#                                                                              #
# **************************************************************************** #

NAME = cFullLib.a

LIBFT_DIR = LIBFT
PRINTF_DIR = FT_PRINTF
GNL_DIR = GET_NEXT_LINE

# Colors
GREEN  = \033[1;32m
CYAN   = \033[1;36m
YELLOW = \033[1;33m
RED    = \033[1;31m
RESET  = \033[0m
BOLD   = \033[1m

all: $(NAME)
	@echo ""
	@echo "$(GREEN)╔══════════════════════════════════════════╗$(RESET)"
	@echo "$(GREEN)║     cFullLib built successfully!         ║$(RESET)"
	@echo "$(GREEN)║     Output: $(BOLD)cFullLib.a$(RESET)$(GREEN)                   ║$(RESET)"
	@echo "$(GREEN)╚══════════════════════════════════════════╝$(RESET)"

$(NAME): libft printf gnl
	@echo "$(CYAN)━━━ Merging all libraries into $(BOLD)$(NAME)$(RESET)$(CYAN) ━━━$(RESET)"
	@cp $(LIBFT_DIR)/libft.a $(NAME)
	@ar -rcs $(NAME) $(PRINTF_DIR)/obj/*.o $(GNL_DIR)/*.o
	@echo "$(GREEN)  ✓ $(NAME)$(RESET)"

libft:
	@echo "$(CYAN)━━━ Building LIBFT ━━━$(RESET)"
	@$(MAKE) -C $(LIBFT_DIR) --no-print-directory
	@$(MAKE) -C $(LIBFT_DIR) bonus --no-print-directory
	@echo "$(GREEN)  ✓ libft.a$(RESET)"

printf:
	@echo "$(CYAN)━━━ Building FT_PRINTF ━━━$(RESET)"
	@$(MAKE) -C $(PRINTF_DIR) --no-print-directory
	@echo "$(GREEN)  ✓ libftprintf.a$(RESET)"

gnl:
	@echo "$(CYAN)━━━ Building GET_NEXT_LINE ━━━$(RESET)"
	@$(MAKE) -C $(GNL_DIR) --no-print-directory
	@echo "$(GREEN)  ✓ libgnl.a$(RESET)"

clean:
	@echo "$(YELLOW)━━━ Cleaning object files ━━━$(RESET)"
	@$(MAKE) -C $(LIBFT_DIR) clean --no-print-directory
	@$(MAKE) -C $(PRINTF_DIR) clean --no-print-directory
	@$(MAKE) -C $(GNL_DIR) clean --no-print-directory
	@echo "$(YELLOW)  ✓ Object files removed$(RESET)"

fclean: clean
	@echo "$(RED)━━━ Removing libraries ━━━$(RESET)"
	@$(MAKE) -C $(LIBFT_DIR) fclean --no-print-directory
	@$(MAKE) -C $(PRINTF_DIR) fclean --no-print-directory
	@$(MAKE) -C $(GNL_DIR) fclean --no-print-directory
	@rm -f $(NAME)
	@echo "$(RED)  ✓ All libraries removed$(RESET)"

re: fclean all

.PHONY: all libft printf gnl clean fclean re
