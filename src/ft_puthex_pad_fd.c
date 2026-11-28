#include "libft.h"

static int ft_hexlen(unsigned int n)
{
	int len;

	if (n == 0)
	{
		return 1;
	}
	len = 0;
	while (n > 0)
	{
		n /= 16;
		len++;
	}
	return len;
}

// Width negatif : pad a gauche
int ft_puthex_pad_fd(unsigned int n, int fd, int width, char pad, int up)
{
	int len;
	int wc;
	int abs_w;

	len = ft_hexlen(n);
	abs_w = width;
	if (width < 0)
		abs_w = -width;
	wc = 0;
	while (width > 0 && len + wc < abs_w)
		wc += ft_putchar_fd(pad, fd);
	wc += ft_puthex_fd(n, fd, sizeof(int), up);
	while (width < 0 && len + wc < abs_w)
		wc += ft_putchar_fd(' ', fd);
	return (wc);
}
