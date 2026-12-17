; ModuleID = 'C:/project_test_vivado/hls_3_final/Feature_Extractor/Feature_Extractor/hls/.autopilot/db/a.g.ld.5.gdce.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-i64:64-i128:128-i256:256-i512:512-i1024:1024-i2048:2048-i4096:4096-n8:16:32:64-S128-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024"
target triple = "fpga64-xilinx-none"

%"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>" = type { %"struct.hls::axis<ap_uint<32>, 0, 0, 0, '8', false>" }
%"struct.hls::axis<ap_uint<32>, 0, 0, 0, '8', false>" = type { %"struct.ap_uint<32>", %"struct.ap_uint<4>", %"struct.ap_uint<4>", %"struct.hls::axis_disabled_signal", %"struct.ap_uint<1>", %"struct.hls::axis_disabled_signal", %"struct.hls::axis_disabled_signal" }
%"struct.ap_uint<32>" = type { %"struct.ap_int_base<32, false>" }
%"struct.ap_int_base<32, false>" = type { %"struct.ssdm_int<32, false>" }
%"struct.ssdm_int<32, false>" = type { i32 }
%"struct.ap_uint<4>" = type { %"struct.ap_int_base<4, false>" }
%"struct.ap_int_base<4, false>" = type { %"struct.ssdm_int<4, false>" }
%"struct.ssdm_int<4, false>" = type { i4 }
%"struct.ap_uint<1>" = type { %"struct.ap_int_base<1, false>" }
%"struct.ap_int_base<1, false>" = type { %"struct.ssdm_int<1, false>" }
%"struct.ssdm_int<1, false>" = type { i1 }
%"struct.hls::axis_disabled_signal" = type { i8 }

; Function Attrs: inaccessiblememonly nounwind willreturn
declare void @llvm.sideeffect() #0

