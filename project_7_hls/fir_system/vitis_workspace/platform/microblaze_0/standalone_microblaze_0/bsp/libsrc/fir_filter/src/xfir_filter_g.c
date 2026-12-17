#include "xfir_filter.h"

XFir_filter_Config XFir_filter_ConfigTable[] __attribute__ ((section (".drvcfg_sec"))) = {

	{
		"xlnx,fir-filter-1.0", /* compatible */
		0x10000 /* reg */
	},
	 {
		 NULL
	}
};