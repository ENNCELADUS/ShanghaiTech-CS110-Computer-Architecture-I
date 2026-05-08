/* This project is based on the MIPS Assembler of CS61C in UC Berkeley.
   The framework of this project is been modified to be suitable for RISC-V
   in CS110 course in ShanghaiTech University by Zhijie Yang in March 2019.
   Updated by Chibin Zhang and Zhe Ye in March 2021.
*/

#include "translate.h"

#include <errno.h>
#include <limits.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "block.h"
#include "tables.h"
#include "translate_utils.h"


static const PseudoHandler pseudo_handlers[] = {
    {"beqz", transform_beqz}, {"bnez", transform_bnez}, {"li", transform_li},
    {"mv", transform_mv},     {"j", transform_j},       {"jr", transform_jr},
    {"jal", transform_jal},   {"jalr", transform_jalr}, {"lw", transform_lw},
    {"la", transform_la},
};

/* 
Fields per entry:
  - const char* name;         -- instr name
  - InstrType instr_type;     -- instr format, e.g. R_type
  - uint8_t opcode;
  - uint8_t funct3;
  - uint8_t funct7;           -- funct7 or partial imm
  - ImmType imm_type;         -- imm type (see translate_utils.h)
*/

static const InstrInfo instr_table[] = {
    // R-type instructions
    {"add", R_TYPE, 0x33, 0x0, 0x00, IMM_NONE},

    {"sub", R_TYPE, 0x33, 0x0, 0x20, IMM_NONE},
    {"xor", R_TYPE, 0x33, 0x4, 0x00, IMM_NONE},
    {"or", R_TYPE, 0x33, 0x6, 0x00, IMM_NONE},
    {"and", R_TYPE, 0x33, 0x7, 0x00, IMM_NONE},
    {"sll", R_TYPE, 0x33, 0x1, 0x00, IMM_NONE},
    {"srl", R_TYPE, 0x33, 0x5, 0x00, IMM_NONE},
    {"sra", R_TYPE, 0x33, 0x5, 0x20, IMM_NONE},
    {"slt", R_TYPE, 0x33, 0x2, 0x00, IMM_NONE},
    {"sltu", R_TYPE, 0x33, 0x3, 0x00, IMM_NONE},
    {"mul", R_TYPE, 0x33, 0x0, 0x01, IMM_NONE},
    {"mulh", R_TYPE, 0x33, 0x1, 0x01, IMM_NONE},
    {"div", R_TYPE, 0x33, 0x4, 0x01, IMM_NONE},
    {"rem", R_TYPE, 0x33, 0x6, 0x01, IMM_NONE},

    // I-type instructions
    {"addi", I_TYPE, 0x13, 0x0, 0x00, IMM_12_SIGNED},
    {"xori", I_TYPE, 0x13, 0x4, 0x00, IMM_12_SIGNED},
    {"ori", I_TYPE, 0x13, 0x6, 0x00, IMM_12_SIGNED},
    {"andi", I_TYPE, 0x13, 0x7, 0x00, IMM_12_SIGNED},
    {"slli", I_TYPE, 0x13, 0x1, 0x00, IMM_5_UNSIGNED},
    {"srli", I_TYPE, 0x13, 0x5, 0x00, IMM_5_UNSIGNED},
    {"srai", I_TYPE, 0x13, 0x5, 0x20, IMM_5_UNSIGNED},
    {"slti", I_TYPE, 0x13, 0x2, 0x00, IMM_12_SIGNED},
    {"sltiu", I_TYPE, 0x13, 0x3, 0x00, IMM_12_SIGNED},
    {"lb", I_TYPE, 0x03, 0x0, 0x00, IMM_12_SIGNED},
    {"lh", I_TYPE, 0x03, 0x1, 0x00, IMM_12_SIGNED},
    {"lw", I_TYPE, 0x03, 0x2, 0x00, IMM_12_SIGNED},
    {"lbu", I_TYPE, 0x03, 0x4, 0x00, IMM_12_SIGNED},
    {"lhu", I_TYPE, 0x03, 0x5, 0x00, IMM_12_SIGNED},
    {"jalr", I_TYPE, 0x67, 0x0, 0x00, IMM_12_SIGNED},
    {"ecall", I_TYPE, 0x73, 0x0, 0x00, IMM_NONE},

    // S-type instructions
    {"sb", S_TYPE, 0x23, 0x0, 0x00, IMM_12_SIGNED},
    {"sh", S_TYPE, 0x23, 0x1, 0x00, IMM_12_SIGNED},
    {"sw", S_TYPE, 0x23, 0x2, 0x00, IMM_12_SIGNED},

    // SB-type instructions
    {"beq", SB_TYPE, 0x63, 0x0, 0x00, IMM_13_SIGNED},
    {"bne", SB_TYPE, 0x63, 0x1, 0x00, IMM_13_SIGNED},
    {"blt", SB_TYPE, 0x63, 0x4, 0x00, IMM_13_SIGNED},
    {"bge", SB_TYPE, 0x63, 0x5, 0x00, IMM_13_SIGNED},
    {"bltu", SB_TYPE, 0x63, 0x6, 0x00, IMM_13_SIGNED},
    {"bgeu", SB_TYPE, 0x63, 0x7, 0x00, IMM_13_SIGNED},

    // U-type instructions
    {"lui", U_TYPE, 0x37, 0x0, 0x00, IMM_20_UNSIGNED},
    {"auipc", U_TYPE, 0x17, 0x0, 0x00, IMM_20_UNSIGNED},

    // UJ-type instructions
    {"jal", UJ_TYPE, 0x6f, 0x0, 0x00, IMM_21_SIGNED},
};