; Function Attrs: noinline willreturn
define void @apatb_dotproduct_ir(%"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* noalias nonnull dereferenceable(12) %in, %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* noalias nonnull dereferenceable(12) %out, float* noalias nocapture nonnull readonly "fpga.decayed.dim.hint"="64" "partition" %weights, i32 %N) local_unnamed_addr #1 {
entry:
  %in_copy.data = alloca i32, align 512
  %in_copy.keep = alloca i4, align 512
  %in_copy.strb = alloca i4, align 512
  %in_copy.last = alloca i1, align 512
  %out_copy.data = alloca i32, align 512
  %out_copy.keep = alloca i4, align 512
  %out_copy.strb = alloca i4, align 512
  %out_copy.last = alloca i1, align 512
  %0 = bitcast float* %weights to [64 x float]*
  %weights_copy_0 = alloca [16 x float], align 512
  %weights_copy_1 = alloca [16 x float], align 512
  %weights_copy_2 = alloca [16 x float], align 512
  %weights_copy_3 = alloca [16 x float], align 512
  %_0 = getelementptr [16 x float], [16 x float]* %weights_copy_0, i64 0, i64 0
  %_1 = getelementptr [16 x float], [16 x float]* %weights_copy_1, i64 0, i64 0
  %_2 = getelementptr [16 x float], [16 x float]* %weights_copy_2, i64 0, i64 0
  %_3 = getelementptr [16 x float], [16 x float]* %weights_copy_3, i64 0, i64 0
  call void @copy_in(%"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* nonnull %in, i32* nonnull align 512 %in_copy.data, i4* nonnull align 512 %in_copy.keep, i4* nonnull align 512 %in_copy.strb, i1* nonnull align 512 %in_copy.last, %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* nonnull %out, i32* nonnull align 512 %out_copy.data, i4* nonnull align 512 %out_copy.keep, i4* nonnull align 512 %out_copy.strb, i1* nonnull align 512 %out_copy.last, [64 x float]* nonnull %0, [16 x float]* nonnull align 512 %weights_copy_0, [16 x float]* nonnull align 512 %weights_copy_1, [16 x float]* nonnull align 512 %weights_copy_2, [16 x float]* nonnull align 512 %weights_copy_3)
  call void @llvm.sideeffect() #10 [ "xlx_array_partition"(float* %_0, i32 999, i32 1, i32 1, i1 false) ], !dbg !15
  call void @llvm.sideeffect() #10 [ "xlx_array_partition"(float* %_1, i32 999, i32 1, i32 1, i1 false) ], !dbg !15
  call void @llvm.sideeffect() #10 [ "xlx_array_partition"(float* %_2, i32 999, i32 1, i32 1, i1 false) ], !dbg !15
  call void @llvm.sideeffect() #10 [ "xlx_array_partition"(float* %_3, i32 999, i32 1, i32 1, i1 false) ], !dbg !15
  call void @llvm.sideeffect() #10 [ "xlx_array_partition"(float* %_0, i32 998, i32 1, i32 0, i1 false) ], !dbg !15
  call void @llvm.sideeffect() #10 [ "xlx_array_partition"(float* %_1, i32 998, i32 1, i32 0, i1 false) ], !dbg !15
  call void @llvm.sideeffect() #10 [ "xlx_array_partition"(float* %_2, i32 998, i32 1, i32 0, i1 false) ], !dbg !15
  call void @llvm.sideeffect() #10 [ "xlx_array_partition"(float* %_3, i32 998, i32 1, i32 0, i1 false) ], !dbg !15
  call void @apatb_dotproduct_hw(i32* %in_copy.data, i4* %in_copy.keep, i4* %in_copy.strb, i1* %in_copy.last, i32* %out_copy.data, i4* %out_copy.keep, i4* %out_copy.strb, i1* %out_copy.last, [16 x float]* %weights_copy_0, [16 x float]* %weights_copy_1, [16 x float]* %weights_copy_2, [16 x float]* %weights_copy_3, i32 %N)
  call void @copy_back(%"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* %in, i32* %in_copy.data, i4* %in_copy.keep, i4* %in_copy.strb, i1* %in_copy.last, %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* %out, i32* %out_copy.data, i4* %out_copy.keep, i4* %out_copy.strb, i1* %out_copy.last, [64 x float]* %0, [16 x float]* %weights_copy_0, [16 x float]* %weights_copy_1, [16 x float]* %weights_copy_2, [16 x float]* %weights_copy_3)
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @arraycpy_hls.p0a64f32([64 x float]* "orig.arg.no"="0" %dst, [64 x float]* readonly "orig.arg.no"="1" %src, i64 "orig.arg.no"="2" %num) local_unnamed_addr #2 {
entry:
  %0 = icmp eq [64 x float]* %src, null
  %1 = icmp eq [64 x float]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %dst.addr = getelementptr [64 x float], [64 x float]* %dst, i64 0, i64 %for.loop.idx2
  %src.addr = getelementptr [64 x float], [64 x float]* %src, i64 0, i64 %for.loop.idx2
  %3 = load float, float* %src.addr, align 4
  store float %3, float* %dst.addr, align 4
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: nounwind willreturn
declare void @llvm.assume(i1) #3

; Function Attrs: argmemonly noinline norecurse willreturn
define void @arraycpy_hls.p0a64f32.4.5([16 x float]* "orig.arg.no"="0" "unpacked"="0.0" %dst_0, [16 x float]* "orig.arg.no"="0" "unpacked"="0.1" %dst_1, [16 x float]* "orig.arg.no"="0" "unpacked"="0.2" %dst_2, [16 x float]* "orig.arg.no"="0" "unpacked"="0.3" %dst_3, [64 x float]* readonly "orig.arg.no"="1" %src, i64 "orig.arg.no"="2" %num) #2 {
entry:
  %0 = icmp eq [64 x float]* %src, null
  %1 = icmp eq [16 x float]* %dst_0, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %dst.addr.exit, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %dst.addr.exit ]
  %3 = udiv i64 %for.loop.idx2, 4
  %4 = urem i64 %for.loop.idx2, 4
  %dst.addr_0 = getelementptr [16 x float], [16 x float]* %dst_0, i64 0, i64 %3
  %dst.addr_1 = getelementptr [16 x float], [16 x float]* %dst_1, i64 0, i64 %3
  %dst.addr_2 = getelementptr [16 x float], [16 x float]* %dst_2, i64 0, i64 %3
  %dst.addr_3 = getelementptr [16 x float], [16 x float]* %dst_3, i64 0, i64 %3
  %src.addr = getelementptr [64 x float], [64 x float]* %src, i64 0, i64 %for.loop.idx2
  %5 = load float, float* %src.addr, align 4
  switch i64 %4, label %dst.addr.case.3 [
    i64 0, label %dst.addr.case.0
    i64 1, label %dst.addr.case.1
    i64 2, label %dst.addr.case.2
  ]

dst.addr.case.0:                                  ; preds = %for.loop
  store float %5, float* %dst.addr_0, align 4
  br label %dst.addr.exit

dst.addr.case.1:                                  ; preds = %for.loop
  store float %5, float* %dst.addr_1, align 4
  br label %dst.addr.exit

dst.addr.case.2:                                  ; preds = %for.loop
  store float %5, float* %dst.addr_2, align 4
  br label %dst.addr.exit

dst.addr.case.3:                                  ; preds = %for.loop
  %6 = icmp eq i64 %4, 3
  call void @llvm.assume(i1 %6)
  store float %5, float* %dst.addr_3, align 4
  br label %dst.addr.exit

dst.addr.exit:                                    ; preds = %dst.addr.case.3, %dst.addr.case.2, %dst.addr.case.1, %dst.addr.case.0
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %dst.addr.exit, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal void @onebyonecpy_hls.p0a64f32.3.6([16 x float]* noalias align 512 "orig.arg.no"="0" "unpacked"="0.0" %dst_0, [16 x float]* noalias align 512 "orig.arg.no"="0" "unpacked"="0.1" %dst_1, [16 x float]* noalias align 512 "orig.arg.no"="0" "unpacked"="0.2" %dst_2, [16 x float]* noalias align 512 "orig.arg.no"="0" "unpacked"="0.3" %dst_3, [64 x float]* noalias readonly "orig.arg.no"="1" %src) #4 {
entry:
  %0 = icmp eq [16 x float]* %dst_0, null
  %1 = icmp eq [64 x float]* %src, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @arraycpy_hls.p0a64f32.4.5([16 x float]* nonnull %dst_0, [16 x float]* %dst_1, [16 x float]* %dst_2, [16 x float]* %dst_3, [64 x float]* nonnull %src, i64 64)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal void @copy_in(%"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* noalias "orig.arg.no"="0", i32* noalias align 512 "orig.arg.no"="1" "unpacked"="1.0" %_V_data_V, i4* noalias align 512 "orig.arg.no"="1" "unpacked"="1.1" %_V_keep_V, i4* noalias align 512 "orig.arg.no"="1" "unpacked"="1.2" %_V_strb_V, i1* noalias align 512 "orig.arg.no"="1" "unpacked"="1.3" %_V_last_V, %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* noalias "orig.arg.no"="2", i32* noalias align 512 "orig.arg.no"="3" "unpacked"="3.0" %_V_data_V1, i4* noalias align 512 "orig.arg.no"="3" "unpacked"="3.1" %_V_keep_V2, i4* noalias align 512 "orig.arg.no"="3" "unpacked"="3.2" %_V_strb_V3, i1* noalias align 512 "orig.arg.no"="3" "unpacked"="3.3" %_V_last_V4, [64 x float]* noalias readonly "orig.arg.no"="4", [16 x float]* noalias align 512 "orig.arg.no"="5" "unpacked"="5.0" %_0, [16 x float]* noalias align 512 "orig.arg.no"="5" "unpacked"="5.1" %_1, [16 x float]* noalias align 512 "orig.arg.no"="5" "unpacked"="5.2" %_2, [16 x float]* noalias align 512 "orig.arg.no"="5" "unpacked"="5.3" %_3) #5 {
entry:
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>.27"(i32* align 512 %_V_data_V, i4* align 512 %_V_keep_V, i4* align 512 %_V_strb_V, i1* align 512 %_V_last_V, %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* %0)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>.27"(i32* align 512 %_V_data_V1, i4* align 512 %_V_keep_V2, i4* align 512 %_V_strb_V3, i1* align 512 %_V_last_V4, %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* %1)
  call void @onebyonecpy_hls.p0a64f32.3.6([16 x float]* align 512 %_0, [16 x float]* align 512 %_1, [16 x float]* align 512 %_2, [16 x float]* align 512 %_3, [64 x float]* %2)
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @arraycpy_hls.p0a64f32.12.13([64 x float]* "orig.arg.no"="0" %dst, [16 x float]* readonly "orig.arg.no"="1" "unpacked"="1.0" %src_0, [16 x float]* readonly "orig.arg.no"="1" "unpacked"="1.1" %src_1, [16 x float]* readonly "orig.arg.no"="1" "unpacked"="1.2" %src_2, [16 x float]* readonly "orig.arg.no"="1" "unpacked"="1.3" %src_3, i64 "orig.arg.no"="2" %num) #2 {
entry:
  %0 = icmp eq [16 x float]* %src_0, null
  %1 = icmp eq [64 x float]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %src.addr.exit, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %src.addr.exit ]
  %3 = udiv i64 %for.loop.idx2, 4
  %4 = urem i64 %for.loop.idx2, 4
  %dst.addr = getelementptr [64 x float], [64 x float]* %dst, i64 0, i64 %for.loop.idx2
  %src.addr_0 = getelementptr [16 x float], [16 x float]* %src_0, i64 0, i64 %3
  %src.addr_1 = getelementptr [16 x float], [16 x float]* %src_1, i64 0, i64 %3
  %src.addr_2 = getelementptr [16 x float], [16 x float]* %src_2, i64 0, i64 %3
  %src.addr_3 = getelementptr [16 x float], [16 x float]* %src_3, i64 0, i64 %3
  switch i64 %4, label %src.addr.case.3 [
    i64 0, label %src.addr.case.0
    i64 1, label %src.addr.case.1
    i64 2, label %src.addr.case.2
  ]

src.addr.case.0:                                  ; preds = %for.loop
  %_0 = load float, float* %src.addr_0, align 4
  br label %src.addr.exit

src.addr.case.1:                                  ; preds = %for.loop
  %_1 = load float, float* %src.addr_1, align 4
  br label %src.addr.exit

src.addr.case.2:                                  ; preds = %for.loop
  %_2 = load float, float* %src.addr_2, align 4
  br label %src.addr.exit

src.addr.case.3:                                  ; preds = %for.loop
  %5 = icmp eq i64 %4, 3
  call void @llvm.assume(i1 %5)
  %_3 = load float, float* %src.addr_3, align 4
  br label %src.addr.exit

src.addr.exit:                                    ; preds = %src.addr.case.3, %src.addr.case.2, %src.addr.case.1, %src.addr.case.0
  %6 = phi float [ %_0, %src.addr.case.0 ], [ %_1, %src.addr.case.1 ], [ %_2, %src.addr.case.2 ], [ %_3, %src.addr.case.3 ]
  store float %6, float* %dst.addr, align 4
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %src.addr.exit, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal void @onebyonecpy_hls.p0a64f32.11.14([64 x float]* noalias "orig.arg.no"="0" %dst, [16 x float]* noalias readonly align 512 "orig.arg.no"="1" "unpacked"="1.0" %src_0, [16 x float]* noalias readonly align 512 "orig.arg.no"="1" "unpacked"="1.1" %src_1, [16 x float]* noalias readonly align 512 "orig.arg.no"="1" "unpacked"="1.2" %src_2, [16 x float]* noalias readonly align 512 "orig.arg.no"="1" "unpacked"="1.3" %src_3) #4 {
entry:
  %0 = icmp eq [64 x float]* %dst, null
  %1 = icmp eq [16 x float]* %src_0, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @arraycpy_hls.p0a64f32.12.13([64 x float]* nonnull %dst, [16 x float]* nonnull %src_0, [16 x float]* %src_1, [16 x float]* %src_2, [16 x float]* %src_3, i64 64)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal void @copy_out(%"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* noalias "orig.arg.no"="0", i32* noalias align 512 "orig.arg.no"="1" "unpacked"="1.0" %_V_data_V, i4* noalias align 512 "orig.arg.no"="1" "unpacked"="1.1" %_V_keep_V, i4* noalias align 512 "orig.arg.no"="1" "unpacked"="1.2" %_V_strb_V, i1* noalias align 512 "orig.arg.no"="1" "unpacked"="1.3" %_V_last_V, %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* noalias "orig.arg.no"="2", i32* noalias align 512 "orig.arg.no"="3" "unpacked"="3.0" %_V_data_V1, i4* noalias align 512 "orig.arg.no"="3" "unpacked"="3.1" %_V_keep_V2, i4* noalias align 512 "orig.arg.no"="3" "unpacked"="3.2" %_V_strb_V3, i1* noalias align 512 "orig.arg.no"="3" "unpacked"="3.3" %_V_last_V4, [64 x float]* noalias "orig.arg.no"="4", [16 x float]* noalias readonly align 512 "orig.arg.no"="5" "unpacked"="5.0" %_0, [16 x float]* noalias readonly align 512 "orig.arg.no"="5" "unpacked"="5.1" %_1, [16 x float]* noalias readonly align 512 "orig.arg.no"="5" "unpacked"="5.2" %_2, [16 x float]* noalias readonly align 512 "orig.arg.no"="5" "unpacked"="5.3" %_3) #6 {
entry:
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"(%"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* %0, i32* align 512 %_V_data_V, i4* align 512 %_V_keep_V, i4* align 512 %_V_strb_V, i1* align 512 %_V_last_V)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"(%"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* %1, i32* align 512 %_V_data_V1, i4* align 512 %_V_keep_V2, i4* align 512 %_V_strb_V3, i1* align 512 %_V_last_V4)
  call void @onebyonecpy_hls.p0a64f32.11.14([64 x float]* %2, [16 x float]* align 512 %_0, [16 x float]* align 512 %_1, [16 x float]* align 512 %_2, [16 x float]* align 512 %_3)
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"onebyonecpy_hls.p0class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"(%"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* noalias %dst, i32* noalias align 512 "unpacked"="1.0" %src_V_data_V, i4* noalias align 512 "unpacked"="1.1" %src_V_keep_V, i4* noalias align 512 "unpacked"="1.2" %src_V_strb_V, i1* noalias align 512 "unpacked"="1.3" %src_V_last_V) unnamed_addr #7 {
entry:
  %0 = icmp eq %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* %dst, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call fastcc void @"streamcpy_hls.p0class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>.22"(%"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* nonnull %dst, i32* align 512 %src_V_data_V, i4* align 512 %src_V_keep_V, i4* align 512 %src_V_strb_V, i1* align 512 %src_V_last_V)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"streamcpy_hls.p0class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>.22"(%"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* noalias nocapture, i32* noalias nocapture align 512 "unpacked"="1.0" %_V_data_V, i4* noalias nocapture align 512 "unpacked"="1.1" %_V_keep_V, i4* noalias nocapture align 512 "unpacked"="1.2" %_V_strb_V, i1* noalias nocapture align 512 "unpacked"="1.3" %_V_last_V) unnamed_addr #8 {
entry:
  %1 = alloca i32
  %2 = alloca i4
  %3 = alloca i4
  %4 = alloca i1
  %5 = alloca %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"
  br label %empty

empty:                                            ; preds = %push, %entry
  %6 = bitcast i32* %_V_data_V to i8*
  %7 = call i1 @fpga_fifo_not_empty_4(i8* %6)
  br i1 %7, label %push, label %ret

push:                                             ; preds = %empty
  %8 = bitcast i32* %1 to i8*
  %9 = bitcast i32* %_V_data_V to i8*
  call void @fpga_fifo_pop_4(i8* %8, i8* %9)
  %10 = load volatile i32, i32* %1
  %11 = bitcast i4* %3 to i8*
  %12 = bitcast i4* %_V_keep_V to i8*
  call void @fpga_fifo_pop_1(i8* %11, i8* %12)
  %13 = bitcast i4* %3 to i8*
  %14 = load i8, i8* %13
  %15 = trunc i8 %14 to i4
  %16 = bitcast i4* %2 to i8*
  %17 = bitcast i4* %_V_strb_V to i8*
  call void @fpga_fifo_pop_1(i8* %16, i8* %17)
  %18 = bitcast i4* %2 to i8*
  %19 = load i8, i8* %18
  %20 = trunc i8 %19 to i4
  %21 = bitcast i1* %4 to i8*
  %22 = bitcast i1* %_V_last_V to i8*
  call void @fpga_fifo_pop_1(i8* %21, i8* %22)
  %23 = bitcast i1* %4 to i8*
  %24 = load i8, i8* %23
  %25 = trunc i8 %24 to i1
  %.fca.0.0.0.0.0.insert = insertvalue %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>" undef, i32 %10, 0, 0, 0, 0, 0
  %.fca.0.1.0.0.0.insert = insertvalue %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>" %.fca.0.0.0.0.0.insert, i4 %15, 0, 1, 0, 0, 0
  %.fca.0.2.0.0.0.insert = insertvalue %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>" %.fca.0.1.0.0.0.insert, i4 %20, 0, 2, 0, 0, 0
  %.fca.0.4.0.0.0.insert = insertvalue %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>" %.fca.0.2.0.0.0.insert, i1 %25, 0, 4, 0, 0, 0
  store %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>" %.fca.0.4.0.0.0.insert, %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* %5
  %26 = bitcast %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* %5 to i8*
  %27 = bitcast %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* %0 to i8*
  call void @fpga_fifo_push_12(i8* %26, i8* %27)
  br label %empty, !llvm.loop !545

ret:                                              ; preds = %empty
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"onebyonecpy_hls.p0class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>.27"(i32* noalias align 512 "unpacked"="0.0" %dst_V_data_V, i4* noalias align 512 "unpacked"="0.1" %dst_V_keep_V, i4* noalias align 512 "unpacked"="0.2" %dst_V_strb_V, i1* noalias align 512 "unpacked"="0.3" %dst_V_last_V, %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* noalias %src) unnamed_addr #7 {
entry:
  %0 = icmp eq %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* %src, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call fastcc void @"streamcpy_hls.p0class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>.30"(i32* align 512 %dst_V_data_V, i4* align 512 %dst_V_keep_V, i4* align 512 %dst_V_strb_V, i1* align 512 %dst_V_last_V, %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* nonnull %src)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"streamcpy_hls.p0class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>.30"(i32* noalias nocapture align 512 "unpacked"="0.0" %_V_data_V, i4* noalias nocapture align 512 "unpacked"="0.1" %_V_keep_V, i4* noalias nocapture align 512 "unpacked"="0.2" %_V_strb_V, i1* noalias nocapture align 512 "unpacked"="0.3" %_V_last_V, %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* noalias nocapture) unnamed_addr #8 {
entry:
  %1 = alloca %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"
  %2 = alloca i32
  %3 = alloca i4
  %4 = alloca i4
  %5 = alloca i1
  br label %empty

empty:                                            ; preds = %push, %entry
  %6 = bitcast %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* %0 to i8*
  %7 = call i1 @fpga_fifo_not_empty_12(i8* %6)
  br i1 %7, label %push, label %ret

push:                                             ; preds = %empty
  %8 = bitcast %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* %1 to i8*
  %9 = bitcast %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* %0 to i8*
  call void @fpga_fifo_pop_12(i8* %8, i8* %9)
  %10 = load volatile %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>", %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* %1
  %.fca.0.0.0.0.0.extract = extractvalue %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>" %10, 0, 0, 0, 0, 0
  %.fca.0.1.0.0.0.extract = extractvalue %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>" %10, 0, 1, 0, 0, 0
  %.fca.0.2.0.0.0.extract = extractvalue %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>" %10, 0, 2, 0, 0, 0
  %.fca.0.4.0.0.0.extract = extractvalue %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>" %10, 0, 4, 0, 0, 0
  store i32 %.fca.0.0.0.0.0.extract, i32* %2
  %11 = bitcast i32* %2 to i8*
  %12 = bitcast i32* %_V_data_V to i8*
  call void @fpga_fifo_push_4(i8* %11, i8* %12)
  store i4 %.fca.0.1.0.0.0.extract, i4* %4
  %13 = bitcast i4* %4 to i8*
  %14 = bitcast i4* %_V_keep_V to i8*
  call void @fpga_fifo_push_1(i8* %13, i8* %14)
  store i4 %.fca.0.2.0.0.0.extract, i4* %3
  %15 = bitcast i4* %3 to i8*
  %16 = bitcast i4* %_V_strb_V to i8*
  call void @fpga_fifo_push_1(i8* %15, i8* %16)
  store i1 %.fca.0.4.0.0.0.extract, i1* %5
  %17 = bitcast i1* %5 to i8*
  %18 = bitcast i1* %_V_last_V to i8*
  call void @fpga_fifo_push_1(i8* %17, i8* %18)
  br label %empty, !llvm.loop !545

ret:                                              ; preds = %empty
  ret void
}

declare i8* @malloc(i64)

declare void @free(i8*)

declare void @apatb_dotproduct_hw(i32*, i4*, i4*, i1*, i32*, i4*, i4*, i1*, [16 x float]*, [16 x float]*, [16 x float]*, [16 x float]*, i32)

; Function Attrs: argmemonly noinline willreturn
define internal void @copy_back(%"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* noalias "orig.arg.no"="0", i32* noalias align 512 "orig.arg.no"="1" "unpacked"="1.0" %_V_data_V, i4* noalias align 512 "orig.arg.no"="1" "unpacked"="1.1" %_V_keep_V, i4* noalias align 512 "orig.arg.no"="1" "unpacked"="1.2" %_V_strb_V, i1* noalias align 512 "orig.arg.no"="1" "unpacked"="1.3" %_V_last_V, %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* noalias "orig.arg.no"="2", i32* noalias align 512 "orig.arg.no"="3" "unpacked"="3.0" %_V_data_V1, i4* noalias align 512 "orig.arg.no"="3" "unpacked"="3.1" %_V_keep_V2, i4* noalias align 512 "orig.arg.no"="3" "unpacked"="3.2" %_V_strb_V3, i1* noalias align 512 "orig.arg.no"="3" "unpacked"="3.3" %_V_last_V4, [64 x float]* noalias "orig.arg.no"="4", [16 x float]* noalias readonly align 512 "orig.arg.no"="5" "unpacked"="5.0" %_0, [16 x float]* noalias readonly align 512 "orig.arg.no"="5" "unpacked"="5.1" %_1, [16 x float]* noalias readonly align 512 "orig.arg.no"="5" "unpacked"="5.2" %_2, [16 x float]* noalias readonly align 512 "orig.arg.no"="5" "unpacked"="5.3" %_3) #6 {
entry:
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"(%"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* %0, i32* align 512 %_V_data_V, i4* align 512 %_V_keep_V, i4* align 512 %_V_strb_V, i1* align 512 %_V_last_V)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"(%"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* %1, i32* align 512 %_V_data_V1, i4* align 512 %_V_keep_V2, i4* align 512 %_V_strb_V3, i1* align 512 %_V_last_V4)
  ret void
}

