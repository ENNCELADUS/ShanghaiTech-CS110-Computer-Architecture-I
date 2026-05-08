#ifndef CAN_PAIR_H
#define CAN_PAIR_H

#include <stdbool.h>
#include <stddef.h>

#define MAX_SRCS 3

typedef struct {
    const char *op;
    const char *dst;
    const char *srcs[MAX_SRCS];
    size_t src_count;
    bool is_mem;
    bool is_branch;
} Instruction;

bool can_pair(const Instruction *inst1, const Instruction *inst2);

#endif
