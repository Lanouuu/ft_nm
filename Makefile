NAME			=	ft_nm

CC				=	cc

CFLAGS			=	-Wall -Wextra -Werror -I ${INCLD_DIR}

RM 				=	rm -rf

# **************************************************************************** #
#                                                                              #
#                                  COLORS                                      #
#                                                                              #
# **************************************************************************** #

PURPLE 			=	\033[10;95m

GREEN			=	\033[0;32m

YELLOW			=	\033[0;33m

COLOUR_END		=	\033[0m

# **************************************************************************** #
#                                                                              #
#                                   LIBFT                                      #
#                                                                              #
# **************************************************************************** #

LIB				=	libft.a

LIBFT_FOLDER 	=	libft/

LIB_DIR			=	${LIBFT_FOLDER}lib/

LIB_SRC			=	${LIBFT_FOLDER}*/*.c

LIB_INCLD_DIR	=	${LIBFT_FOLDER}inc/

LIB_INCLD		= 	${LIB_INCLD_DIR}libft.h

LIB_PATH		=	$(addprefix ${LIB_DIR}, ${LIB})

# **************************************************************************** #
#                                                                              #
#                                  SOURCES                                     #
#                                                                              #
# **************************************************************************** #

SRC_PATH 		=	srcs/

SRC_MAIN		=	main.c \

# **************************************************************************** #
#                                                                              #
#                                  OBJECTS                                     #
#                                                                              #
# **************************************************************************** #

OBJ_PATH		=	objs/

OBJ				=	$(addprefix ${OBJ_PATH}, ${SRC_MAIN:.c=.o}) \

# **************************************************************************** #
#                                                                              #
#                                  INCLUDES                                    #
#                                                                              #
# **************************************************************************** #

INCLD_DIR		=	./includes/

INCLD			=	${INCLD_DIR}ft_nm.h

# **************************************************************************** #
#                                                                              #
#                                  RULES                                       #
#                                                                              #
# **************************************************************************** #

all: ${NAME}

${LIB_PATH}: ${LIB_SRC} ${LIB_INCLD}
	@make -C ${LIBFT_FOLDER} --no-print-directory
	@echo "${GREEN}\33[2K\nLibft compiled\n${COLOUR_END}"
	

${NAME}: ${LIB_PATH} ${OBJ} ${INCLD}
	@${CC} ${CFLAGS} ${OBJ} ${LIB_PATH} -o ${NAME}
	@echo "${GREEN}\33[2K\nft_nm compiled\n${COLOUR_END}"

${OBJ_PATH}%.o:	${SRC_PATH}%.c
	@mkdir -p ${dir $@}
	@${CC} ${CFLAGS} -c $< -o $@ && printf "\33[2K\r${YELLOW}Compiling ft_nm :${COLOUR_END} $@" 

clean:
	@${RM} ${OBJ_PATH}
	@make clean -C ${LIBFT_FOLDER} --no-print-directory

fclean: clean
	@${RM} ${NAME}
	@make fclean -C ${LIBFT_FOLDER} --no-print-directory
	@echo "${GREEN}ft_nm cleaned\n${COLOUR_END}"

re:	fclean all

.PHONY: all clean fclean re