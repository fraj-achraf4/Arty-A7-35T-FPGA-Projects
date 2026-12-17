#include "ap_axi_sdata.h"
#include "hls_stream.h"
typedef ap_axiu<32,0,0,0> pkt;
typedef hls::stream<pkt> stream32;

void normalize(stream32 &in, stream32 &out, int N,
               float mean, float std_dev) {
#pragma HLS INTERFACE axis port=in
#pragma HLS INTERFACE axis port=out
#pragma HLS INTERFACE s_axilite port=N
#pragma HLS INTERFACE s_axilite port=mean
#pragma HLS INTERFACE s_axilite port=std_dev
#pragma HLS INTERFACE s_axilite port=return
  for(int i=0;i<N;i++){
#pragma HLS PIPELINE II=1
    pkt p = in.read();
    float val = *((float*)&p.data);
    float norm = (val - mean) / std_dev;
    p.data = *((int*)&norm);
    out.write(p);
  }
}