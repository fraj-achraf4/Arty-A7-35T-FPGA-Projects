#ifndef FIR_H
#define FIR_H

#include "ap_fixed.h"

// ap_fixed<Total Bits, Integer Bits>
// 16 bits total, 6 bits integer -> 10 bits fractional
typedef ap_fixed<16, 6> data_t;  
typedef ap_fixed<16, 6> coef_t;  
typedef ap_fixed<32, 12> acc_t;  // Larger accumulator to prevent overflow

#define N 16 // 16-tap filter

void fir_filter(data_t x, data_t *y);

#endif