static int emit_inst(Block* blk, const char* name, int argc, uint32_t current_line,
                     uint32_t offset, char* arg0, char* arg1, char* arg2) {
  char* inst_args[MAX_ARGS];
  if (argc > 0) {
    inst_args[0] = arg0;
  }
  if (argc > 1) {
    inst_args[1] = arg1;
  }
  if (argc > 2) {
    inst_args[2] = arg2;
  }
  return add_to_block(blk, name, inst_args, argc, current_line, offset) == 0 ? 1
                                                                              : 0;
}

static int parse_li_imm(const char* str, int32_t* out) {
  char* end = NULL;
  long value;
  if (!str || !out || *str == '\0') {
    return -1;
  }
  errno = 0;
  value = strtol(str, &end, 0);
  if (errno != 0 || end == str || *end != '\0' || value < INT32_MIN ||
      value > (long)UINT32_MAX) {
    return -1;
  }
  *out = (int32_t)(uint32_t)value;
  return 0;
}

static long calc_hi20(long rel) { return (rel + 0x800L) >> 12; }

static int resolve_pcrel_hi20(long* out, const char* label, uint32_t offset,
                              SymbolTable* symtbl) {
  int64_t label_offset;
  long rel;
  long hi;
  if (!out || !label || !symtbl) {
    return -1;
  }
  label_offset = get_offset_for_symbol(symtbl, label);
  if (label_offset < 0) {
    return -1;
  }
  rel = (long)label_offset - (long)offset;
  hi = calc_hi20(rel);
  *out = (uint32_t)hi & 0xFFFFF;
  return 0;
}

static int resolve_pcrel_lo12(long* out, const char* label, uint32_t offset,
                              SymbolTable* symtbl) {
  int64_t label_offset;
  long rel;
  long hi;
  long lo;
  if (!out || !label || !symtbl || offset < 4) {
    return -1;
  }
  label_offset = get_offset_for_symbol(symtbl, label);
  if (label_offset < 0) {
    return -1;
  }
  rel = (long)label_offset - (long)(offset - 4);
  hi = calc_hi20(rel);
  lo = rel - (hi << 12);
  if (!is_valid_imm(lo, IMM_12_SIGNED)) {
    return -1;
  }
  *out = lo;
  return 0;
}

static int resolve_imm_or_label(long* out, const char* token, ImmType type,
                                uint32_t offset, SymbolTable* symtbl) {
  int64_t label_offset;
  long rel;
  if (translate_num(out, token, type) == 0) {
    return 0;
  }
  if (!out || !token || !symtbl) {
    return -1;
  }
  label_offset = get_offset_for_symbol(symtbl, token);
  if (label_offset < 0) {
    return -1;
  }
  rel = (long)label_offset - (long)offset;
  if (!is_valid_imm(rel, type)) {
    return -1;
  }
  *out = rel;
  return 0;
}

