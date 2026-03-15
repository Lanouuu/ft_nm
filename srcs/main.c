#include "ft_nm.h"

int main(int ac, char **av) 
{
    int fd;

    (void)av;
    fd = -1;
    if (ac == 1)
    {
        fd = open("a.out", O_RDONLY);
        if (fd == -1)
            return (perror("nm: 'a.out'"), 1);
        return (0);
    }
    fd = open(av[1], O_RDONLY);
    if (fd == -1)
    {
        write(2, "nm: '", 5);
        write(2, av[1], ft_strlen(av[1]));
        write(2, "': ", 3);
        perror("");
        return (1);
    }
    if (fd != -1)
        close(fd);
    return (0);
}