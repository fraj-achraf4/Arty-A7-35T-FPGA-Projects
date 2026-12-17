#include "fir.h"

void fir_filter(hls::stream<axis_t> &in_stream, hls::stream<axis_t> &out_stream) {
    #pragma HLS INTERFACE axis port=in_stream
    #pragma HLS INTERFACE axis port=out_stream
    #pragma HLS INTERFACE ap_ctrl_none port=return

    static data_t shift_reg[16] = {0};
    const coef_t c[16] = {0.01, 0.02, 0.04, 0.08, 0.10, 0.12, 0.13, 0.13, 
                          0.13, 0.13, 0.12, 0.10, 0.08, 0.04, 0.02, 0.01};

    #pragma HLS ARRAY_PARTITION variable=shift_reg complete
    #pragma HLS ARRAY_PARTITION variable=c complete

    // Read input packet
    axis_t curr_pkt;
    in_stream.read(curr_pkt);
    data_t x = (data_t)curr_pkt.data;

    // FIX 1: Separate shift and MAC — no more race condition
    // Step 1: shift register update
    SHIFT_LOOP: for (int i = 15; i > 0; i--) {
        #pragma HLS UNROLL
        shift_reg[i] = shift_reg[i - 1];
    }
    shift_reg[0] = x;

    // Step 2: MAC (now reads stable values)
    acc_t acc = 0;
    MAC_LOOP: for (int i = 0; i < 16; i++) {
        #pragma HLS UNROLL
        acc += shift_reg[i] * c[i];
    }

    // Prepare output packet
    axis_t out_pkt;

    // FIX 2: Preserve fractional bits — no precision loss
    out_pkt.data = acc.range(31, 0);

    // FIX 3: Explicit keep/strb for 32-bit (4 valid bytes)
    out_pkt.keep = 0xF;
    out_pkt.strb = 0xF;

    // Pass TLAST through (unchanged — was already correct)
    out_pkt.last = curr_pkt.last;

    out_stream.write(out_pkt);
}