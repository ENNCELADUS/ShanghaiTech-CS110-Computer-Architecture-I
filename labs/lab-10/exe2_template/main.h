/**
 * Do not modify this file.
 * Shared declarations for the QAM locality lab.
 */
#ifndef MAIN_H
#define MAIN_H

#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <sys/time.h>

typedef struct U8Grid
{
    unsigned int rows;
    unsigned int cols;
    uint8_t *data;
} U8Grid;

typedef struct ReceivedGrid
{
    unsigned int rows;
    unsigned int cols;
    float *rx_i;
    float *rx_q;
    float *inv_gain_by_col;
    float *row_bias_by_row;
} ReceivedGrid;

void *checked_malloc(size_t bytes);
void *checked_calloc(size_t count, size_t bytes);
U8Grid make_u8grid(unsigned int rows, unsigned int cols);
ReceivedGrid make_received_grid(unsigned int rows, unsigned int cols);
void free_received_grid(ReceivedGrid g);
void fill_symbol_grid(U8Grid g, uint32_t seed);
void init_constellation(float i_lut[16], float q_lut[16]);
void prepare_received_grid(U8Grid tx, ReceivedGrid g,
                           const float i_lut[16], const float q_lut[16]);
void write_u8grid(const char *path, U8Grid g);
uint8_t quantize_axis(float x);
uint8_t symbol_scramble_mask(unsigned int r, unsigned int c);
uint8_t next_symbol_state(uint8_t state, uint8_t symbol);
void print_demodulation_stats(unsigned int rows, unsigned int cols,
                              unsigned int rep_count, double seconds);

U8Grid run_qam_pipeline(U8Grid tx, const float i_lut[16], const float q_lut[16],
                        unsigned int rep_count);

#endif
