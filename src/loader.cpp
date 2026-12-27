#include <fcntl.h>
#include <stdio.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <unistd.h>
#include <iostream>

typedef void (*shellcode)(void);

int main(int argc, char *argv[]) {
    if (argc <= 1) {
        std::cout << "No arguments provided." << std::endl;
    }

    std::string filepath = argv[1];

    int fd = open(filepath.c_str(), O_RDONLY);

    struct stat st;
    if (stat(filepath.c_str(), &st) == -1) {
        perror("stat");
        return 1;
    }

    size_t code_size = static_cast<size_t>(st.st_size);

    void* code = mmap(NULL, code_size, PROT_READ | PROT_EXEC, MAP_PRIVATE, fd, 0);
    if (code == MAP_FAILED) {
        perror("mmap");
        close(fd);
        return 1;
    }

    close(fd);
    ((shellcode)code)();

    if (munmap(code, code_size) < 0) {
        perror("munmap");
        return 1;
    }

    return 0;
}