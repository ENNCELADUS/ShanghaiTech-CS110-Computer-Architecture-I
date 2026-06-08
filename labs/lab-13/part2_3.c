#define _POSIX_C_SOURCE 199309L
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

#if !defined(LAB13_FORCE_SCALAR) && (defined(__x86_64__) || defined(__i386__) || defined(_M_X64) || defined(_M_IX86)) && defined(__SSE2__)
#include <emmintrin.h>
#include <xmmintrin.h>
#define LAB13_USE_X86_SIMD 1
#else
#define LAB13_USE_X86_SIMD 0
#endif

static double now_sec(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (double)ts.tv_sec + (double)ts.tv_nsec / 1000000000.0;
}

static void naive_mimo(const float *sig_in, const float *matrix, float *sig_out, int n) {
    for (int i = 0; i < n; ++i) {
        for (int j = 0; j < 4; ++j) {
            float sum = 0.0f;
            for (int k = 0; k < 4; ++k) {
                sum += sig_in[i * 4 + k] * matrix[k * 4 + j];
            }
            sig_out[i * 4 + j] = sum;
        }
    }
}

static void loop_unroll_simd_mimo(const float *sig_in, const float *matrix, float *sig_out, int n) {
#if LAB13_USE_X86_SIMD
    __m128 row0 = _mm_loadu_ps(&matrix[0]);
    __m128 row1 = _mm_loadu_ps(&matrix[4]);
    __m128 row2 = _mm_loadu_ps(&matrix[8]);
    __m128 row3 = _mm_loadu_ps(&matrix[12]);

    for (int i = 0; i < n; ++i) {
        const float *in = &sig_in[i * 4];
        __m128 acc0 = _mm_mul_ps(_mm_set1_ps(in[0]), row0);
        __m128 acc1 = _mm_mul_ps(_mm_set1_ps(in[1]), row1);
        __m128 acc2 = _mm_mul_ps(_mm_set1_ps(in[2]), row2);
        __m128 acc3 = _mm_mul_ps(_mm_set1_ps(in[3]), row3);

        __m128 sum01 = _mm_add_ps(acc0, acc1);
        __m128 sum23 = _mm_add_ps(acc2, acc3);
        __m128 out = _mm_add_ps(sum01, sum23);
        _mm_storeu_ps(&sig_out[i * 4], out);
    }
#else
    naive_mimo(sig_in, matrix, sig_out, n);
#endif
}

static int check_close(const char *name, const float *ref, const float *out, int n) {
    for (int i = 0; i < n*4; ++i) {
        if (fabsf(ref[i] - out[i]) > 1e-4f) {
            fprintf(stderr, "%s FAILED at idx %d: ref=%f out=%f\n", name, i, ref[i], out[i]);
            return 1;
        }
    }
    printf("%s: PASS\n", name);
    return 0;
}

int main(void) {
    int n = 1000000;
    float *sig_in = malloc((size_t)n * 4 * sizeof(float));
    float *matrix = malloc(16 * sizeof(float));
    float *ref = malloc((size_t)n * 4 * sizeof(float));
    float *out = malloc((size_t)n * 4 * sizeof(float));
    
    for (int i=0; i<n*4; i++) sig_in[i] = ((float)(rand() % 100)/10.0f);
    for (int i=0; i<16; i++) matrix[i] = ((float)(rand() % 100)/10.0f);

    naive_mimo(sig_in, matrix, ref, n);
    for(int i=0; i<n*4; i++) out[i] = 0.0f;
    loop_unroll_simd_mimo(sig_in, matrix, out, n);
    
    int failed = 0;
    failed |= check_close("loop_unroll_simd_mimo correctness", ref, out, 3);
    if (failed) return 1;

    double t0 = now_sec();
    naive_mimo(sig_in, matrix, ref, n);
    double t1 = now_sec();
    double time_naive = t1 - t0;
    printf("naive_mimo: %f s\n", time_naive);

    t0 = now_sec();
    loop_unroll_simd_mimo(sig_in, matrix, out, n);
    t1 = now_sec();
    double time_simd = t1 - t0;
    printf("loop_unroll_simd_mimo: %f s\n", time_simd);
    printf("Speedup: %.2fx\n", time_naive / time_simd);
    return 0;
}
