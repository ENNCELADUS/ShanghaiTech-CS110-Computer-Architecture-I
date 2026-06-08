#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#if !defined(LAB13_FORCE_SCALAR) && (defined(__x86_64__) || defined(__i386__) || defined(_M_X64) || defined(_M_IX86)) && defined(__SSE2__)
#include <emmintrin.h>
#include <xmmintrin.h>
#define LAB13_USE_X86_SIMD 1
#else
#define LAB13_USE_X86_SIMD 0
#endif

const float CLIP_MAX = 5.0f;
const float CLIP_MIN = -5.0f;

static void naive_clip_signal(const float *a, float *c, size_t len) {
    for (size_t i = 0; i < len; ++i) {
        float val = a[i];
        if (val > CLIP_MAX) val = CLIP_MAX;
        if (val < CLIP_MIN) val = CLIP_MIN;
        c[i] = val;
    }
}

static void simd_clip_signal(const float *a, float *c, size_t len) {
#if LAB13_USE_X86_SIMD
    // (void) casts suppress "unused parameter" warnings until you write the loop body.
    // Once you use `a` and `c` below, you may remove these lines.
    (void)a; (void)c;
    size_t i = 0;

    // TODO: Initialize loop max/min constants using _mm_set1_ps

    // TODO: Write the SIMD loop for clipping the signal (4 floats at a time)
    for (; i + 4 <= len; i += 4) {

    }

    // TODO: Handle tail/fringe elements (the last len % 4 elements)
    // Hint: fall back to scalar processing for the remaining indices i..len-1

#else
    naive_clip_signal(a, c, len);
#endif
}

static void fill_case(float *a, size_t len, uint32_t seed) {
    srand(seed);
    for (size_t i = 0; i < len; ++i) {
        a[i] = ((float)(rand() % 2000) / 100.0f) - 10.0f; // Random between -10 and +10
    }
}

static int run_case(const char *name, size_t len, uint32_t seed) {
    float *a = malloc(len * sizeof(float));
    float *ref = malloc(len * sizeof(float));
    float *out = malloc(len * sizeof(float));

    fill_case(a, len, seed);
    for (size_t i=0; i<len; i++) { out[i] = -999.0f; ref[i] = 0.0f; }

    naive_clip_signal(a, ref, len);
    simd_clip_signal(a, out, len);

    for (size_t i = 0; i < len; ++i) {
        if (ref[i] != out[i]) {
            fprintf(stderr, "%s FAILED at %zu: ref=%f out=%f a=%f\n", name, i, ref[i], out[i], a[i]);
            return 1;
        }
    }
    printf("%s: PASS (len=%zu)\n", name, len);
    free(a); free(ref); free(out);
    return 0;
}

int main(void) {
    int failed = 0;
    failed |= run_case("case_basic_multiple_of_4", 40, 1u);
    failed |= run_case("case_tail_len_37", 37, 7u);
    failed |= run_case("case_tail_len_43", 43, 13u);
    if (!failed) printf("All part1 checks passed.\n");
    return failed;
}
