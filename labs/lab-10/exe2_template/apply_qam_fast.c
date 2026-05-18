#include "main.h"

/*
 * Student work file.
 *
 * Keep the observable behavior identical to apply_qam_base.c, but improve
 * performance.
 *
 * The setup phase is provided in shared code. This file handles receiver-side
 * storage and demodulation.
 *
 * You may reorganize the implementation and add helper functions if needed,
 * but keep the public function signature unchanged and preserve the final
 * output symbols.
 */

/**********You need to modify the code below this section***********/
typedef struct QAMRecord
{
    float rx_i;
    uint8_t channel_trace[64];
    float inv_gain;
    uint8_t eq_scratch[64];
    float rx_q;
    uint8_t pilot_history[64];
    float row_bias;
} QAMRecord;

static void load_receiver_records_row_major(ReceivedGrid input, QAMRecord *grid,
                                            const uint8_t *symbol_state)
{
    for (unsigned int r = 0; r < input.rows; r++)
    {
        size_t row_base = (size_t)r * input.cols;
        for (unsigned int c = 0; c < input.cols; c++)
        {
            size_t idx = row_base + c;
            uint8_t state = symbol_state[idx];
            grid[idx].rx_i = input.rx_i[idx];
            grid[idx].inv_gain = input.inv_gain_by_col[c];
            grid[idx].rx_q = input.rx_q[idx];
            grid[idx].row_bias = input.row_bias_by_row[r];
            grid[idx].channel_trace[c & 0x3Fu] = (uint8_t)(state & 0x3u);
            grid[idx].eq_scratch[r & 0x3Fu] = (uint8_t)((state >> 2) & 0x1u);
            grid[idx].pilot_history[(r + c) & 0x3Fu] = (uint8_t)((state >> 3) & 0x1u);
        }
    }
}

static void demodulate_col_major(QAMRecord *grid, U8Grid rx, uint8_t *symbol_state)
{
    for (unsigned int c = 0; c < rx.cols; c++)
    {
        for (unsigned int r = 0; r < rx.rows; r++)
        {
            size_t idx = (size_t)r * rx.cols + c;
            uint8_t state = (uint8_t)(grid[idx].channel_trace[c & 0x3Fu] & 0x3u);
            uint8_t symbol;
            state |= (uint8_t)((grid[idx].eq_scratch[r & 0x3Fu] & 0x1u) << 2);
            state |= (uint8_t)((grid[idx].pilot_history[(r + c) & 0x3Fu] & 0x1u) << 3);
            float eq_i = (grid[idx].rx_i - grid[idx].row_bias) * grid[idx].inv_gain;
            float eq_q = (grid[idx].rx_q + grid[idx].row_bias) * grid[idx].inv_gain;
            uint8_t i_bits = quantize_axis(eq_i);
            uint8_t q_bits = quantize_axis(eq_q);
            symbol = (uint8_t)(((i_bits << 2) | q_bits) ^
                               symbol_scramble_mask(r, c) ^ state);
            symbol_state[idx] = next_symbol_state(state, symbol);
            rx.data[idx] = symbol;
        }
    }
}

U8Grid run_qam_pipeline(U8Grid tx, const float i_lut[16], const float q_lut[16],
                        unsigned int rep_count)
{
    struct timeval start_time, stop_time, elapsed_time;
    size_t n = (size_t)tx.rows * tx.cols;
    ReceivedGrid input = make_received_grid(tx.rows, tx.cols);
    QAMRecord *grid = (QAMRecord *)checked_malloc(n * sizeof(QAMRecord));
    uint8_t *symbol_state = (uint8_t *)checked_calloc(n, sizeof(uint8_t));
    U8Grid rx = make_u8grid(tx.rows, tx.cols);

    prepare_received_grid(tx, input, i_lut, q_lut);

    gettimeofday(&start_time, NULL);
    for (unsigned int rep = 0; rep < rep_count; rep++)
    {
        load_receiver_records_row_major(input, grid, symbol_state);
        demodulate_col_major(grid, rx, symbol_state);
    }
    gettimeofday(&stop_time, NULL);
    timersub(&stop_time, &start_time, &elapsed_time);
    print_demodulation_stats(tx.rows, tx.cols, rep_count,
                             elapsed_time.tv_sec + elapsed_time.tv_usec / 1000000.0);

    free_received_grid(input);
    free(grid);
    free(symbol_state);
    return rx;
}
/**********You need to modify the code above this section***********/
