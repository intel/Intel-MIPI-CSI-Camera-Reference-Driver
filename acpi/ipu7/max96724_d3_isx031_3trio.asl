/*
 * SPDX-License-Identifier: GPL-2.0
 * Copyright (c) 2026 Intel Corporation.
 *
 * SSDT overlay: D3 ISX031 GMSL camera configuration on PTL platform, three-trio profile.
 *   Two MAX96724 deserializers (DES0, DES1) with CPHY connection to PTL platform,
 *   each declaring four D3 ISX031 cameras over GMSL Links 0..3, fronted by MAX9295A serializers.
 *   DES0: 3 trios (IPU port A/B aggregation), MIPI0, LINK_FREQ 1250000000.
 *   DES1: 2 trios, MIPI2, LINK_FREQ 1250000000.
 *
 * Use this profile when DES0 streams four 1920x1536@60 cameras; otherwise use
 * max96724_d3_isx031.asl (two trios). PTL has no PWIF limit, so DES1 keeps
 * LINK_FREQ 1250000000. All 4 + 4 channels are declared.
 *
 * DES-level and channel-level defines are the same as in max96724_d3_isx031.asl.
 */

DefinitionBlock ("", "SSDT", 2, "", "IMG_IPU", 0x20261215)
{
	External (_SB.PC00, DeviceObj)

    #define IPU_LANES 3
    #include "_ipu.asl"
    #undef IPU_LANES

	Scope (\_SB.PC00)
	{
		Device (DES0)
		{
			#define DES_PHY_TYPE 0
			#define DES_I2C_ADDR 0x0027
			#define DES_LANES 3
			#define DES_INTERNAL_PHY 6
			#define DES_TO_MIPI_PORT 0
			#define DES_I2C_BUS "\\_SB.PC00.I2C1"
			#define DES_PATH "\\_SB.PC00.DES0"
			#define DES_REF \_SB.PC00.DES0
			#define LINK_FREQ 1250000000
			#include "_des_common_max96724.asl"

			#define DESCH_CH CH00
			#define DESCH_SER SER0
			#define DESCH_CAM CAM0
			#define DESCH_CH_PATH "\\_SB.PC00.DES0.CH00"
			#define DESCH_SER_PATH "\\_SB.PC00.DES0.CH00.SER0"
			#define DESCH_SER_REF \_SB.PC00.DES0.CH00.SER0
			#define DESCH_LINK_NUM 0
			#define DESCH_SER_I2C 0x40
			#define DESCH_SER_GPIOREF ^^SER0
			#define CAM_ALIAS 0x54
			#define CAM_LANES 4
			#include "_des_ch_common_isx031.asl"
			#undef DESCH_CH
			#undef DESCH_SER
			#undef DESCH_CAM
			#undef DESCH_CH_PATH
			#undef DESCH_SER_PATH
			#undef DESCH_SER_REF
			#undef DESCH_LINK_NUM
			#undef DESCH_SER_I2C
			#undef DESCH_SER_GPIOREF
			#undef CAM_ALIAS
			#undef CAM_LANES

			#define DESCH_CH CH01
			#define DESCH_SER SER1
			#define DESCH_CAM CAM1
			#define DESCH_CH_PATH "\\_SB.PC00.DES0.CH01"
			#define DESCH_SER_PATH "\\_SB.PC00.DES0.CH01.SER1"
			#define DESCH_SER_REF \_SB.PC00.DES0.CH01.SER1
			#define DESCH_LINK_NUM 1
			#define DESCH_SER_I2C 0x40
			#define DESCH_SER_GPIOREF ^^SER1
			#define CAM_ALIAS 0x55
			#define CAM_LANES 4
			#include "_des_ch_common_isx031.asl"
			#undef DESCH_CH
			#undef DESCH_SER
			#undef DESCH_CAM
			#undef DESCH_CH_PATH
			#undef DESCH_SER_PATH
			#undef DESCH_SER_REF
			#undef DESCH_LINK_NUM
			#undef DESCH_SER_I2C
			#undef DESCH_SER_GPIOREF
			#undef CAM_ALIAS
			#undef CAM_LANES

			#define DESCH_CH CH02
			#define DESCH_SER SER2
			#define DESCH_CAM CAM2
			#define DESCH_CH_PATH "\\_SB.PC00.DES0.CH02"
			#define DESCH_SER_PATH "\\_SB.PC00.DES0.CH02.SER2"
			#define DESCH_SER_REF \_SB.PC00.DES0.CH02.SER2
			#define DESCH_LINK_NUM 2
			#define DESCH_SER_I2C 0x40
			#define DESCH_SER_GPIOREF ^^SER2
			#define CAM_ALIAS 0x56
			#define CAM_LANES 4
			#include "_des_ch_common_isx031.asl"
			#undef DESCH_CH
			#undef DESCH_SER
			#undef DESCH_CAM
			#undef DESCH_CH_PATH
			#undef DESCH_SER_PATH
			#undef DESCH_SER_REF
			#undef DESCH_LINK_NUM
			#undef DESCH_SER_I2C
			#undef DESCH_SER_GPIOREF
			#undef CAM_ALIAS
			#undef CAM_LANES

			#define DESCH_CH CH03
			#define DESCH_SER SER3
			#define DESCH_CAM CAM3
			#define DESCH_CH_PATH "\\_SB.PC00.DES0.CH03"
			#define DESCH_SER_PATH "\\_SB.PC00.DES0.CH03.SER3"
			#define DESCH_SER_REF \_SB.PC00.DES0.CH03.SER3
			#define DESCH_LINK_NUM 3
			#define DESCH_SER_I2C 0x40
			#define DESCH_SER_GPIOREF ^^SER3
			#define CAM_ALIAS 0x57
			#define CAM_LANES 4
			#include "_des_ch_common_isx031.asl"
			#undef DESCH_CH
			#undef DESCH_SER
			#undef DESCH_CAM
			#undef DESCH_CH_PATH
			#undef DESCH_SER_PATH
			#undef DESCH_SER_REF
			#undef DESCH_LINK_NUM
			#undef DESCH_SER_I2C
			#undef DESCH_SER_GPIOREF
			#undef CAM_ALIAS
			#undef CAM_LANES

			#undef DES_PHY_TYPE
			#undef DES_I2C_ADDR
			#undef DES_LANES
			#undef DES_INTERNAL_PHY
			#undef DES_TO_MIPI_PORT
			#undef DES_I2C_BUS
			#undef DES_PATH
			#undef DES_REF
			#undef LINK_FREQ
		}

		Device (DES1)
		{
			#define DES_PHY_TYPE 0
			#define DES_I2C_ADDR 0x0027
			#define DES_LANES 2
			#define DES_INTERNAL_PHY 4
			#define DES_TO_MIPI_PORT 2
			#define DES_I2C_BUS "\\_SB.PC00.I2C2"
			#define DES_PATH "\\_SB.PC00.DES1"
			#define DES_REF \_SB.PC00.DES1
			#define LINK_FREQ 1250000000
			#include "_des_common_max96724.asl"

			#define DESCH_CH CH00
			#define DESCH_SER SER0
			#define DESCH_CAM CAM0
			#define DESCH_CH_PATH "\\_SB.PC00.DES1.CH00"
			#define DESCH_SER_PATH "\\_SB.PC00.DES1.CH00.SER0"
			#define DESCH_SER_REF \_SB.PC00.DES1.CH00.SER0
			#define DESCH_LINK_NUM 0
			#define DESCH_SER_I2C 0x40
			#define DESCH_SER_GPIOREF ^^SER0
			#define CAM_ALIAS 0x54
			#define CAM_LANES 4
			#include "_des_ch_common_isx031.asl"
			#undef DESCH_CH
			#undef DESCH_SER
			#undef DESCH_CAM
			#undef DESCH_CH_PATH
			#undef DESCH_SER_PATH
			#undef DESCH_SER_REF
			#undef DESCH_LINK_NUM
			#undef DESCH_SER_I2C
			#undef DESCH_SER_GPIOREF
			#undef CAM_ALIAS
			#undef CAM_LANES

			#define DESCH_CH CH01
			#define DESCH_SER SER1
			#define DESCH_CAM CAM1
			#define DESCH_CH_PATH "\\_SB.PC00.DES1.CH01"
			#define DESCH_SER_PATH "\\_SB.PC00.DES1.CH01.SER1"
			#define DESCH_SER_REF \_SB.PC00.DES1.CH01.SER1
			#define DESCH_LINK_NUM 1
			#define DESCH_SER_I2C 0x40
			#define DESCH_SER_GPIOREF ^^SER1
			#define CAM_ALIAS 0x55
			#define CAM_LANES 4
			#include "_des_ch_common_isx031.asl"
			#undef DESCH_CH
			#undef DESCH_SER
			#undef DESCH_CAM
			#undef DESCH_CH_PATH
			#undef DESCH_SER_PATH
			#undef DESCH_SER_REF
			#undef DESCH_LINK_NUM
			#undef DESCH_SER_I2C
			#undef DESCH_SER_GPIOREF
			#undef CAM_ALIAS
			#undef CAM_LANES

			#define DESCH_CH CH02
			#define DESCH_SER SER2
			#define DESCH_CAM CAM2
			#define DESCH_CH_PATH "\\_SB.PC00.DES1.CH02"
			#define DESCH_SER_PATH "\\_SB.PC00.DES1.CH02.SER2"
			#define DESCH_SER_REF \_SB.PC00.DES1.CH02.SER2
			#define DESCH_LINK_NUM 2
			#define DESCH_SER_I2C 0x40
			#define DESCH_SER_GPIOREF ^^SER2
			#define CAM_ALIAS 0x56
			#define CAM_LANES 4
			#include "_des_ch_common_isx031.asl"
			#undef DESCH_CH
			#undef DESCH_SER
			#undef DESCH_CAM
			#undef DESCH_CH_PATH
			#undef DESCH_SER_PATH
			#undef DESCH_SER_REF
			#undef DESCH_LINK_NUM
			#undef DESCH_SER_I2C
			#undef DESCH_SER_GPIOREF
			#undef CAM_ALIAS
			#undef CAM_LANES

			#define DESCH_CH CH03
			#define DESCH_SER SER3
			#define DESCH_CAM CAM3
			#define DESCH_CH_PATH "\\_SB.PC00.DES1.CH03"
			#define DESCH_SER_PATH "\\_SB.PC00.DES1.CH03.SER3"
			#define DESCH_SER_REF \_SB.PC00.DES1.CH03.SER3
			#define DESCH_LINK_NUM 3
			#define DESCH_SER_I2C 0x40
			#define DESCH_SER_GPIOREF ^^SER3
			#define CAM_ALIAS 0x57
			#define CAM_LANES 4
			#include "_des_ch_common_isx031.asl"
			#undef DESCH_CH
			#undef DESCH_SER
			#undef DESCH_CAM
			#undef DESCH_CH_PATH
			#undef DESCH_SER_PATH
			#undef DESCH_SER_REF
			#undef DESCH_LINK_NUM
			#undef DESCH_SER_I2C
			#undef DESCH_SER_GPIOREF
			#undef CAM_ALIAS
			#undef CAM_LANES

			#undef DES_PHY_TYPE
			#undef DES_I2C_ADDR
			#undef DES_LANES
			#undef DES_INTERNAL_PHY
			#undef DES_TO_MIPI_PORT
			#undef DES_I2C_BUS
			#undef DES_PATH
			#undef DES_REF
			#undef LINK_FREQ
		}
	}
}