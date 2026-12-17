set(DDR lmb_bram_0)
set(mig_0 "0x80000000;0x10000000")
set(lmb_bram_0 "0x50;0x3fb0")
set(axi_bram_0 "0xc0000000;0x2000")
set(TOTAL_MEM_CONTROLLERS "lmb_bram_0;mig_0;axi_bram_0")
set(MEMORY_SECTION "MEMORY
{
	mig_0 : ORIGIN = 0x80000000, LENGTH = 0x10000000
	lmb_bram_0 : ORIGIN = 0x50, LENGTH = 0x3fb0
	axi_bram_0 : ORIGIN = 0xc0000000, LENGTH = 0x2000
}")
set(STACK_SIZE 0x400)
set(HEAP_SIZE 0x800)
