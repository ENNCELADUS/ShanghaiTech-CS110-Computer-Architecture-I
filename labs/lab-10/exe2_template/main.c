/**
 * Do not modify this file.
 * Driver and helpers for the QAM locality lab.
 *
 * The driver is deterministic:
 * - the input grid is generated from a fixed seed
 * - rows correspond to OFDM symbols
 * - cols correspond to subcarriers
 * - run_qam_pipeline is timed and its output is written to a binary file
 */
#include "main.h"

void *checked_malloc(size_t bytes)
{
    void *ptr = malloc(bytes);
    if (!ptr)
    {
        fprintf(stderr, "malloc failed\n");
        exit(1);
    }
    return ptr;
}

void *checked_calloc(size_t count, size_t bytes)
{
    void *ptr = calloc(count, bytes);
    if (!ptr)
    {
        fprintf(stderr, "calloc failed\n");
        exit(1);
    }
    return ptr;
}

U8Grid make_u8grid(unsigned int rows, unsigned int cols)
{
    U8Grid g;
    g.rows = rows;
    g.cols = cols;
    g.data = (uint8_t *)checked_malloc((size_t)rows * cols * sizeof(uint8_t));
    return g;
}

ReceivedGrid make_received_grid(unsigned int rows, unsigned int cols)
{
    ReceivedGrid g;
    g.rows = rows;
    g.cols = cols;
    g.rx_i = (float *)checked_malloc((size_t)rows * cols * sizeof(float));
    g.rx_q = (float *)checked_malloc((size_t)rows * cols * sizeof(float));
    g.inv_gain_by_col = (float *)checked_malloc((size_t)cols * sizeof(float));
    g.row_bias_by_row = (float *)checked_malloc((size_t)rows * sizeof(float));
    return g;
}

void free_received_grid(ReceivedGrid g)
{
    free(g.rx_i);
    free(g.rx_q);
    free(g.inv_gain_by_col);
    free(g.row_bias_by_row);
}

void fill_symbol_grid(U8Grid g, uint32_t seed)
{
    uint32_t x = seed;
    size_t n = (size_t)g.rows * g.cols;
    for (size_t i = 0; i < n; i++)
    {
        x = x * 1664525u + 1013904223u;
        g.data[i] = (uint8_t)((x >> 28) & 0x0Fu);
    }
}

void init_constellation(float i_lut[16], float q_lut[16])
{
    const float level[4] = {-3.0f, -1.0f, 1.0f, 3.0f};
    for (unsigned int sym = 0; sym < 16; sym++)
    {
        unsigned int i_bits = (sym >> 2) & 0x3u;
        unsigned int q_bits = sym & 0x3u;
        i_lut[sym] = level[i_bits];
        q_lut[sym] = level[q_bits];
    }
}

static float subcarrier_gain(unsigned int c)
{
    static const float gain_lut[4] = {0.5f, 1.0f, 2.0f, 1.0f};
    return gain_lut[c & 0x3u];
}

static float inverse_subcarrier_gain(unsigned int c)
{
    static const float inverse_gain_lut[4] = {2.0f, 1.0f, 0.5f, 1.0f};
    return inverse_gain_lut[c & 0x3u];
}

static float ofdm_symbol_bias(unsigned int r)
{
    static const float bias_lut[4] = {-0.25f, 0.0f, 0.25f, 0.0f};
    return bias_lut[r & 0x3u];
}

uint8_t symbol_scramble_mask(unsigned int r, unsigned int c)
{
    static const uint8_t row_mask_lut[4] = {0x0u, 0x3u, 0x5u, 0x6u};
    static const uint8_t col_mask_lut[4] = {0x0u, 0x1u, 0x4u, 0x8u};
    return (uint8_t)((row_mask_lut[r & 0x3u] ^ col_mask_lut[c & 0x3u]) & 0x0Fu);
}

uint8_t next_symbol_state(uint8_t state, uint8_t symbol)
{
    uint8_t rotated = (uint8_t)(((state << 1) | (state >> 3)) & 0x0Fu);
    return (uint8_t)((rotated ^ symbol ^ 0x9u) & 0x0Fu);
}

