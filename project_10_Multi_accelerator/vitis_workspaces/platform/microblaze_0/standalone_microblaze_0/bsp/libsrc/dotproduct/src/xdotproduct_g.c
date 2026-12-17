#include "xdotproduct.h"

XDotproduct_Config XDotproduct_ConfigTable[] __attribute__ ((section (".drvcfg_sec"))) = {

	{
		"xlnx,dotproduct-1.0", /* compatible */
		0x44a00000 /* reg */
	},
	 {
		 NULL
	}
};