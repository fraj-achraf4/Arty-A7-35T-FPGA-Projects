#ifndef FIR_H
#define FIR_H

#include "ap_fixed.h"
#include "hls_stream.h"
#include "ap_axi_sdata.h"

// AXI-Stream packets are usually 32-bit aligned for standard DMA
typedef ap_axis<32, 0, 0, 0> axis_t; 

// Our math types stay the same
typedef ap_fixed<16, 6> data_t;
typedef ap_fixed<16, 6> coef_t;
typedef ap_fixed<32, 12> acc_t;

void fir_filter(hls::stream<axis_t> &in_stream, hls::stream<axis_t> &out_stream);

#endif