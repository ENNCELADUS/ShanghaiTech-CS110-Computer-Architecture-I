#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>

enum fp_kind {
    FP_ZERO,
    FP_SUBNORMAL,
    FP_NORMAL,
    FP_INF,
    FP_NAN
};

struct fp16_parts {
    uint16_t bits;
    uint16_t frac_bits;
    uint16_t mantissa;
    unsigned sign;
    unsigned implicit_bit;
    int exp_unbiased;
    enum fp_kind kind;
    const char *type_name;
};

struct shift_trace {
    uint32_t kept;
    unsigned guard;
    unsigned round;
    unsigned sticky;
};

struct finite_result {
    int e_norm;
    uint16_t fraction;
    unsigned guard;
    unsigned round;
    unsigned sticky;
    bool round_up;
    uint16_t result_bits;
};

static struct fp16_parts unpack_fp16(uint16_t bits)
{
    struct fp16_parts part;

    part.bits = bits;
    part.sign = (bits >> 15) & 1U;
    part.frac_bits = bits & 0x03ffU;
    part.implicit_bit = 0U;
    part.exp_unbiased = 0;
    part.mantissa = 0U;
    part.kind = FP_ZERO;
    part.type_name = "zero";

    switch ((bits >> 10) & 0x1fU) {
    case 0x00U:
        part.exp_unbiased = -14;
        if (part.frac_bits == 0U) {
            part.kind = FP_ZERO;
            part.type_name = "zero";
        } else {
            part.kind = FP_SUBNORMAL;
            part.type_name = "subnormal";
            part.mantissa = part.frac_bits;
        }
        break;
    case 0x1fU:
        part.exp_unbiased = 0;
        part.implicit_bit = 1U;
        if (part.frac_bits == 0U) {
            part.kind = FP_INF;
            part.type_name = "inf";
        } else {
            part.kind = FP_NAN;
            part.type_name = "nan";
        }
        break;
    default:
        part.kind = FP_NORMAL;
        part.type_name = "normal";
        part.implicit_bit = 1U;
        part.exp_unbiased = ((bits >> 10) & 0x1fU) - 15;
        part.mantissa = (1U << 10) | part.frac_bits;
        break;
    }

    return part;
}

static void format_binary(uint32_t value, int width, char *out)
{
    int i;

    for (i = width - 1; i >= 0; --i) {
        out[width - 1 - i] = ((value >> i) & 1U) != 0U ? '1' : '0';
    }
    out[width] = '\0';
}

static int highest_bit(uint32_t value)
{
    int bit;

    for (bit = 31; bit >= 0; --bit) {
        if (((value >> bit) & 1U) != 0U) {
            return bit;
        }
    }
    return -1;
}

static struct shift_trace shift_with_trace(uint32_t value, int shift)
{
    struct shift_trace trace;

    trace.guard = 0U;
    trace.round = 0U;
    trace.sticky = 0U;

    if (shift <= 0) {
        trace.kept = value << (-shift);
        return trace;
    }

    trace.kept = value >> shift;
    trace.guard = (value >> (shift - 1)) & 1U;
    if (shift >= 2) {
        trace.round = (value >> (shift - 2)) & 1U;
    }
    if (shift >= 3) {
        uint32_t mask = (1U << (shift - 2)) - 1U;
        trace.sticky = (value & mask) != 0U ? 1U : 0U;
    }

    return trace;
}

static void print_operand(const struct fp16_parts *part, const char *label)
{
    printf("%s: S=%u E=%d M=%u.%03x %s\n",
           label,
           part->sign,
           part->exp_unbiased,
           part->implicit_bit,
           (unsigned)(part->frac_bits << 2),
           part->type_name);
}

