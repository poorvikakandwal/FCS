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
        // Child process
        printf("[CHILD] PID: %d | Parent PID (PPID): %d\n",
               getpid(), getppid());
    }
    else {
        // Parent process
        printf("[PARENT] PID: %d | Child PID: %d\n",
               getpid(), pid);
    }
    return 0;
}
