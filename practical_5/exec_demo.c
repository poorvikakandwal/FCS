#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

int main() {
    pid_t pid = fork();
    if (pid < 0) {
        perror("Fork failed");
        exit(EXIT_FAILURE);
    }
    else if (pid == 0) {
        printf("[CHILD] Replacing process with 'ls -l'...\n");
        execlp("ls", "ls", "-l", NULL);
        // Executed only if execlp() fails
        perror("execlp failed");
        exit(EXIT_FAILURE);
    }
    else {
        printf("[PARENT] Child process created. Parent continues execution...\n");
    }
    return 0;
}
