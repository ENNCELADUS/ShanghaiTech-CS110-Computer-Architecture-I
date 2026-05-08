#include "can_pair.h"

#include <string.h>

bool can_pair(const Instruction *inst1, const Instruction *inst2)
{
    /*
     * Rules for this lab:
     * 1. RISC-V branch instructions issue alone.
     * 2. At most one RISC-V load/store instruction may issue in a pair.
     * 3. Data hazards, like RAW.
     * 4. If none of those rules block the pair, the pair is allowed.
     *
     * The simulator only asks about adjacent instructions, so this function
     * should not search ahead or reorder the instruction stream.
     */

    if (inst1->is_branch || inst2->is_branch) {
        return false;
    }

    if (inst1->is_mem && inst2->is_mem) {
        return false;
    }

    if (inst1->dst != NULL) {
        for (size_t i = 0; i < inst2->src_count && i < MAX_SRCS; i++) {
            if (inst2->srcs[i] != NULL &&
                strcmp(inst1->dst, inst2->srcs[i]) == 0) {
                return false;
            }
        }
    }

    return true;
}