unsigned transform_beqz(Block* blk, char** args, int num_args, uint32_t current_line, uint32_t offset) {
  //TODO
  /* === start === */
  char* new_args[3];
  if (num_args != 2) {
    return 0;
  }
  new_args[0] = args[0];
  new_args[1] = "zero";
  new_args[2] = args[1];
  return emit_inst(blk, "beq", 3, current_line, offset, new_args[0], new_args[1],
                   new_args[2]);
  /* === end === */
}

unsigned transform_bnez(Block* blk, char** args, int num_args, uint32_t current_line, uint32_t offset) {
  //TODO
  /* === start === */
  char* new_args[3];
  if (num_args != 2) {
    return 0;
  }
  new_args[0] = args[0];
  new_args[1] = "zero";
  new_args[2] = args[1];
  return emit_inst(blk, "bne", 3, current_line, offset, new_args[0], new_args[1],
                   new_args[2]);
  /* === end === */
}

/* Hint:
  - make sure that the number is representable by 32 bits. (Hint: the number
      can be both signed or unsigned).
  - if the immediate can fit in the imm field of an addiu instruction, then
      expand li into a single addi instruction. Otherwise, expand it into
      a lui-addi pair.

  venus has slightly different translation rules for li, and it allows numbers
  larger than the largest 32 bit number to be loaded with li. You should follow
  the above rules if venus behaves differently.
*/
unsigned transform_li(Block* blk, char** args, int num_args, uint32_t current_line, uint32_t offset) {
  //TODO
  /* === start === */
  int32_t value;
  long upper;
  long lower;
  char upper_buf[32];
  char lower_buf[32];
  if (num_args != 2 || parse_li_imm(args[1], &value) != 0) {
    return 0;
  }
  if (is_valid_imm(value, IMM_12_SIGNED)) {
    snprintf(lower_buf, sizeof(lower_buf), "%ld", (long)value);
    return emit_inst(blk, "addi", 3, current_line, offset, args[0], "zero",
                     lower_buf);
  }
  upper = calc_hi20((long)value);
  lower = (long)value - (upper << 12);
  snprintf(upper_buf, sizeof(upper_buf), "%u", (unsigned)((uint32_t)upper & 0xFFFFF));
  snprintf(lower_buf, sizeof(lower_buf), "%ld", lower);
  if (!emit_inst(blk, "lui", 2, current_line, offset, args[0], upper_buf, NULL)) {
    return 0;
  }
  if (!emit_inst(blk, "addi", 3, current_line, offset + 4, args[0], args[0],
                 lower_buf)) {
    return 0;
  }
  return 2;
  /* === end === */
}

/* Hint:
  - your expansion should use the fewest number of instructions possible.
 */
unsigned transform_mv(Block* blk, char** args, int num_args, uint32_t current_line, uint32_t offset) {
  //TODO
  /* === start === */
  if (num_args != 2) {
    return 0;
  }
  return emit_inst(blk, "addi", 3, current_line, offset, args[0], args[1], "0");
  /* === end === */
}

unsigned transform_j(Block* blk, char** args, int num_args, uint32_t current_line, uint32_t offset) {
  //TODO
  /* === start === */
  if (num_args != 1) {
    return 0;
  }
  return emit_inst(blk, "jal", 2, current_line, offset, "zero", args[0], NULL);
  /* === end === */
}

unsigned transform_jr(Block* blk, char** args, int num_args, uint32_t current_line,  uint32_t offset) {
  //TODO
  /* === start === */
  if (num_args != 1) {
    return 0;
  }
  return emit_inst(blk, "jalr", 3, current_line, offset, "zero", args[0], "0");
  /* === end === */
}

/* Hint:
  - Since handler is selected by instruction name, be careful about
    pseudo/regular instruction name collisions
 */
unsigned transform_jal(Block* blk, char** args, int num_args, uint32_t current_line, uint32_t offset) {
  //TODO
  /* === start === */
  if (num_args == 1) {
    return emit_inst(blk, "jal", 2, current_line, offset, "ra", args[0], NULL);
  }
  if (num_args == 2) {
    return emit_inst(blk, "jal", 2, current_line, offset, args[0], args[1], NULL);
  }
  /* === end === */
  return 0;
}

/* Hint:
  - Since handler is selected by instruction name, be careful about
    pseudo/regular instruction name collisions
 */
