#include <stdio.h>
#include "platform.h"
#include "xil_printf.h"
#include "xfir_filter.h"

XFir_filter fir_ip;

int main() {
    init_platform();
    xil_printf("\n\r--- Starting FIR Filter Hardware Test ---\n\r");

    // Initialize the HLS IP
    XFir_filter_Config *cfg = XFir_filter_LookupConfig(XPAR_FIR_FILTER_0_BASEADDR);
    if (cfg == NULL) {
        xil_printf("Error: Could not find FIR filter IP!\n\r");
        return -1;
    }
    XFir_filter_CfgInitialize(&fir_ip, cfg);

    xil_printf("Sending samples to HLS IP via AXI-Lite...\n\r");

    // Process data through the hardware accelerator
    for(int i = 0; i < 20; i++) {
        // Generate a fake input: 1024 represents 1.0 in our 10-bit fractional format
        // -1024 represents -1.0
        short fixed_in = (i < 10) ? 1024 : -1024; 

        // Write input to AXI-Lite register 'x'
        XFir_filter_Set_x(&fir_ip, fixed_in);

        // Start the IP
        XFir_filter_Start(&fir_ip);

        // Polling: Wait for the IP to finish processing
        while(!XFir_filter_IsDone(&fir_ip));

        // Read output from AXI-Lite register 'y'
        short fixed_out = XFir_filter_Get_y(&fir_ip);
        
        // Print the raw fixed-point integer values (using lightweight xil_printf)
        xil_printf("Sample %d | In: %d | Out: %d\r\n", i, fixed_in, fixed_out);
    }

    xil_printf("Processing complete.\n\r");
    cleanup_platform();
    return 0;
}