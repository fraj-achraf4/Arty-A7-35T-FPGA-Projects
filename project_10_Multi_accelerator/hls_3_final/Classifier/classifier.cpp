#include "ap_axi_sdata.h"
#include "hls_stream.h"
typedef ap_axiu<32,0,0,0> pkt;
typedef hls::stream<pkt> stream32;

void argmax(stream32 &in, stream32 &out, int N) {
#pragma HLS INTERFACE axis port=in
#pragma HLS INTERFACE axis port=out
#pragma HLS INTERFACE s_axilite port=N
#pragma HLS INTERFACE s_axilite port=return
  float max_val = -1e38f;
  int   max_idx = 0;
  for(int i=0;i<N;i++){
#pragma HLS PIPELINE II=1
    pkt p = in.read();
    float v = *((float*)&p.data);
    if(v > max_val){ max_val=v; max_idx=i; }
  }
  pkt q; q.data = max_idx; q.last=1;
  out.write(q);
}