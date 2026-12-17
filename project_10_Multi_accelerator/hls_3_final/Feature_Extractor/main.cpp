#include "ap_axi_sdata.h"
#include "hls_stream.h"
typedef ap_axiu<32,0,0,0> pkt;
typedef hls::stream<pkt> stream32;

void dotproduct(stream32 &in, stream32 &out,
                float weights[64], int N) {
#pragma HLS INTERFACE axis port=in
#pragma HLS INTERFACE axis port=out
#pragma HLS INTERFACE s_axilite port=weights
#pragma HLS INTERFACE s_axilite port=N
#pragma HLS INTERFACE s_axilite port=return
#pragma HLS ARRAY_PARTITION variable=weights cyclic factor=4
  float acc = 0.0f;
  for(int i=0;i<N;i++){
#pragma HLS PIPELINE II=1
    pkt p = in.read();
    float v = *((float*)&p.data);
    acc += v * weights[i];
    if(i == N-1){
      pkt q; q.data = *((int*)&acc); q.last=1;
      out.write(q);
    }
  }
}
