NAME = Colleen
OBJS = Colleen.o
CFLAGS = -Wall -Wextra -g
CC = gcc

all: $(NAME)

$(NAME): $(OBJS)

(%.o): %.c

clean:
	rm -rf $(OBJS)

fclean: clean
	rm -rf $(NAME)

re: fclean all

.PHONY: all clean fclean re