unsigned transform_jalr(Block* blk, char** args, int num_args, uint32_t current_line, uint32_t offset) {
  //TODO
  /* === start === */
  if (num_args == 1) {
    return emit_inst(blk, "jalr", 3, current_line, offset, "ra", args[0], "0");
  }
  if (num_args == 2) {
    return emit_inst(blk, "jalr", 3, current_line, offset, args[0], args[1], "0");
  }
  if (num_args == 3) {
    return emit_inst(blk, "jalr", 3, current_line, offset, args[0], args[1], args[2]);
  }
  /* === end === */
  return 0;
}

/* Hint:
 * - You should leave the label AS IS and resolve it in pass 2.
 */
unsigned transform_lw(Block* blk, char** args, int num_args, uint32_t current_line, uint32_t offset) {
  //TODO
  /* === start === */
  if (num_args == 3) {
    return emit_inst(blk, "lw", 3, current_line, offset, args[0], args[1], args[2]);
  }
  if (num_args != 2) {
    return 0;
  }
  if (!emit_inst(blk, "auipc", 2, current_line, offset, args[0], args[1], NULL)) {
    return 0;
  }
  if (!emit_inst(blk, "lw", 3, current_line, offset + 4, args[0], args[1],
                 args[0])) {
    return 0;
  }
  return 2;
  /* === end === */
}

unsigned transform_la(Block* blk, char** args, int num_args, uint32_t current_line, uint32_t offset) {
  //TODO
  /* === start === */
  if (num_args != 2) {
    return 0;
  }
  if (!emit_inst(blk, "auipc", 2, current_line, offset, args[0], args[1], NULL)) {
    return 0;
  }
  if (!emit_inst(blk, "addi", 3, current_line, offset + 4, args[0], args[0],
                 args[1])) {
    return 0;
  }
  return 2;
  /* === end === */
}

/* Traverse pseudo_handlers table to select corresponding handler by NAME */
const PseudoHandler* find_pseudo_handler(const char* name) {
  for (size_t i = 0; i < sizeof(pseudo_handlers) / sizeof(pseudo_handlers[0]);
       i++) {
    if (strcmp(name, pseudo_handlers[i].name) == 0) {
      return &pseudo_handlers[i];
    }
  }
  return NULL;
}

/* Writes instructions during the assembler's first pass to BLK. The case
   for pseudo-instructions will be handled by handlers, but you need to
   write code to complete these TRANSFORM functions, as well as dealing
   with general instructions. Your pseudoinstruction expansions should not
   have any side effects.

   BLK is the intermediate instruction block you should write to,
   NAME is the name of the instruction, ARGS is an array of the arguments, and
   NUM_ARGS specifies the number of items in ARGS.

   Error checking for regular instructions are done in pass two. However, for
   pseudoinstructions, you must make sure that ARGS contains the correct number
   of arguments. You do NOT need to check whether the registers / label are
   valid, since that will be checked in part two.

   Returns the number of instructions written (so 0 if there were any errors).
 */
unsigned write_pass_one(Block* blk, const char* name, char** args,
  int num_args, uint32_t current_line, uint32_t offset) {
  /* Deal with pseudo-instructions */
  const PseudoHandler* handler = find_pseudo_handler(name);
  if (handler) {
    return handler->transform(blk, args, num_args, current_line, offset);
  }
  /* What about general instructions? */
  //TODO
  /* === start === */
  return emit_inst(blk, name, num_args, current_line, offset,
                   num_args > 0 ? args[0] : NULL, num_args > 1 ? args[1] : NULL,
                   num_args > 2 ? args[2] : NULL);
  /* === end === */
}

/* Writes the instruction in hexadecimal format to OUTPUT during pass #2.

   NAME is the name of the instruction, ARGS is an array of the arguments, and
   NUM_ARGS specifies the number of items in ARGS.

   The symbol table (SYMTBL) is given for any symbols that need to be resolved
   at this step.

   You must perform error checking on all instructions and make sure that their
   arguments are valid. If an instruction is invalid, you should not write
   anything to OUTPUT but simply return -1. venus may be a useful resource for
   this step.

   All regular instruction information is given at `instr_table`.

   Note the use of helper functions. Consider writing your own! If the function
   definition comes afterwards, you must declare it first (see translate.h).

   Returns 0 on success and -1 on error.
 */

