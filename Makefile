# VARS

NAME		=	libft.a

SRC_DIR		:=	src
INCLUDE_DIR	:=	include
OBJ_DIR		:=	obj

SRCS_BASE	:=	\
				ft_atoi.c \
				ft_bitsize.c \
				ft_bzero.c \
				ft_calloc.c \
				ft_cinstr.c \
				ft_free_split.c \
				ft_isalnum.c \
				ft_isalpha.c \
				ft_isascii.c \
				ft_isdigit.c \
				ft_isprint.c \
				ft_isspace.c \
				ft_itoa.c \
				ft_itob.c \
				ft_itohexa.c \
				ft_memchr.c \
				ft_memcmp.c \
				ft_memcpy.c \
				ft_memmove.c \
				ft_memset.c \
				ft_pow.c \
				ft_putchar_fd.c \
				ft_putendl_fd.c \
				ft_puthex_fd.c \
				ft_puthex_pad_fd.c \
				ft_putnbr_fd.c \
				ft_putnbru_fd.c \
				ft_putstr_fd.c \
				ft_split.c \
				ft_strchr.c \
				ft_strdup.c \
				ft_striter.c \
				ft_striteri.c \
				ft_strjoin.c \
				ft_strlcat.c \
				ft_strlcpy.c \
				ft_strlen.c \
				ft_strlow.c \
				ft_strmap.c \
				ft_strmapi.c \
				ft_strncmp.c \
				ft_strnstr.c \
				ft_strrchr.c \
				ft_strtoi.c \
				ft_strtoll.c \
				ft_strtrim.c \
				ft_strup.c \
				ft_substr.c \
				ft_tolower.c \
				ft_toupper.c

SRCS_PRINTF	:=	\
				ft_printf.c \
				convert.c

SRCS_GNL	:=	\
				get_next_line.c \
				get_next_line_utils.c \
				count_lines.c

SRCS_BONUS	:=	\
				ft_lstadd_back.c \
				ft_lstadd_front.c \
				ft_lstclear.c \
				ft_lstdelone.c \
				ft_lstiter.c \
				ft_lstlast.c \
				ft_lstmap.c \
				ft_lstnew.c \
				ft_lstsize.c

SRCS		:=	\
				$(SRCS_BASE) \
				${addprefix ft_printf/, $(SRCS_PRINTF)} \
				${addprefix gnl/, $(SRCS_GNL)}

OBJS		:=	${addprefix $(OBJ_DIR)/, $(SRCS:.c=.o)}
OBJS_BONUS	:=	${addprefix $(OBJ_DIR)/, $(SRCS_BONUS:.c=.o)}

CC			:=	cc
AR			:=	ar
LIBFLAGS	:=	-rc
CFLAGS		:=	-Wall -Wextra -Werror
IFLAGS		:=	-I$(INCLUDE_DIR)

# RULES

all: hello | $(NAME)
	@ echo "libft.a has been compiled!"

debug: CFLAGS += -O0 -gdwarf
debug: all

hello:
	@ echo "starting compilation..."

$(NAME): $(OBJS)
	@ $(AR) $(LIBFLAGS) $(NAME) $(OBJS)

bonus: $(OBJS_BONUS)
	@ $(AR) $(LIBFLAGS) $(NAME) $(OBJS_BONUS)

$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c
	@ mkdir -p ${@D}
	@ $(CC) $(CFLAGS) $(IFLAGS) -o $@ -c $<

clean:
	rm -rf $(OBJ_DIR)

fclean: clean
	rm -f $(NAME)

re: fclean all

.PHONY: all clean fclean re test bonus so debug
