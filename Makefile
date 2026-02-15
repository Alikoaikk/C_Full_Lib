NAME = cFullLib

LIBFT_DIR = LIBFT
PRINTF_DIR = FT_PRINTF
GNL_DIR = GET_NEXT_LINE

all: libft printf gnl

libft:
	@$(MAKE) -C $(LIBFT_DIR)
	@$(MAKE) -C $(LIBFT_DIR) bonus
	@echo "libft.a         ✓"

printf:
	@$(MAKE) -C $(PRINTF_DIR)
	@echo "libftprintf.a   ✓"

gnl:
	@$(MAKE) -C $(GNL_DIR)
	@echo "libgnl.a        ✓"

clean:
	@$(MAKE) -C $(LIBFT_DIR) clean
	@$(MAKE) -C $(PRINTF_DIR) clean
	@$(MAKE) -C $(GNL_DIR) clean

fclean:
	@$(MAKE) -C $(LIBFT_DIR) fclean
	@$(MAKE) -C $(PRINTF_DIR) fclean
	@$(MAKE) -C $(GNL_DIR) fclean

re: fclean all

.PHONY: all libft printf gnl clean fclean re
