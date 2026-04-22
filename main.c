#include <unistd.h>

int main(int argc, char **argv) {
  argc--;
  argv++;

  for (int i = 0; i < argc; i++) {
    int len = 0;
    while (argv[i][len] != '\0')
      len++;
    write(1, argv[i], len);
    write(1, " ", 1);
  }
  write(1, "\n", 1);
  return 0;
}
