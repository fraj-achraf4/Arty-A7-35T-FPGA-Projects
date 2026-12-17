#include "fir.h"

void fir_filter(data_t x, data_t *y) {
    // Map ports to AXI4-Lite for MicroBlaze communication
    #pragma HLS INTERFACE s_axilite port=x bundle=CTRL
    #pragma HLS INTERFACE s_axilite port=y bundle=CTRL
    #pragma HLS INTERFACE s_axilite port=return bundle=CTRL

    // Pipeline the function to process one sample per clock cycle
    #pragma HLS PIPELINE II=1

    static data_t shift_reg[N] = {0};
    
    // Example Low-Pass Filter Coefficients
    const coef_t c[N] = {0.01, 0.02, 0.04, 0.08, 0.10, 0.12, 0.13, 0.13, 
                         0.13, 0.13, 0.12, 0.10, 0.08, 0.04, 0.02, 0.01};

    // Partition arrays so we can read 4 values per clock cycle (required for unroll factor=4)
    #pragma HLS ARRAY_PARTITION variable=shift_reg cyclic factor=4 dim=1
    #pragma HLS ARRAY_PARTITION variable=c cyclic factor=4 dim=1

    acc_t acc = 0;

    // Shift and Accumulate Loop
    MAC_LOOP: for (int i = N - 1; i >= 0; i--) {
        // Unroll the loop to execute 4 MACs in parallel per clock
        #pragma HLS UNROLL factor=4
        
        if (i == 0) {
            shift_reg[0] = x;
        } else {
            shift_reg[i] = shift_reg[i - 1];
        }
        acc += shift_reg[i] * c[i];
    }
    *y = (data_t)acc;
}