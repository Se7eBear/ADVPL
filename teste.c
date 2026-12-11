#include <unistd.h>

void teste()
{
    write(1, "2", 1);
    write(1, "\n", 1);
    write(1, "4", 1);
    write(1, "\n", 1);
    write(1, "6", 1);
    write(1, "\n", 1);
    write(1, "8", 1);
    write(1, "\n", 1);
    write(1, "10", 2);
    write(1, "\n", 1);
}

int main()
{
    teste();
    return (0);
}