static struct finite_result multiply_finite(const struct fp16_parts *lhs,
                                            const struct fp16_parts *rhs)
{
    struct finite_result result;
    struct shift_trace trace;
    uint32_t raw_product = (uint32_t)lhs->mantissa * (uint32_t)rhs->mantissa;
    int raw_exp = lhs->exp_unbiased + rhs->exp_unbiased;
    unsigned sign = lhs->sign ^ rhs->sign;

    result.e_norm = -14;
    result.fraction = 0U;
    result.guard = 0U;
    result.round = 0U;
    result.sticky = 0U;
    result.round_up = false;
    result.result_bits = (uint16_t)(sign << 15);

    if (raw_product == 0U) {
        return result;
    }

    {
        int msb = highest_bit(raw_product);
        int candidate_exp = raw_exp + msb - 20;

        if (candidate_exp >= -14) {
            uint32_t mantissa;
            int shift = msb - 10;
            int rounded_exp;

            trace = shift_with_trace(raw_product, shift);
            result.e_norm = candidate_exp;
            result.fraction = (uint16_t)(trace.kept & 0x03ffU);
            result.guard = trace.guard;
            result.round = trace.round;
            result.sticky = trace.sticky;
            result.round_up = (sign == 0U) &&
                              ((trace.guard | trace.round | trace.sticky) != 0U);

            mantissa = trace.kept + (result.round_up ? 1U : 0U);
            rounded_exp = result.e_norm;
            if (mantissa >= (1U << 11)) {
                mantissa >>= 1;
                ++rounded_exp;
            }

            if (rounded_exp > 15) {
                result.result_bits = sign == 0U ? 0x7c00U : 0xfbffU;
            } else {
                result.result_bits = (uint16_t)((sign << 15) |
                                                ((uint16_t)(rounded_exp + 15) << 10) |
                                                (uint16_t)(mantissa & 0x03ffU));
            }
        } else {
            uint32_t fraction;
            int shift = -raw_exp - 4;

            trace = shift_with_trace(raw_product, shift);
            result.e_norm = -14;
            result.fraction = (uint16_t)(trace.kept & 0x03ffU);
            result.guard = trace.guard;
            result.round = trace.round;
            result.sticky = trace.sticky;
            result.round_up = (sign == 0U) &&
                              ((trace.guard | trace.round | trace.sticky) != 0U);

            fraction = trace.kept + (result.round_up ? 1U : 0U);
            if (fraction >= (1U << 10)) {
                result.result_bits = (uint16_t)((sign << 15) | (1U << 10));
            } else {
                result.result_bits = (uint16_t)((sign << 15) | (uint16_t)fraction);
            }
        }
    }

    return result;
}

int main(void)
{
    unsigned left_input;
    unsigned right_input;

    while (scanf("%x %x", &left_input, &right_input) == 2) {
        char fraction_bits[11];
        char raw_bits[23];
        struct fp16_parts lhs = unpack_fp16((uint16_t)left_input);
        struct fp16_parts rhs = unpack_fp16((uint16_t)right_input);

        print_operand(&lhs, "Op1");
        print_operand(&rhs, "Op2");

        if (lhs.kind == FP_NAN || rhs.kind == FP_NAN ||
            ((lhs.kind == FP_INF && rhs.kind == FP_ZERO) ||
             (lhs.kind == FP_ZERO && rhs.kind == FP_INF))) {
            printf("Raw: N/A\n");
            printf("Norm: N/A\n");
            printf("Result: N/A\n");
            continue;
        }

        if (lhs.kind == FP_INF || rhs.kind == FP_INF) {
            uint16_t result_bits = (uint16_t)(((lhs.sign ^ rhs.sign) << 15) | 0x7c00U);

            printf("Raw: N/A\n");
            printf("Norm: N/A\n");
            printf("Result: %04x\n", result_bits);
            continue;
        }

        {
            uint32_t raw_product = (uint32_t)lhs.mantissa * (uint32_t)rhs.mantissa;
            int raw_exp = lhs.exp_unbiased + rhs.exp_unbiased;
            struct finite_result result = multiply_finite(&lhs, &rhs);

            format_binary(raw_product, 22, raw_bits);
            format_binary(result.fraction, 10, fraction_bits);
            printf("Raw: %s E_raw=%d\n", raw_bits, raw_exp);
            printf("Norm: E_norm=%d Fraction=%s G=%u R=%u S=%u Action=%s\n",
                   result.e_norm,
                   fraction_bits,
                   result.guard,
                   result.round,
                   result.sticky,
                   result.round_up ? "Up" : "Truncate");
            printf("Result: %04x\n", result.result_bits);
        }
    }

    return 0;
}