declare void @dotproduct_hw_stub(%"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* noalias nonnull, %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* noalias nonnull, float* noalias nocapture nonnull readonly, i32)

define void @dotproduct_hw_stub_wrapper(i32*, i4*, i4*, i1*, i32*, i4*, i4*, i1*, [16 x float]*, [16 x float]*, [16 x float]*, [16 x float]*, i32) #9 {
entry:
  %13 = call i8* @malloc(i64 12)
  %14 = bitcast i8* %13 to %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"*
  %15 = call i8* @malloc(i64 12)
  %16 = bitcast i8* %15 to %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"*
  %17 = call i8* @malloc(i64 256)
  %18 = bitcast i8* %17 to [64 x float]*
  call void @copy_out(%"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* %14, i32* %0, i4* %1, i4* %2, i1* %3, %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* %16, i32* %4, i4* %5, i4* %6, i1* %7, [64 x float]* %18, [16 x float]* %8, [16 x float]* %9, [16 x float]* %10, [16 x float]* %11)
  %19 = bitcast [64 x float]* %18 to float*
  call void @dotproduct_hw_stub(%"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* %14, %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* %16, float* %19, i32 %12)
  call void @copy_in(%"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* %14, i32* %0, i4* %1, i4* %2, i1* %3, %"class.hls::stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>"* %16, i32* %4, i4* %5, i4* %6, i1* %7, [64 x float]* %18, [16 x float]* %8, [16 x float]* %9, [16 x float]* %10, [16 x float]* %11)
  call void @free(i8* %13)
  call void @free(i8* %15)
  call void @free(i8* %17)
  ret void
}

declare i1 @fpga_fifo_not_empty_12(i8*)

declare i1 @fpga_fifo_not_empty_4(i8*)

declare void @fpga_fifo_pop_12(i8*, i8*)

declare void @fpga_fifo_pop_4(i8*, i8*)

declare void @fpga_fifo_pop_1(i8*, i8*)

declare void @fpga_fifo_push_12(i8*, i8*)

declare void @fpga_fifo_push_4(i8*, i8*)

declare void @fpga_fifo_push_1(i8*, i8*)

attributes #0 = { inaccessiblememonly nounwind willreturn }
attributes #1 = { noinline willreturn "fpga.wrapper.func"="wrapper" }
attributes #2 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="arraycpy_hls" }
attributes #3 = { nounwind willreturn }
attributes #4 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="onebyonecpy_hls" }
attributes #5 = { argmemonly noinline willreturn "fpga.wrapper.func"="copyin" }
attributes #6 = { argmemonly noinline willreturn "fpga.wrapper.func"="copyout" }
attributes #7 = { argmemonly noinline willreturn "fpga.wrapper.func"="onebyonecpy_hls" }
attributes #8 = { argmemonly noinline willreturn "fpga.wrapper.func"="streamcpy_hls" }
attributes #9 = { "fpga.wrapper.func"="stub" }
attributes #10 = { inaccessiblememonly nounwind willreturn "xlx.source"="infer-from-pragma" }

!llvm.dbg.cu = !{}
!llvm.ident = !{!0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0}
!llvm.module.flags = !{!1, !2, !3}
!blackbox_cfg = !{!4}
!datalayout.transforms.on.top = !{!5}

!0 = !{!"clang version 7.0.0 "}
!1 = !{i32 2, !"Dwarf Version", i32 4}
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{}
!5 = !{!6, !8, !10}
!6 = !{!7}
!7 = !{!"2", [64 x float]* null}
!8 = !{!9}
!9 = !{!"array_partition", !"type=Cyclic", !"dim=1", !"factor=4"}
!10 = !{!11, !12, !13, !14}
!11 = !{!"2.0", [16 x float]* null}
!12 = !{!"2.1", [16 x float]* null}
!13 = !{!"2.2", [16 x float]* null}
!14 = !{!"2.3", [16 x float]* null}
!15 = !DILocation(line: 13, column: 9, scope: !16)
!16 = distinct !DISubprogram(name: "dotproduct", linkageName: "_Z10dotproductRN3hls6streamINS_4axisI7ap_uintILi32EELm0ELm0ELm0ELh56ELb0EEELi0EEES6_Pfi", scope: !17, file: !17, line: 6, type: !18, isLocal: false, isDefinition: true, scopeLine: 7, flags: DIFlagPrototyped, isOptimized: false, unit: !247, variables: !4)
!17 = !DIFile(filename: "dotproduct.cpp", directory: "C:\5Cproject_test_vivado\5Chls_3_final\5CFeature_Extractor")
!18 = !DISubroutineType(types: !19)
!19 = !{null, !20, !20, !246, !80}
!20 = !DIDerivedType(tag: DW_TAG_reference_type, baseType: !21, size: 64)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "stream32", file: !17, line: 4, baseType: !22)
!22 = distinct !DICompositeType(tag: DW_TAG_class_type, name: "stream<hls::axis<ap_uint<32>, 0, 0, 0, '8', false>, 0>", scope: !24, file: !23, line: 308, size: 96, flags: DIFlagTypePassByReference, elements: !25, templateParams: !243, identifier: "_ZTSN3hls6streamINS_4axisI7ap_uintILi32EELm0ELm0ELm0ELh56ELb0EEELi0EEE")
!23 = !DIFile(filename: "C:/Users/fraj/Vitis/2024.2/common/technology/autopilot\5Cap_axi_sdata.h", directory: "C:\5Cproject_test_vivado\5Chls_3_final\5CFeature_Extractor")
!24 = !DINamespace(name: "hls", scope: null)
!25 = !{!26}
!26 = !DIDerivedType(tag: DW_TAG_member, name: "V", scope: !22, file: !23, line: 411, baseType: !27, size: 96)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "__STREAM_T__", scope: !22, file: !23, line: 311, baseType: !28)
!28 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "axis<ap_uint<32>, 0, 0, 0, '8', false>", scope: !24, file: !23, line: 99, size: 96, flags: DIFlagTypePassByValue, elements: !29, templateParams: !235, identifier: "_ZTSN3hls4axisI7ap_uintILi32EELm0ELm0ELm0ELh56ELb0EEE")
!29 = !{!30, !33, !34, !35, !36, !37, !38, !39, !45, !46, !47, !48, !49, !50, !117, !170, !172, !226, !231, !233}
!30 = !DIDerivedType(tag: DW_TAG_member, name: "has_data", scope: !28, file: !23, line: 106, baseType: !31, flags: DIFlagStaticMember, extraData: i1 true)
!31 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !32)
!32 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "has_user", scope: !28, file: !23, line: 107, baseType: !31, flags: DIFlagStaticMember, extraData: i1 false)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "has_id", scope: !28, file: !23, line: 108, baseType: !31, flags: DIFlagStaticMember, extraData: i1 false)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "has_dest", scope: !28, file: !23, line: 109, baseType: !31, flags: DIFlagStaticMember, extraData: i1 false)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "has_keep", scope: !28, file: !23, line: 110, baseType: !31, flags: DIFlagStaticMember, extraData: i1 true)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "has_strb", scope: !28, file: !23, line: 111, baseType: !31, flags: DIFlagStaticMember, extraData: i1 true)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "has_last", scope: !28, file: !23, line: 112, baseType: !31, flags: DIFlagStaticMember, extraData: i1 true)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "width_user", scope: !28, file: !23, line: 114, baseType: !40, flags: DIFlagStaticMember, extraData: i64 1)
!40 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !41)
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", scope: !43, file: !42, line: 238, baseType: !44)
!42 = !DIFile(filename: "C:/Users/fraj/Vitis/2024.2/tps/mingw/8.3.0/win64.o/nt\5Clib\5Cgcc\5Cx86_64-w64-mingw32\5C8.3.0\5Cinclude\5Cc++\5Cx86_64-w64-mingw32\5Cbits/c++config.h", directory: "C:\5Cproject_test_vivado\5Chls_3_final\5CFeature_Extractor")
!43 = !DINamespace(name: "std", scope: null)
!44 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "width_id", scope: !28, file: !23, line: 115, baseType: !40, flags: DIFlagStaticMember, extraData: i64 1)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "width_dest", scope: !28, file: !23, line: 116, baseType: !40, flags: DIFlagStaticMember, extraData: i64 1)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "width_keep", scope: !28, file: !23, line: 117, baseType: !40, flags: DIFlagStaticMember, extraData: i64 4)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "width_strb", scope: !28, file: !23, line: 118, baseType: !40, flags: DIFlagStaticMember, extraData: i64 4)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "width_last", scope: !28, file: !23, line: 119, baseType: !40, flags: DIFlagStaticMember, extraData: i64 1)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !28, file: !23, line: 144, baseType: !51, size: 32)
!51 = !DIDerivedType(tag: DW_TAG_typedef, name: "Type_data", scope: !28, file: !23, line: 143, baseType: !52)
!52 = !DIDerivedType(tag: DW_TAG_typedef, name: "type", scope: !54, file: !53, line: 1970, baseType: !58)
!53 = !DIFile(filename: "C:/Users/fraj/Vitis/2024.2/tps/mingw/8.3.0/win64.o/nt\5Clib\5Cgcc\5Cx86_64-w64-mingw32\5C8.3.0\5Cinclude\5Cc++\5Ctype_traits", directory: "C:\5Cproject_test_vivado\5Chls_3_final\5CFeature_Extractor")
!54 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "conditional<true, ap_uint<32>, hls::axis_disabled_signal>", scope: !43, file: !53, line: 1969, size: 8, flags: DIFlagTypePassByValue, elements: !4, templateParams: !55, identifier: "_ZTSSt11conditionalILb1E7ap_uintILi32EEN3hls20axis_disabled_signalEE")
!55 = !{!56, !57, !115}
!56 = !DITemplateValueParameter(name: "_Cond", type: !32, value: i8 1)
!57 = !DITemplateTypeParameter(name: "_Iftrue", type: !58)
!58 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ap_uint<32>", file: !59, line: 183, size: 32, flags: DIFlagTypePassByValue, elements: !60, templateParams: !114, identifier: "_ZTS7ap_uintILi32EE")
!59 = !DIFile(filename: "C:/Users/fraj/Vitis/2024.2/common/technology/autopilot/ap_int.h", directory: "C:\5Cproject_test_vivado\5Chls_3_final\5CFeature_Extractor")
!60 = !{!61, !94, !99, !103, !108}
!61 = !DIDerivedType(tag: DW_TAG_inheritance, scope: !58, baseType: !62)
!62 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ap_int_base<32, false>", file: !63, line: 124, size: 32, flags: DIFlagTypePassByValue, elements: !64, templateParams: !92, identifier: "_ZTS11ap_int_baseILi32ELb0EE")
!63 = !DIFile(filename: "C:/Users/fraj/Vitis/2024.2/common/technology/autopilot\5Cetc/ap_int_base.h", directory: "C:\5Cproject_test_vivado\5Chls_3_final\5CFeature_Extractor")
!64 = !{!65, !82, !84, !85}
!65 = !DIDerivedType(tag: DW_TAG_inheritance, scope: !62, baseType: !66)
!66 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ssdm_int<32, false>", file: !67, line: 519, size: 32, flags: DIFlagTypePassByValue, elements: !68, templateParams: !78, identifier: "_ZTS8ssdm_intILi32ELb0EE")
!67 = !DIFile(filename: "C:/Users/fraj/Vitis/2024.2/common/technology/autopilot\5Cetc/ap_common.h", directory: "C:\5Cproject_test_vivado\5Chls_3_final\5CFeature_Extractor")
!68 = !{!69, !71, !75}
!69 = !DIDerivedType(tag: DW_TAG_member, name: "V", scope: !66, file: !67, line: 521, baseType: !70, size: 32)
!70 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!71 = !DISubprogram(name: "ssdm_int", scope: !66, file: !67, line: 522, type: !72, isLocal: false, isDefinition: false, scopeLine: 522, flags: DIFlagPrototyped, isOptimized: false)
!72 = !DISubroutineType(types: !73)
!73 = !{null, !74}
!74 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !66, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!75 = !DISubprogram(name: "ssdm_int", scope: !66, file: !67, line: 523, type: !76, isLocal: false, isDefinition: false, scopeLine: 523, flags: DIFlagPrototyped, isOptimized: false)
!76 = !DISubroutineType(types: !77)
!77 = !{null, !74, !70}
!78 = !{!79, !81}
!79 = !DITemplateValueParameter(name: "_AP_N", type: !80, value: i32 32)
!80 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!81 = !DITemplateValueParameter(name: "_AP_S", type: !32, value: i8 0)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !62, file: !63, line: 148, baseType: !83, flags: DIFlagStaticMember, extraData: i32 32)
!83 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !80)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "sign_flag", scope: !62, file: !63, line: 149, baseType: !31, flags: DIFlagStaticMember, extraData: i1 false)
!85 = !DISubprogram(name: "operator=", linkageName: "_ZN11ap_int_baseILi32ELb0EEaSERKS0_", scope: !62, file: !63, line: 479, type: !86, isLocal: false, isDefinition: false, scopeLine: 479, flags: DIFlagPrototyped, isOptimized: false)
!86 = !DISubroutineType(types: !87)
!87 = !{!88, !89, !90}
!88 = !DIDerivedType(tag: DW_TAG_reference_type, baseType: !62, size: 64)
!89 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!90 = !DIDerivedType(tag: DW_TAG_reference_type, baseType: !91, size: 64)
!91 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !62)
!92 = !{!93, !81}
!93 = !DITemplateValueParameter(name: "_AP_W", type: !80, value: i32 32)
!94 = !DISubprogram(name: "ap_uint", scope: !58, file: !59, line: 298, type: !95, isLocal: false, isDefinition: false, scopeLine: 298, flags: DIFlagPrototyped, isOptimized: false)
!95 = !DISubroutineType(types: !96)
!96 = !{null, !97, !98}
!97 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!98 = !DIBasicType(name: "double", size: 64, encoding: DW_ATE_float)
!99 = !DISubprogram(name: "ap_uint", scope: !58, file: !59, line: 299, type: !100, isLocal: false, isDefinition: false, scopeLine: 299, flags: DIFlagPrototyped, isOptimized: false)
!100 = !DISubroutineType(types: !101)
!101 = !{null, !97, !102}
!102 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!103 = !DISubprogram(name: "ap_uint", scope: !58, file: !59, line: 300, type: !104, isLocal: false, isDefinition: false, scopeLine: 300, flags: DIFlagPrototyped, isOptimized: false)
!104 = !DISubroutineType(types: !105)
!105 = !{null, !97, !106}
!106 = !DIDerivedType(tag: DW_TAG_typedef, name: "half", file: !67, line: 613, baseType: !107)
!107 = !DIBasicType(name: "__fp16", size: 16, encoding: DW_ATE_float)
!108 = !DISubprogram(name: "operator=", linkageName: "_ZN7ap_uintILi32EEaSERKS0_", scope: !58, file: !59, line: 311, type: !109, isLocal: false, isDefinition: false, scopeLine: 311, flags: DIFlagPrototyped, isOptimized: false)
!109 = !DISubroutineType(types: !110)
!110 = !{!111, !97, !112}
!111 = !DIDerivedType(tag: DW_TAG_reference_type, baseType: !58, size: 64)
!112 = !DIDerivedType(tag: DW_TAG_reference_type, baseType: !113, size: 64)
!113 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !58)
!114 = !{!93}
!115 = !DITemplateTypeParameter(name: "_Iffalse", type: !116)
!116 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "axis_disabled_signal", scope: !24, file: !23, line: 59, size: 8, flags: DIFlagTypePassByValue, elements: !4, identifier: "_ZTSN3hls20axis_disabled_signalE")
!117 = !DIDerivedType(tag: DW_TAG_member, name: "keep", scope: !28, file: !23, line: 206, baseType: !118, size: 8, offset: 32)
!118 = !DIDerivedType(tag: DW_TAG_typedef, name: "Type_keep", scope: !28, file: !23, line: 206, baseType: !119)
!119 = !DIDerivedType(tag: DW_TAG_typedef, name: "type", scope: !120, file: !53, line: 1970, baseType: !123)
!120 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "conditional<true, ap_uint<4>, hls::axis_disabled_signal>", scope: !43, file: !53, line: 1969, size: 8, flags: DIFlagTypePassByValue, elements: !4, templateParams: !121, identifier: "_ZTSSt11conditionalILb1E7ap_uintILi4EEN3hls20axis_disabled_signalEE")
!121 = !{!56, !122, !115}
!122 = !DITemplateTypeParameter(name: "_Iftrue", type: !123)
!123 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ap_uint<4>", file: !59, line: 183, size: 8, flags: DIFlagTypePassByValue, elements: !124, templateParams: !169, identifier: "_ZTS7ap_uintILi4EE")
!124 = !{!125, !153, !157, !160, !163}
!125 = !DIDerivedType(tag: DW_TAG_inheritance, scope: !123, baseType: !126)
!126 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ap_int_base<4, false>", file: !63, line: 124, size: 8, flags: DIFlagTypePassByValue, elements: !127, templateParams: !151, identifier: "_ZTS11ap_int_baseILi4ELb0EE")
!127 = !{!128, !142, !143, !144}
!128 = !DIDerivedType(tag: DW_TAG_inheritance, scope: !126, baseType: !129)
!129 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ssdm_int<4, false>", file: !67, line: 519, size: 8, flags: DIFlagTypePassByValue, elements: !130, templateParams: !140, identifier: "_ZTS8ssdm_intILi4ELb0EE")
!130 = !{!131, !133, !137}
!131 = !DIDerivedType(tag: DW_TAG_member, name: "V", scope: !129, file: !67, line: 521, baseType: !132, size: 4, align: 8)
!132 = !DIBasicType(name: "uint4", size: 4, encoding: DW_ATE_unsigned)
!133 = !DISubprogram(name: "ssdm_int", scope: !129, file: !67, line: 522, type: !134, isLocal: false, isDefinition: false, scopeLine: 522, flags: DIFlagPrototyped, isOptimized: false)
!134 = !DISubroutineType(types: !135)
!135 = !{null, !136}
!136 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !129, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!137 = !DISubprogram(name: "ssdm_int", scope: !129, file: !67, line: 523, type: !138, isLocal: false, isDefinition: false, scopeLine: 523, flags: DIFlagPrototyped, isOptimized: false)
!138 = !DISubroutineType(types: !139)
!139 = !{null, !136, !132}
!140 = !{!141, !81}
!141 = !DITemplateValueParameter(name: "_AP_N", type: !80, value: i32 4)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !126, file: !63, line: 148, baseType: !83, flags: DIFlagStaticMember, extraData: i32 4)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "sign_flag", scope: !126, file: !63, line: 149, baseType: !31, flags: DIFlagStaticMember, extraData: i1 false)
!144 = !DISubprogram(name: "operator=", linkageName: "_ZN11ap_int_baseILi4ELb0EEaSERKS0_", scope: !126, file: !63, line: 479, type: !145, isLocal: false, isDefinition: false, scopeLine: 479, flags: DIFlagPrototyped, isOptimized: false)
!145 = !DISubroutineType(types: !146)
!146 = !{!147, !148, !149}
!147 = !DIDerivedType(tag: DW_TAG_reference_type, baseType: !126, size: 64)
!148 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !126, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!149 = !DIDerivedType(tag: DW_TAG_reference_type, baseType: !150, size: 64)
!150 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !126)
!151 = !{!152, !81}
!152 = !DITemplateValueParameter(name: "_AP_W", type: !80, value: i32 4)
!153 = !DISubprogram(name: "ap_uint", scope: !123, file: !59, line: 298, type: !154, isLocal: false, isDefinition: false, scopeLine: 298, flags: DIFlagPrototyped, isOptimized: false)
!154 = !DISubroutineType(types: !155)
!155 = !{null, !156, !98}
!156 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !123, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!157 = !DISubprogram(name: "ap_uint", scope: !123, file: !59, line: 299, type: !158, isLocal: false, isDefinition: false, scopeLine: 299, flags: DIFlagPrototyped, isOptimized: false)
!158 = !DISubroutineType(types: !159)
!159 = !{null, !156, !102}
!160 = !DISubprogram(name: "ap_uint", scope: !123, file: !59, line: 300, type: !161, isLocal: false, isDefinition: false, scopeLine: 300, flags: DIFlagPrototyped, isOptimized: false)
!161 = !DISubroutineType(types: !162)
!162 = !{null, !156, !106}
!163 = !DISubprogram(name: "operator=", linkageName: "_ZN7ap_uintILi4EEaSERKS0_", scope: !123, file: !59, line: 311, type: !164, isLocal: false, isDefinition: false, scopeLine: 311, flags: DIFlagPrototyped, isOptimized: false)
!164 = !DISubroutineType(types: !165)
!165 = !{!166, !156, !167}
!166 = !DIDerivedType(tag: DW_TAG_reference_type, baseType: !123, size: 64)
!167 = !DIDerivedType(tag: DW_TAG_reference_type, baseType: !168, size: 64)
!168 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !123)
!169 = !{!152}
!170 = !DIDerivedType(tag: DW_TAG_member, name: "strb", scope: !28, file: !23, line: 207, baseType: !171, size: 8, offset: 40)
!171 = !DIDerivedType(tag: DW_TAG_typedef, name: "Type_strb", scope: !28, file: !23, line: 207, baseType: !119)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "user", scope: !28, file: !23, line: 208, baseType: !173, size: 8, offset: 48)
!173 = !DIDerivedType(tag: DW_TAG_typedef, name: "Type_user", scope: !28, file: !23, line: 208, baseType: !174)
!174 = !DIDerivedType(tag: DW_TAG_typedef, name: "type", scope: !175, file: !53, line: 1975, baseType: !116)
!175 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "conditional<false, ap_uint<1>, hls::axis_disabled_signal>", scope: !43, file: !53, line: 1974, size: 8, flags: DIFlagTypePassByValue, elements: !4, templateParams: !176, identifier: "_ZTSSt11conditionalILb0E7ap_uintILi1EEN3hls20axis_disabled_signalEE")
!176 = !{!177, !178, !115}
!177 = !DITemplateValueParameter(name: "_Cond", type: !32, value: i8 0)
!178 = !DITemplateTypeParameter(name: "_Iftrue", type: !179)
!179 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ap_uint<1>", file: !59, line: 183, size: 8, flags: DIFlagTypePassByValue, elements: !180, templateParams: !225, identifier: "_ZTS7ap_uintILi1EE")
!180 = !{!181, !209, !213, !216, !219}
!181 = !DIDerivedType(tag: DW_TAG_inheritance, scope: !179, baseType: !182)
!182 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ap_int_base<1, false>", file: !63, line: 124, size: 8, flags: DIFlagTypePassByValue, elements: !183, templateParams: !207, identifier: "_ZTS11ap_int_baseILi1ELb0EE")
!183 = !{!184, !198, !199, !200}
!184 = !DIDerivedType(tag: DW_TAG_inheritance, scope: !182, baseType: !185)
!185 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ssdm_int<1, false>", file: !67, line: 519, size: 8, flags: DIFlagTypePassByValue, elements: !186, templateParams: !196, identifier: "_ZTS8ssdm_intILi1ELb0EE")
!186 = !{!187, !189, !193}
!187 = !DIDerivedType(tag: DW_TAG_member, name: "V", scope: !185, file: !67, line: 521, baseType: !188, size: 1, align: 8)
!188 = !DIBasicType(name: "uint1", size: 1, encoding: DW_ATE_unsigned)
!189 = !DISubprogram(name: "ssdm_int", scope: !185, file: !67, line: 522, type: !190, isLocal: false, isDefinition: false, scopeLine: 522, flags: DIFlagPrototyped, isOptimized: false)
!190 = !DISubroutineType(types: !191)
!191 = !{null, !192}
!192 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !185, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!193 = !DISubprogram(name: "ssdm_int", scope: !185, file: !67, line: 523, type: !194, isLocal: false, isDefinition: false, scopeLine: 523, flags: DIFlagPrototyped, isOptimized: false)
!194 = !DISubroutineType(types: !195)
!195 = !{null, !192, !188}
!196 = !{!197, !81}
!197 = !DITemplateValueParameter(name: "_AP_N", type: !80, value: i32 1)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !182, file: !63, line: 148, baseType: !83, flags: DIFlagStaticMember, extraData: i32 1)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "sign_flag", scope: !182, file: !63, line: 149, baseType: !31, flags: DIFlagStaticMember, extraData: i1 false)
!200 = !DISubprogram(name: "operator=", linkageName: "_ZN11ap_int_baseILi1ELb0EEaSERKS0_", scope: !182, file: !63, line: 479, type: !201, isLocal: false, isDefinition: false, scopeLine: 479, flags: DIFlagPrototyped, isOptimized: false)
!201 = !DISubroutineType(types: !202)
!202 = !{!203, !204, !205}
!203 = !DIDerivedType(tag: DW_TAG_reference_type, baseType: !182, size: 64)
!204 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !182, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!205 = !DIDerivedType(tag: DW_TAG_reference_type, baseType: !206, size: 64)
!206 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !182)
!207 = !{!208, !81}
!208 = !DITemplateValueParameter(name: "_AP_W", type: !80, value: i32 1)
!209 = !DISubprogram(name: "ap_uint", scope: !179, file: !59, line: 298, type: !210, isLocal: false, isDefinition: false, scopeLine: 298, flags: DIFlagPrototyped, isOptimized: false)
!210 = !DISubroutineType(types: !211)
!211 = !{null, !212, !98}
!212 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !179, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!213 = !DISubprogram(name: "ap_uint", scope: !179, file: !59, line: 299, type: !214, isLocal: false, isDefinition: false, scopeLine: 299, flags: DIFlagPrototyped, isOptimized: false)
!214 = !DISubroutineType(types: !215)
!215 = !{null, !212, !102}
!216 = !DISubprogram(name: "ap_uint", scope: !179, file: !59, line: 300, type: !217, isLocal: false, isDefinition: false, scopeLine: 300, flags: DIFlagPrototyped, isOptimized: false)
!217 = !DISubroutineType(types: !218)
!218 = !{null, !212, !106}
!219 = !DISubprogram(name: "operator=", linkageName: "_ZN7ap_uintILi1EEaSERKS0_", scope: !179, file: !59, line: 311, type: !220, isLocal: false, isDefinition: false, scopeLine: 311, flags: DIFlagPrototyped, isOptimized: false)
!220 = !DISubroutineType(types: !221)
!221 = !{!222, !212, !223}
!222 = !DIDerivedType(tag: DW_TAG_reference_type, baseType: !179, size: 64)
!223 = !DIDerivedType(tag: DW_TAG_reference_type, baseType: !224, size: 64)
!224 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !179)
!225 = !{!208}
!226 = !DIDerivedType(tag: DW_TAG_member, name: "last", scope: !28, file: !23, line: 209, baseType: !227, size: 8, offset: 56)
!227 = !DIDerivedType(tag: DW_TAG_typedef, name: "Type_last", scope: !28, file: !23, line: 209, baseType: !228)
!228 = !DIDerivedType(tag: DW_TAG_typedef, name: "type", scope: !229, file: !53, line: 1970, baseType: !179)
!229 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "conditional<true, ap_uint<1>, hls::axis_disabled_signal>", scope: !43, file: !53, line: 1969, size: 8, flags: DIFlagTypePassByValue, elements: !4, templateParams: !230, identifier: "_ZTSSt11conditionalILb1E7ap_uintILi1EEN3hls20axis_disabled_signalEE")
!230 = !{!56, !178, !115}
!231 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !28, file: !23, line: 210, baseType: !232, size: 8, offset: 64)
!232 = !DIDerivedType(tag: DW_TAG_typedef, name: "Type_id", scope: !28, file: !23, line: 210, baseType: !174)
!233 = !DIDerivedType(tag: DW_TAG_member, name: "dest", scope: !28, file: !23, line: 211, baseType: !234, size: 8, offset: 72)
!234 = !DIDerivedType(tag: DW_TAG_typedef, name: "Type_dest", scope: !28, file: !23, line: 211, baseType: !174)
!235 = !{!236, !237, !238, !239, !240, !242}
!236 = !DITemplateTypeParameter(name: "T", type: !58)
!237 = !DITemplateValueParameter(name: "WUser", type: !44, value: i64 0)
!238 = !DITemplateValueParameter(name: "WId", type: !44, value: i64 0)
!239 = !DITemplateValueParameter(name: "WDest", type: !44, value: i64 0)
!240 = !DITemplateValueParameter(name: "EnableSignals", type: !241, value: i8 56)
!241 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!242 = !DITemplateValueParameter(name: "StrictEnablement", type: !32, value: i8 0)
!243 = !{!244, !245}
!244 = !DITemplateTypeParameter(name: "__STREAM_T__", type: !28)
!245 = !DITemplateValueParameter(name: "DEPTH", type: !80, value: i32 0)
!246 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !102, size: 64)
!247 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus, file: !248, producer: "clang version 7.0.0 ", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !249, imports: !251)
!248 = !DIFile(filename: "C:/project_test_vivado/hls_3_final/Feature_Extractor/Feature_Extractor/hls/.autopilot/db\5Cdotproduct.pp.0.cpp", directory: "C:\5Cproject_test_vivado\5Chls_3_final\5CFeature_Extractor")
!249 = !{!246, !250}
!250 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !80, size: 64)
!251 = !{!252, !258, !262, !269, !273, !278, !285, !289, !293, !305, !309, !313, !317, !321, !326, !330, !334, !338, !342, !350, !354, !358, !362, !366, !370, !376, !380, !384, !386, !394, !398, !406, !408, !412, !416, !420, !424, !429, !433, !438, !439, !440, !441, !443, !444, !445, !446, !447, !448, !449, !451, !452, !453, !454, !455, !460, !461, !462, !463, !464, !465, !466, !467, !468, !469, !470, !471, !472, !473, !474, !475, !476, !477, !478, !479, !480, !481, !482, !483, !484, !489, !492, !494, !496, !498, !500, !502, !504, !506, !508, !510, !512, !514, !516, !518, !521, !523, !525, !527, !529, !531, !533, !535, !537, !539, !541, !543}
!252 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !253, file: !257, line: 52)
!253 = !DISubprogram(name: "abs", scope: !254, file: !254, line: 383, type: !255, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!254 = !DIFile(filename: "C:/Users/fraj/Vitis/2024.2/tps/mingw/8.3.0/win64.o/nt\5Cx86_64-w64-mingw32\5Cinclude\5Cstdlib.h", directory: "C:\5Cproject_test_vivado\5Chls_3_final\5CFeature_Extractor")
!255 = !DISubroutineType(types: !256)
!256 = !{!80, !80}
!257 = !DIFile(filename: "C:/Users/fraj/Vitis/2024.2/tps/mingw/8.3.0/win64.o/nt\5Clib\5Cgcc\5Cx86_64-w64-mingw32\5C8.3.0\5Cinclude\5Cc++\5Cbits/std_abs.h", directory: "C:\5Cproject_test_vivado\5Chls_3_final\5CFeature_Extractor")
!258 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !259, file: !261, line: 127)
!259 = !DIDerivedType(tag: DW_TAG_typedef, name: "div_t", file: !254, line: 62, baseType: !260)
!260 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_div_t", file: !254, line: 59, size: 64, align: 32, flags: DIFlagFwdDecl, identifier: "_ZTS6_div_t")
!261 = !DIFile(filename: "C:/Users/fraj/Vitis/2024.2/tps/mingw/8.3.0/win64.o/nt\5Clib\5Cgcc\5Cx86_64-w64-mingw32\5C8.3.0\5Cinclude\5Cc++\5Ccstdlib", directory: "C:\5Cproject_test_vivado\5Chls_3_final\5CFeature_Extractor")
!262 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !263, file: !261, line: 128)
!263 = !DIDerivedType(tag: DW_TAG_typedef, name: "ldiv_t", file: !254, line: 67, baseType: !264)
!264 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_ldiv_t", file: !254, line: 64, size: 128, flags: DIFlagTypePassByValue, elements: !265, identifier: "_ZTS7_ldiv_t")
!265 = !{!266, !268}
!266 = !DIDerivedType(tag: DW_TAG_member, name: "quot", scope: !264, file: !254, line: 65, baseType: !267, size: 64)
!267 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "rem", scope: !264, file: !254, line: 66, baseType: !267, size: 64, offset: 64)
!269 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !270, file: !261, line: 130)
!270 = !DISubprogram(name: "abort", scope: !254, file: !254, line: 374, type: !271, isLocal: false, isDefinition: false, flags: DIFlagPrototyped | DIFlagNoReturn, isOptimized: false)
!271 = !DISubroutineType(types: !272)
!272 = !{null}
!273 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !274, file: !261, line: 134)
!274 = !DISubprogram(name: "atexit", scope: !254, file: !254, line: 394, type: !275, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!275 = !DISubroutineType(types: !276)
!276 = !{!80, !277}
!277 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !271, size: 64)
!278 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !279, file: !261, line: 140)
!279 = !DISubprogram(name: "atof", scope: !254, file: !254, line: 397, type: !280, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!280 = !DISubroutineType(types: !281)
!281 = !{!98, !282}
!282 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !283, size: 64)
!283 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !284)
!284 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!285 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !286, file: !261, line: 141)
!286 = !DISubprogram(name: "atoi", scope: !254, file: !254, line: 400, type: !287, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!287 = !DISubroutineType(types: !288)
!288 = !{!80, !282}
!289 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !290, file: !261, line: 142)
!290 = !DISubprogram(name: "atol", scope: !254, file: !254, line: 402, type: !291, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!291 = !DISubroutineType(types: !292)
!292 = !{!267, !282}
!293 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !294, file: !261, line: 143)
!294 = !DISubprogram(name: "bsearch", scope: !254, file: !254, line: 406, type: !295, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!295 = !DISubroutineType(types: !296)
!296 = !{!297, !298, !298, !300, !300, !302}
!297 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!298 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !299, size: 64)
!299 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!300 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !301, line: 35, baseType: !44)
!301 = !DIFile(filename: "C:/Users/fraj/Vitis/2024.2/tps/mingw/8.3.0/win64.o/nt\5Cx86_64-w64-mingw32\5Cinclude\5Ccrtdefs.h", directory: "C:\5Cproject_test_vivado\5Chls_3_final\5CFeature_Extractor")
!302 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !303, size: 64)
!303 = !DISubroutineType(types: !304)
!304 = !{!80, !298, !298}
!305 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !306, file: !261, line: 144)
!306 = !DISubprogram(name: "calloc", scope: !254, file: !254, line: 501, type: !307, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!307 = !DISubroutineType(types: !308)
!308 = !{!297, !300, !300}
!309 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !310, file: !261, line: 145)
!310 = !DISubprogram(name: "div", scope: !254, file: !254, line: 412, type: !311, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!311 = !DISubroutineType(types: !312)
!312 = !{!259, !80, !80}
!313 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !314, file: !261, line: 146)
!314 = !DISubprogram(name: "exit", scope: !254, file: !254, line: 360, type: !315, isLocal: false, isDefinition: false, flags: DIFlagPrototyped | DIFlagNoReturn, isOptimized: false)
!315 = !DISubroutineType(types: !316)
!316 = !{null, !80}
!317 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !318, file: !261, line: 147)
!318 = !DISubprogram(name: "free", scope: !254, file: !254, line: 502, type: !319, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!319 = !DISubroutineType(types: !320)
!320 = !{null, !297}
!321 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !322, file: !261, line: 148)
!322 = !DISubprogram(name: "getenv", scope: !254, file: !254, line: 413, type: !323, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!323 = !DISubroutineType(types: !324)
!324 = !{!325, !282}
!325 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !284, size: 64)
!326 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !327, file: !261, line: 149)
!327 = !DISubprogram(name: "labs", scope: !254, file: !254, line: 384, type: !328, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!328 = !DISubroutineType(types: !329)
!329 = !{!267, !267}
!330 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !331, file: !261, line: 150)
!331 = !DISubprogram(name: "ldiv", scope: !254, file: !254, line: 423, type: !332, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!332 = !DISubroutineType(types: !333)
!333 = !{!263, !267, !267}
!334 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !335, file: !261, line: 151)
!335 = !DISubprogram(name: "malloc", scope: !254, file: !254, line: 503, type: !336, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!336 = !DISubroutineType(types: !337)
!337 = !{!297, !300}
!338 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !339, file: !261, line: 153)
!339 = !DISubprogram(name: "mblen", scope: !254, file: !254, line: 425, type: !340, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!340 = !DISubroutineType(types: !341)
!341 = !{!80, !282, !300}
!342 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !343, file: !261, line: 154)
!343 = !DISubprogram(name: "mbstowcs", scope: !254, file: !254, line: 433, type: !344, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!344 = !DISubroutineType(types: !345)
!345 = !{!300, !346, !349, !300}
!346 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !347)
!347 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !348, size: 64)
!348 = !DIBasicType(name: "wchar_t", size: 32, encoding: DW_ATE_signed)
!349 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !282)
!350 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !351, file: !261, line: 155)
!351 = !DISubprogram(name: "mbtowc", scope: !254, file: !254, line: 431, type: !352, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!352 = !DISubroutineType(types: !353)
!353 = !{!80, !346, !349, !300}
!354 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !355, file: !261, line: 157)
!355 = !DISubprogram(name: "qsort", scope: !254, file: !254, line: 407, type: !356, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!356 = !DISubroutineType(types: !357)
!357 = !{null, !297, !300, !300, !302}
!358 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !359, file: !261, line: 163)
!359 = !DISubprogram(name: "rand", scope: !254, file: !254, line: 436, type: !360, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!360 = !DISubroutineType(types: !361)
!361 = !{!80}
!362 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !363, file: !261, line: 164)
!363 = !DISubprogram(name: "realloc", scope: !254, file: !254, line: 504, type: !364, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!364 = !DISubroutineType(types: !365)
!365 = !{!297, !297, !300}
!366 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !367, file: !261, line: 165)
!367 = !DISubprogram(name: "srand", scope: !254, file: !254, line: 438, type: !368, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!368 = !DISubroutineType(types: !369)
!369 = !{null, !70}
!370 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !371, file: !261, line: 166)
!371 = !DISubprogram(name: "strtod", scope: !254, file: !254, line: 450, type: !372, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!372 = !DISubroutineType(types: !373)
!373 = !{!98, !349, !374}
!374 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !375)
!375 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !325, size: 64)
!376 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !377, file: !261, line: 167)
!377 = !DISubprogram(name: "strtol", scope: !254, file: !254, line: 485, type: !378, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!378 = !DISubroutineType(types: !379)
!379 = !{!267, !349, !374, !80}
!380 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !381, file: !261, line: 168)
!381 = !DISubprogram(name: "strtoul", scope: !254, file: !254, line: 487, type: !382, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!382 = !DISubroutineType(types: !383)
!383 = !{!44, !349, !374, !80}
!384 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !385, file: !261, line: 169)
!385 = !DISubprogram(name: "system", scope: !254, file: !254, line: 491, type: !287, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!386 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !387, file: !261, line: 171)
!387 = !DISubprogram(name: "wcstombs", scope: !254, file: !254, line: 496, type: !388, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!388 = !DISubroutineType(types: !389)
!389 = !{!300, !390, !391, !300}
!390 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !325)
!391 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !392)
!392 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !393, size: 64)
!393 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !348)
!394 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !395, file: !261, line: 172)
!395 = !DISubprogram(name: "wctomb", scope: !254, file: !254, line: 494, type: !396, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!396 = !DISubroutineType(types: !397)
!397 = !{!80, !325, !348}
!398 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !399, entity: !400, file: !261, line: 200)
!399 = !DINamespace(name: "__gnu_cxx", scope: null)
!400 = !DIDerivedType(tag: DW_TAG_typedef, name: "lldiv_t", file: !254, line: 699, baseType: !401)
!401 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !254, line: 699, size: 128, flags: DIFlagTypePassByValue, elements: !402, identifier: "_ZTS7lldiv_t")
!402 = !{!403, !405}
!403 = !DIDerivedType(tag: DW_TAG_member, name: "quot", scope: !401, file: !254, line: 699, baseType: !404, size: 64)
!404 = !DIBasicType(name: "long long int", size: 64, encoding: DW_ATE_signed)
!405 = !DIDerivedType(tag: DW_TAG_member, name: "rem", scope: !401, file: !254, line: 699, baseType: !404, size: 64, offset: 64)
!406 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !399, entity: !407, file: !261, line: 206)
!407 = !DISubprogram(name: "_Exit", scope: !254, file: !254, line: 365, type: !315, isLocal: false, isDefinition: false, flags: DIFlagPrototyped | DIFlagNoReturn, isOptimized: false)
!408 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !399, entity: !409, file: !261, line: 210)
!409 = !DISubprogram(name: "llabs", scope: !254, file: !254, line: 703, type: !410, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!410 = !DISubroutineType(types: !411)
!411 = !{!404, !404}
!412 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !399, entity: !413, file: !261, line: 216)
!413 = !DISubprogram(name: "lldiv", scope: !254, file: !254, line: 701, type: !414, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!414 = !DISubroutineType(types: !415)
!415 = !{!400, !404, !404}
!416 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !399, entity: !417, file: !261, line: 227)
!417 = !DISubprogram(name: "atoll", scope: !254, file: !254, line: 712, type: !418, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!418 = !DISubroutineType(types: !419)
!419 = !{!404, !282}
!420 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !399, entity: !421, file: !261, line: 228)
!421 = !DISubprogram(name: "strtoll", scope: !254, file: !254, line: 708, type: !422, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!422 = !DISubroutineType(types: !423)
!423 = !{!404, !349, !374, !80}
!424 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !399, entity: !425, file: !261, line: 229)
!425 = !DISubprogram(name: "strtoull", scope: !254, file: !254, line: 709, type: !426, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!426 = !DISubroutineType(types: !427)
!427 = !{!428, !349, !374, !80}
!428 = !DIBasicType(name: "long long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!429 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !399, entity: !430, file: !261, line: 231)
!430 = !DISubprogram(name: "strtof", scope: !254, file: !254, line: 457, type: !431, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!431 = !DISubroutineType(types: !432)
!432 = !{!102, !349, !374}
!433 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !399, entity: !434, file: !261, line: 232)
!434 = !DISubprogram(name: "strtold", scope: !254, file: !254, line: 468, type: !435, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!435 = !DISubroutineType(types: !436)
!436 = !{!437, !349, !374}
!437 = !DIBasicType(name: "long double", size: 64, encoding: DW_ATE_float)
!438 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !400, file: !261, line: 240)
!439 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !407, file: !261, line: 242)
!440 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !409, file: !261, line: 244)
!441 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !442, file: !261, line: 245)
!442 = !DISubprogram(name: "div", linkageName: "_ZN9__gnu_cxx3divExx", scope: !399, file: !261, line: 213, type: !414, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!443 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !413, file: !261, line: 246)
!444 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !417, file: !261, line: 248)
!445 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !430, file: !261, line: 249)
!446 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !421, file: !261, line: 250)
!447 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !425, file: !261, line: 251)
!448 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !434, file: !261, line: 252)
!449 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !270, file: !450, line: 38)
!450 = !DIFile(filename: "C:/Users/fraj/Vitis/2024.2/tps/mingw/8.3.0/win64.o/nt\5Clib\5Cgcc\5Cx86_64-w64-mingw32\5C8.3.0\5Cinclude\5Cc++\5Cstdlib.h", directory: "C:\5Cproject_test_vivado\5Chls_3_final\5CFeature_Extractor")
!451 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !274, file: !450, line: 39)
!452 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !314, file: !450, line: 40)
!453 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !259, file: !450, line: 51)
!454 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !263, file: !450, line: 52)
!455 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !456, file: !450, line: 54)
!456 = !DISubprogram(name: "abs", linkageName: "_ZSt3absn", scope: !43, file: !257, line: 84, type: !457, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!457 = !DISubroutineType(types: !458)
!458 = !{!459, !459}
!459 = !DIBasicType(name: "__int128", size: 128, encoding: DW_ATE_signed)
!460 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !279, file: !450, line: 55)
!461 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !286, file: !450, line: 56)
!462 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !290, file: !450, line: 57)
!463 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !294, file: !450, line: 58)
!464 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !306, file: !450, line: 59)
!465 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !442, file: !450, line: 60)
!466 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !318, file: !450, line: 61)
!467 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !322, file: !450, line: 62)
!468 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !327, file: !450, line: 63)
!469 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !331, file: !450, line: 64)
!470 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !335, file: !450, line: 65)
!471 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !339, file: !450, line: 67)
!472 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !343, file: !450, line: 68)
!473 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !351, file: !450, line: 69)
!474 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !355, file: !450, line: 71)
!475 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !359, file: !450, line: 72)
!476 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !363, file: !450, line: 73)
!477 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !367, file: !450, line: 74)
!478 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !371, file: !450, line: 75)
!479 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !377, file: !450, line: 76)
!480 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !381, file: !450, line: 77)
!481 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !385, file: !450, line: 78)
!482 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !387, file: !450, line: 80)
!483 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !247, entity: !395, file: !450, line: 81)
!484 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !485, file: !488, line: 48)
!485 = !DIDerivedType(tag: DW_TAG_typedef, name: "int8_t", file: !486, line: 35, baseType: !487)
!486 = !DIFile(filename: "C:/Users/fraj/Vitis/2024.2/tps/mingw/8.3.0/win64.o/nt\5Cx86_64-w64-mingw32\5Cinclude\5Cstdint.h", directory: "C:\5Cproject_test_vivado\5Chls_3_final\5CFeature_Extractor")
!487 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!488 = !DIFile(filename: "C:/Users/fraj/Vitis/2024.2/tps/mingw/8.3.0/win64.o/nt\5Clib\5Cgcc\5Cx86_64-w64-mingw32\5C8.3.0\5Cinclude\5Cc++\5Ccstdint", directory: "C:\5Cproject_test_vivado\5Chls_3_final\5CFeature_Extractor")
!489 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !490, file: !488, line: 49)
!490 = !DIDerivedType(tag: DW_TAG_typedef, name: "int16_t", file: !486, line: 37, baseType: !491)
!491 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!492 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !493, file: !488, line: 50)
!493 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !486, line: 39, baseType: !80)
!494 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !495, file: !488, line: 51)
!495 = !DIDerivedType(tag: DW_TAG_typedef, name: "int64_t", file: !486, line: 41, baseType: !404)
!496 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !497, file: !488, line: 53)
!497 = !DIDerivedType(tag: DW_TAG_typedef, name: "int_fast8_t", file: !486, line: 58, baseType: !487)
!498 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !499, file: !488, line: 54)
!499 = !DIDerivedType(tag: DW_TAG_typedef, name: "int_fast16_t", file: !486, line: 60, baseType: !491)
!500 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !501, file: !488, line: 55)
!501 = !DIDerivedType(tag: DW_TAG_typedef, name: "int_fast32_t", file: !486, line: 62, baseType: !80)
!502 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !503, file: !488, line: 56)
!503 = !DIDerivedType(tag: DW_TAG_typedef, name: "int_fast64_t", file: !486, line: 64, baseType: !404)
!504 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !505, file: !488, line: 58)
!505 = !DIDerivedType(tag: DW_TAG_typedef, name: "int_least8_t", file: !486, line: 45, baseType: !487)
!506 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !507, file: !488, line: 59)
!507 = !DIDerivedType(tag: DW_TAG_typedef, name: "int_least16_t", file: !486, line: 47, baseType: !491)
!508 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !509, file: !488, line: 60)
!509 = !DIDerivedType(tag: DW_TAG_typedef, name: "int_least32_t", file: !486, line: 49, baseType: !80)
!510 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !511, file: !488, line: 61)
!511 = !DIDerivedType(tag: DW_TAG_typedef, name: "int_least64_t", file: !486, line: 51, baseType: !404)
!512 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !513, file: !488, line: 63)
!513 = !DIDerivedType(tag: DW_TAG_typedef, name: "intmax_t", file: !486, line: 68, baseType: !404)
!514 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !515, file: !488, line: 64)
!515 = !DIDerivedType(tag: DW_TAG_typedef, name: "intptr_t", file: !301, line: 62, baseType: !267)
!516 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !517, file: !488, line: 66)
!517 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint8_t", file: !486, line: 36, baseType: !241)
!518 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !519, file: !488, line: 67)
!519 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint16_t", file: !486, line: 38, baseType: !520)
!520 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!521 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !522, file: !488, line: 68)
!522 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !486, line: 40, baseType: !70)
!523 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !524, file: !488, line: 69)
!524 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint64_t", file: !486, line: 42, baseType: !428)
!525 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !526, file: !488, line: 71)
!526 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint_fast8_t", file: !486, line: 59, baseType: !241)
!527 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !528, file: !488, line: 72)
!528 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint_fast16_t", file: !486, line: 61, baseType: !520)
!529 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !530, file: !488, line: 73)
!530 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint_fast32_t", file: !486, line: 63, baseType: !70)
!531 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !532, file: !488, line: 74)
!532 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint_fast64_t", file: !486, line: 65, baseType: !428)
!533 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !534, file: !488, line: 76)
!534 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint_least8_t", file: !486, line: 46, baseType: !241)
!535 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !536, file: !488, line: 77)
!536 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint_least16_t", file: !486, line: 48, baseType: !520)
!537 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !538, file: !488, line: 78)
!538 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint_least32_t", file: !486, line: 50, baseType: !70)
!539 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !540, file: !488, line: 79)
!540 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint_least64_t", file: !486, line: 52, baseType: !428)
!541 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !542, file: !488, line: 81)
!542 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintmax_t", file: !486, line: 69, baseType: !428)
!543 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !43, entity: !544, file: !488, line: 82)
!544 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !301, line: 75, baseType: !44)
!545 = distinct !{!545, !546}
!546 = !{!"llvm.loop.rotate.disable"}
