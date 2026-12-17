#include "fir.h"

void fir_filter(hls::stream<axis_t> &in_stream, hls::stream<axis_t> &out_stream) {
    // Map ports to AXI4-Stream
    #pragma HLS INTERFACE axis port=in_stream
    #pragma HLS INTERFACE axis port=out_stream
    
    // ap_ctrl_none means this IP has no AXI-Lite control registers.
    // It is fully data-driven. It simply waits for data, processes it, and spits it out.
    #pragma HLS INTERFACE ap_ctrl_none port=return

    static data_t shift_reg[16] = {0};
    const coef_t c[16] = {0.01, 0.02, 0.04, 0.08, 0.10, 0.12, 0.13, 0.13, 
                         0.13, 0.13, 0.12, 0.10, 0.08, 0.04, 0.02, 0.01};

    #pragma HLS ARRAY_PARTITION variable=shift_reg complete
    #pragma HLS ARRAY_PARTITION variable=c complete

    // Read an AXI stream packet
    axis_t curr_pkt;
    in_stream.read(curr_pkt);

    // Extract the 32-bit data and cast to our 16-bit fixed point type
    data_t x = (data_t)curr_pkt.data;
    acc_t acc = 0;

    MAC_LOOP: for (int i = 15; i >= 0; i--) {
        #pragma HLS UNROLL
        if (i == 0) {
            shift_reg[0] = x;
        } else {
            shift_reg[i] = shift_reg[i - 1];
        }
        acc += shift_reg[i] * c[i];
    }

    // Prepare the output packet
    axis_t out_pkt;
    out_pkt.data = (int)acc; // Cast back to integer for the AXI bus
    
    // CRITICAL: Pass the TLAST signal through. The DMA needs this!
    out_pkt.last = curr_pkt.last; 
    out_pkt.keep = -1; // All bytes are valid
    out_pkt.strb = -1;

    // Write to output stream
    out_stream.write(out_pkt);
}