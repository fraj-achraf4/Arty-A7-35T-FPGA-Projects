#include "xnormalize.h"

XNormalize_Config XNormalize_ConfigTable[] __attribute__ ((section (".drvcfg_sec"))) = {

	{
		"xlnx,normalize-1.0", /* compatible */
		0x44a10000 /* reg */
	},
	 {
		 NULL
	}
};