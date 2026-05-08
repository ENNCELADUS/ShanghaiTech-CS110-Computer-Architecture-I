#include <stdbool.h>
#include <stdio.h>

#include "can_pair.h"

static Instruction inst(const char *op,
                        const char *dst,
                        const char *srcs[],
                        size_t src_count,
                        bool is_mem,
                        bool is_branch)
{
    Instruction result = {
        .op = op,
        .dst = dst,
        .src_count = src_count,
        .is_mem = is_mem,
        .is_branch = is_branch,
    };

    for (size_t i = 0; i < src_count && i < MAX_SRCS; i++) {
        result.srcs[i] = srcs[i];
    }

    return result;
}

static int check(const char *name, bool actual, bool expected)
{
    if (actual != expected) {
        printf("%s: expected %s, got %s\n",
               name,
               expected ? "true" : "false",
               actual ? "true" : "false");
        return 1;
    }

    return 0;
}

int main(void)
{
    int failures = 0;

    const char *add_srcs[] = {"x2", "x3"};
    const char *sub_srcs[] = {"x5", "x6"};
    Instruction add = inst("add", "x1", add_srcs, 2, false, false);
    Instruction sub = inst("sub", "x4", sub_srcs, 2, false, false);
    failures += check("independent arithmetic pair", can_pair(&add, &sub), true);

    const char *raw_sub_srcs[] = {"x1", "x5"};
    Instruction raw_sub = inst("sub", "x4", raw_sub_srcs, 2, false, false);
    failures += check("RAW dependency", can_pair(&add, &raw_sub), false);

    const char *raw_third_srcs[] = {"x5", "x6", "x1"};
    Instruction raw_third = inst("add", "x4", raw_third_srcs, 3, false, false);
    failures += check("RAW dependency in third source", can_pair(&add, &raw_third), false);

    const char *load_srcs[] = {"x2"};
    const char *store_srcs[] = {"x3", "x4"};
    Instruction load = inst("lw", "x1", load_srcs, 1, true, false);
    Instruction store = inst("sw", NULL, store_srcs, 2, true, false);
    failures += check("two memory instructions", can_pair(&load, &store), false);
    failures += check("one memory instruction", can_pair(&sub, &load), true);
    failures += check("store has no destination", can_pair(&store, &sub), true);

    const char *branch_srcs[] = {"x1", "x0"};
    Instruction branch = inst("beq", NULL, branch_srcs, 2, false, true);
    failures += check("branch in pair", can_pair(&add, &branch), false);
    failures += check("branch first in pair", can_pair(&branch, &add), false);

    if (failures != 0) {
        printf("%d can_pair check(s) failed.\n", failures);
        return 1;
    }

    printf("All can_pair checks passed.\n");
    return 0;
}
