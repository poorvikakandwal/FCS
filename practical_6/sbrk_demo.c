#include <stdio.h>
#include <unistd.h>
#include <stdint.h>

int main()
{
    void *current_brk = sbrk(0);
    printf("[START] Current Program Break: %p\n", current_brk);
    
    intptr_t increment = 131072;
    void *previous_brk = sbrk(increment);
    void *new_brk = sbrk(0);
    
    printf("[AFTER sbrk(+128KB)]\n");
    printf(" Previous Break : %p\n", previous_brk);
    printf(" New Break      : %p\n", new_brk);
    printf(" Address Offset : %ld bytes\n", (char *)new_brk - (char *)previous_brk);
    
    sbrk(-increment);
    printf("[RESTORED] Program Break: %p\n", sbrk(0));
    return 0;
}
