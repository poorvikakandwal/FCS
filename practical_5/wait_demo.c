#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>

int main() {
    int status;
    pid_t pid = fork();
    if (pid < 0) {
        perror("Fork failed");
        exit(EXIT_FAILURE);
    }
    else if (pid == 0) {
        printf("[CHILD] Performing work. Sleeping for 2 seconds.\n");
        sleep(2);
        printf("[CHILD] Process completed with exit status 42.\n");
        exit(42);
    }
    else {
        printf("[PARENT] Waiting for child process (PID: %d)...\n", pid);
        pid_t terminated_child = wait(&status);
        if (terminated_child == -1) {
            perror("wait failed");
            exit(EXIT_FAILURE);
        }
        if (WIFEXITED(status)) {
            printf("[PARENT] Child PID %d terminated successfully with exit code: %d\n",
                   terminated_child, WEXITSTATUS(status));
        }
    }
    return 0;
}
