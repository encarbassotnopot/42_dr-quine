NAME = Sully
OBJS = Sully.o
CFLAGS = -Wall -Wextra -g
LDFLAGS += -fsanitize=address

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