void prepare_received_grid(U8Grid tx, ReceivedGrid g,
                           const float i_lut[16], const float q_lut[16])
{
    for (unsigned int c = 0; c < tx.cols; c++)
    {
        g.inv_gain_by_col[c] = inverse_subcarrier_gain(c);
    }
    for (unsigned int r = 0; r < tx.rows; r++)
    {
        size_t row_base = (size_t)r * tx.cols;
        float bias = ofdm_symbol_bias(r);
        g.row_bias_by_row[r] = bias;
        for (unsigned int c = 0; c < tx.cols; c++)
        {
            size_t idx = row_base + c;
            uint8_t sym = (uint8_t)((tx.data[idx] & 0x0Fu) ^ symbol_scramble_mask(r, c));
            float tx_i = i_lut[sym];
            float tx_q = q_lut[sym];
            float gain = subcarrier_gain(c);

            g.rx_i[idx] = tx_i * gain + bias;
            g.rx_q[idx] = tx_q * gain - bias;
        }
    }
}

void write_u8grid(const char *path, U8Grid g)
{
    FILE *fp = fopen(path, "wb");
    if (!fp)
    {
        fprintf(stderr, "cannot open output file %s\n", path);
        exit(1);
    }
    fwrite(&g.rows, sizeof(g.rows), 1, fp);
    fwrite(&g.cols, sizeof(g.cols), 1, fp);
    fwrite(g.data, sizeof(uint8_t), (size_t)g.rows * g.cols, fp);
    fclose(fp);
}

uint8_t quantize_axis(float x)
{
    if (x < -2.0f) return 0;
    if (x < 0.0f) return 1;
    if (x < 2.0f) return 2;
    return 3;
}

void print_demodulation_stats(unsigned int rows, unsigned int cols,
                              unsigned int rep_count, double seconds)
{
    const double bytes_per_symbol = 0.5;
    double symbol_count = (double)rows * cols * rep_count;
    double symbols_per_second = 0.0;
    double communication_MBps = 0.0;

    if (seconds > 0.0)
    {
        symbols_per_second = symbol_count / seconds;
        communication_MBps = (symbols_per_second * bytes_per_symbol) / 1.0e6;
    }

    printf("qam demodulation time: %f\n", seconds);
    printf("qam symbol rate: %.3f Msymbol/s\n", symbols_per_second / 1.0e6);
    printf("qam communication throughput: %.3f MB/s\n", communication_MBps);
}

int main(int argc, char **argv)
{
    if (argc < 5)
    {
        fprintf(stderr,
                "Usage: ./qam <output.bin> <num_ofdm_symbols> <num_subcarriers> <rep_count>\n");
        return 1;
    }

    unsigned int rows = 0, cols = 0, rep_count = 0;
    if (sscanf(argv[2], "%u", &rows) != 1 ||
        sscanf(argv[3], "%u", &cols) != 1 ||
        sscanf(argv[4], "%u", &rep_count) != 1)
    {
        fprintf(stderr, "invalid numeric argument\n");
        return 1;
    }
    if (rows == 0 || cols == 0)
    {
        fprintf(stderr, "rows and cols must be positive\n");
        return 1;
    }
    if (rep_count == 0)
    {
        fprintf(stderr, "rep_count must be positive\n");
        return 1;
    }

    float i_lut[16], q_lut[16];
    init_constellation(i_lut, q_lut);

    U8Grid tx = make_u8grid(rows, cols);
    fill_symbol_grid(tx, 0x12345678u);

    struct timeval start_time, stop_time, elapsed_time;
    gettimeofday(&start_time, NULL);
    U8Grid rx = run_qam_pipeline(tx, i_lut, q_lut, rep_count);
    gettimeofday(&stop_time, NULL);
    timersub(&stop_time, &start_time, &elapsed_time);
    printf("total qam pipeline time: %f\n",
           elapsed_time.tv_sec + elapsed_time.tv_usec / 1000000.0);

    write_u8grid(argv[1], rx);

    free(tx.data);
    free(rx.data);
    return 0;
}
