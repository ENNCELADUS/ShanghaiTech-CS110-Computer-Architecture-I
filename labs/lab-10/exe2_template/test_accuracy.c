/**
 * Do not modify this file.
 * Compare the generated outputs.
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>

static uint8_t *load_grid(const char *path, unsigned int *rows, unsigned int *cols)
{
    FILE *fp = fopen(path, "rb");
    if (!fp)
    {
        fprintf(stderr, "cannot open %s\n", path);
        exit(1);
    }
    if (fread(rows, sizeof(*rows), 1, fp) != 1)
    {
        fprintf(stderr, "failed to read rows from %s\n", path);
        fclose(fp);
        exit(1);
    }
    if (fread(cols, sizeof(*cols), 1, fp) != 1)
    {
        fprintf(stderr, "failed to read cols from %s\n", path);
        fclose(fp);
        exit(1);
    }
    size_t n = (size_t)(*rows) * (*cols);
    uint8_t *buf = (uint8_t *)malloc(n);
    if (!buf)
    {
        fprintf(stderr, "malloc failed\n");
        fclose(fp);
        exit(1);
    }
    if (fread(buf, 1, n, fp) != n)
    {
        fprintf(stderr, "failed to read grid data from %s\n", path);
        free(buf);
        fclose(fp);
        exit(1);
    }
    fclose(fp);
    return buf;
}

int main(int argc, char **argv)
{
    if (argc < 3)
    {
        fprintf(stderr, "Usage: ./test_accuracy base.bin fast.bin\n");
        return 1;
    }

    unsigned int r0 = 0, c0 = 0, r1 = 0, c1 = 0;
    uint8_t *a = load_grid(argv[1], &r0, &c0);
    uint8_t *b = load_grid(argv[2], &r1, &c1);

    if (r0 != r1 || c0 != c1)
    {
        printf("FAIL: shape mismatch\n");
        free(a);
        free(b);
        return 1;
    }

    size_t n = (size_t)r0 * c0;
    size_t diff = 0;
    for (size_t i = 0; i < n; i++)
    {
        if (a[i] != b[i]) diff++;
    }

    if (diff == 0)
        printf("PASS\n");
    else
        printf("FAIL: %zu mismatched symbols\n", diff);

    free(a);
    free(b);
    return diff == 0 ? 0 : 1;
}