int translate_inst(FILE* output, const char* name, char** args, size_t num_args,
                   uint32_t addr, SymbolTable* symtbl) {
  for (size_t i = 0; i < sizeof(instr_table) / sizeof(instr_table[0]); i++) {
    const InstrInfo* info = &instr_table[i];
    if (strcmp(name, info->name) == 0) {
      switch (info->instr_type) {
        case R_TYPE:
          return write_rtype(output, info, args, num_args);
        case I_TYPE:
          return write_itype(output, info, args, num_args, addr, symtbl);
        case S_TYPE:
          return write_stype(output, info, args, num_args);
        case SB_TYPE:
          return write_sbtype(output, info, args, num_args, addr, symtbl);
        case U_TYPE:
          return write_utype(output, info, args, num_args, addr, symtbl);
        case UJ_TYPE:
          return write_ujtype(output, info, args, num_args, addr, symtbl);
      }
    }
  }
  return -1;
}


/* A helper function for writing most R-type instructions. You should use
   translate_reg() to parse registers and write_inst_hex() to write to
   OUTPUT. Both are defined in translate_utils.h.

   This function is INCOMPLETE. Complete the implementation below. You will
   find bitwise operations to be the cleanest way to complete this function.
 */
int write_rtype(FILE* output, const InstrInfo* info, char** args,
                size_t num_args) {
  //TODO
  /* === start === */
  int rd;
  int rs1;
  int rs2;
  uint32_t instruction;
  if (num_args != 3) {
    return -1;
  }
  rd = translate_reg(args[0]);
  rs1 = translate_reg(args[1]);
  rs2 = translate_reg(args[2]);
  if (rd < 0 || rs1 < 0 || rs2 < 0) {
    return -1;
  }
  instruction = ((uint32_t)info->funct7 << 25) | ((uint32_t)rs2 << 20) |
                ((uint32_t)rs1 << 15) | ((uint32_t)info->funct3 << 12) |
                ((uint32_t)rd << 7) | info->opcode;
  write_inst_hex(output, instruction);
  return 0;
  /* === end === */
}

/* Hint:
  - Number of ARGS and immediate range of each I_type instruction may
  vary. Refer to RISC-V green card and design proper encoding rules.
  - Some instruction(s) expanded from pseudo ones may has(have) unresolved
  label(s). You need to take that special case into consideration. Refer to
  write_sbtype for detailed relative address calculation.
 */
int write_itype(FILE *output, const InstrInfo *info, char **args,
                size_t num_args, uint32_t offset, SymbolTable *symtbl)
{
  //TODO
  /* === start === */
  int rd;
  int rs1;
  const char* imm_token;
  long imm;
  uint32_t instruction;
  if (strcmp(info->name, "ecall") == 0) {
    if (num_args != 0) {
      return -1;
    }
    write_inst_hex(output, 0x00000073);
    return 0;
  }
  if (num_args != 3) {
    return -1;
  }
  rd = translate_reg(args[0]);
  if (rd < 0) {
    return -1;
  }
  if (info->opcode == 0x03) {
    imm_token = args[1];
    rs1 = translate_reg(args[2]);
  } else {
    rs1 = translate_reg(args[1]);
    imm_token = args[2];
  }
  if (rs1 < 0) {
    return -1;
  }
  if (translate_num(&imm, imm_token, info->imm_type) != 0) {
    if (info->opcode == 0x03 || strcmp(info->name, "addi") == 0) {
      if (resolve_pcrel_lo12(&imm, imm_token, offset, symtbl) != 0) {
        return -1;
      }
    } else {
      return -1;
    }
  }
  if (info->imm_type == IMM_5_UNSIGNED) {
    instruction = ((uint32_t)info->funct7 << 25) |
                  (((uint32_t)imm & 0x1f) << 20) | ((uint32_t)rs1 << 15) |
                  ((uint32_t)info->funct3 << 12) | ((uint32_t)rd << 7) |
                  info->opcode;
  } else {
    instruction = (((uint32_t)imm & 0xfff) << 20) | ((uint32_t)rs1 << 15) |
                  ((uint32_t)info->funct3 << 12) | ((uint32_t)rd << 7) |
                  info->opcode;
  }
  write_inst_hex(output, instruction);
  return 0;
  /* === end === */
}

