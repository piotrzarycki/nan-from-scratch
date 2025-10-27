#include <stdio.h>
#include <stdint.h>

int main() {
    double x;
    uint64_t bits;
    
    __asm__ (
        "pxor   xmm0, xmm0\n\t"
        "divsd  xmm0, xmm0\n\t"
        "movsd  %0, xmm0\n\t"
        "movq   %1, xmm0\n\t"
        : "=m" (x), "=r" (bits)
        :
        : "xmm0"
    );
    
    int is_not_equal;
    __asm__ (
        "movsd  xmm0, %1\n\t"
        "ucomisd xmm0, %1\n\t"
        "setp   al\n\t"
        "movzx  %0, al\n\t"
        : "=r" (is_not_equal)
        : "m" (x)
        : "xmm0", "al"
    );
    
    if (is_not_equal) {
        printf("is not the same\n");
    }
    
    int is_nan_result;
    __asm__ (
        "movsd  xmm0, %1\n\t"
        "ucomisd xmm0, %1\n\t"
        "setp   al\n\t"
        "movzx  %0, al\n\t"
        : "=r" (is_nan_result)
        : "m" (x)
        : "xmm0", "al"
    );
    
    if (is_nan_result) {
        printf("x is NaN\n");
    }
    
    printf("NaN hex: 0x%016lx\n", bits);
    
    return 0;
}
