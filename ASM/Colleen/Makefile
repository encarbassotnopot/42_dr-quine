NAME = Colleen
OBJS = Colleen.o
CC = gcc
AS = nasm
ASFLAGS = -g -f elf64

all: $(NAME)

$(NAME): $(OBJS)

(%.o): %.s

clean:
	rm -rf $(OBJS)

fclean: clean
	rm -rf $(NAME)

re: fclean all

.PHONY: all clean fclean re