int write_stype(FILE *output, const InstrInfo *info, char **args,
                size_t num_args)
{
  //TODO
  /* === start === */
  int rs2;
  int rs1;
  long imm;
  uint32_t uimm;
  uint32_t instruction;
  if (num_args != 3) {
    return -1;
  }
  rs2 = translate_reg(args[0]);
  rs1 = translate_reg(args[2]);
  if (rs2 < 0 || rs1 < 0 || translate_num(&imm, args[1], info->imm_type) != 0) {
    return -1;
  }
  uimm = (uint32_t)imm;
  instruction = (((uimm >> 5) & 0x7f) << 25) | ((uint32_t)rs2 << 20) |
                ((uint32_t)rs1 << 15) | ((uint32_t)info->funct3 << 12) |
                ((uimm & 0x1f) << 7) | info->opcode;
  write_inst_hex(output, instruction);
  return 0;
  /* === end === */
}

/* Hint:
  - the way for branch to calculate relative address. e.g. bne
     bne rs rt label
   assume the byte_offset(addr) of label is L,
   current instruction byte_offset(addr) is A
   the relative address I for label satisfy:
     L = A + I
   so the relative addres is
     I = L - A
*/
int write_sbtype(FILE* output, const InstrInfo* info, char** args,
                 size_t num_args, uint32_t offset, SymbolTable* symtbl) {
    //TODO
    /* === start === */
    int rs1;
    int rs2;
    long imm;
    uint32_t uimm;
    uint32_t instruction;
    if (num_args != 3) {
      return -1;
    }
    rs1 = translate_reg(args[0]);
    rs2 = translate_reg(args[1]);
    if (rs1 < 0 || rs2 < 0 ||
        resolve_imm_or_label(&imm, args[2], info->imm_type, offset, symtbl) != 0) {
      return -1;
    }
    uimm = (uint32_t)imm;
    instruction = (((uimm >> 12) & 0x1) << 31) |
                  (((uimm >> 5) & 0x3f) << 25) | ((uint32_t)rs2 << 20) |
                  ((uint32_t)rs1 << 15) | ((uint32_t)info->funct3 << 12) |
                  (((uimm >> 1) & 0xf) << 8) | (((uimm >> 11) & 0x1) << 7) |
                  info->opcode;
    write_inst_hex(output, instruction);
    return 0;
    /* === end === */
}

/* Hint:
  - Some instruction(s) expanded from pseudo ones may has(have) unresolved
  label(s). You need to take that special case into consideration. Refer to
  write_sbtype for detailed relative address calculation.
 */
int write_utype(FILE* output, const InstrInfo* info, char** args,
                size_t num_args, uint32_t offset, SymbolTable* symtbl) {
    //TODO
    /* === start === */
  int rd;
  long imm;
  uint32_t instruction;
  if (num_args != 2) {
    return -1;
  }
  rd = translate_reg(args[0]);
  if (rd < 0) {
    return -1;
  }
  if (translate_num(&imm, args[1], info->imm_type) != 0) {
    if (strcmp(info->name, "auipc") != 0 ||
        resolve_pcrel_hi20(&imm, args[1], offset, symtbl) != 0) {
      return -1;
    }
  }
  instruction = (((uint32_t)imm & 0xFFFFF) << 12) | ((uint32_t)rd << 7) |
                info->opcode;
  write_inst_hex(output, instruction);
  return 0;
  /* === end === */
}

/* In this project there is no need to relocate labels,
   you may think about the reasons. */
int write_ujtype(FILE* output, const InstrInfo* info, char** args,
                 size_t num_args, uint32_t offset, SymbolTable* symtbl) {
  //TODO
  /* === start === */
  int rd;
  long imm;
  uint32_t uimm;
  uint32_t instruction;
  if (num_args != 2) {
    return -1;
  }
  rd = translate_reg(args[0]);
  if (rd < 0 ||
      resolve_imm_or_label(&imm, args[1], info->imm_type, offset, symtbl) != 0) {
    return -1;
  }
  uimm = (uint32_t)imm;
  instruction = (((uimm >> 20) & 0x1) << 31) |
                (((uimm >> 1) & 0x3ff) << 21) |
                (((uimm >> 11) & 0x1) << 20) |
                (((uimm >> 12) & 0xff) << 12) | ((uint32_t)rd << 7) |
                info->opcode;
  write_inst_hex(output, instruction);
  return 0;
  /* === end === */
}
