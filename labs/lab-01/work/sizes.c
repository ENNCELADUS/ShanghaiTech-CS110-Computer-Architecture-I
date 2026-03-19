#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <time.h>

#define PRINT_SIZE(type_name) \
    printf("Size of " #type_name ": %zu\n", sizeof(type_name))

int main(void) {
    PRINT_SIZE(char);
    PRINT_SIZE(short);
    PRINT_SIZE(short int);
    PRINT_SIZE(int);
    PRINT_SIZE(long int);
    PRINT_SIZE(unsigned int);
    PRINT_SIZE(void *);
    PRINT_SIZE(size_t);
    PRINT_SIZE(float);
    PRINT_SIZE(double);
    PRINT_SIZE(int8_t);
    PRINT_SIZE(int16_t);
    PRINT_SIZE(int32_t);
    PRINT_SIZE(int64_t);
    PRINT_SIZE(time_t);
    PRINT_SIZE(clock_t);
    PRINT_SIZE(struct tm);
    PRINT_SIZE(NULL);
    PRINT_SIZE(struct { int a; short b; });
    return 0;
}
