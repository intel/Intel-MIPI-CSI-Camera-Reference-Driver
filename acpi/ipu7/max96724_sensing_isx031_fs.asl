/*
 * SPDX-License-Identifier: GPL-2.0
 * Copyright (c) 2026 Intel Corporation.
 *
 * SSDT overlay: Sensing ISX031 GMSL camera configuration on PTL platform.
 *   One MAX96724 deserializer (DES0) with CPHY connection to PTL platform,
 *   carrying Sensing-vendor ISX031 cameras over GMSL links, fronted by MAX9295A serializers.
 *   Each channel adds an extra SER GPIO pin and routes a camera FSIN GPIO for frame-sync.
 *
 * DES-level defines (set per DESx, undef'd at the end of each Device):
 *   DES_PHY_TYPE             - DES PHY type (0 for CPHY, 1 for DPHY)
 *   DES_I2C_ADDR             - DES I2C slave address (e.g. 0x0027 for MAX96724)
 *   DES_LANES                - Number of MIPI data lanes (e.g. 2, 4)
 *   DES_INTERNAL_PHY         - DES internal PHY (PHY0 = 4, PHY1 = 5, PHY2 = 6, PHY3 = 7)
 *   DES_TO_MIPI_PORT         - DES connected to IPU0 MIPI port (e.g. 0/1/2/3)
 *   DES_I2C_BUS              - DES I2C bus path (e.g. "\\_SB.PC00.I2C1")
 *   DES_PATH                 - DES ACPI path string (e.g. "\\_SB.PC00.DES0")
 *   DES_REF                  - DES ACPI namespace reference (e.g. \_SB.PC00.DES0)
 *   DES_FSIN_GPIO_PIN      - (Optional) DES GPIO pin number, used in GpioIo (e.g. 7 for MFP7 on MAX96724,
 *                            used to receive the external GMSL frame sync trigger pulse)
 *
 * Channel-level defines (set per CHxx, undef'd by _des_ch_common_isx031.asl):
 *   DESCH_LINK_NUM           - Channel/link number (0..3) - used for _ADR, reg, SER remote port
 *   DESCH_CH                 - Channel device name (e.g. CH00)
 *   DESCH_SER                - Serializer device name (e.g. SER0)
 *   DESCH_CAM                - Camera device name (e.g. CAM0)
 *   DESCH_SER_I2C            - SER I2C slave address (e.g. 0x40 for MAX9295A)
 *   DESCH_CH_PATH            - CHxx ACPI path string (e.g. "\\_SB.PC00.DES0.CH00")
 *   DESCH_SER_PATH           - SERx ACPI path string (e.g. "\\_SB.PC00.DES0.CH00.SER0")
 *   DESCH_SER_REF            - SERx ACPI namespace reference (e.g. \_SB.PC00.DES0.CH00.SER0)
 *   DESCH_SER_GPIOREF        - SERx GPIO controller reference (e.g. ^^SER0)
 *   DESCH_SER_RESET_GPIO     - (Optional) SER RESET GPIO pin number (e.g. 0 for MFP0 of Serializer)
 *   DESCH_SER_FSIN_GPIO      - (Optional) SER FSIN GPIO pin number (e.g. 7 for MFP7 of Serializer)
 *   DESCH_SER_FSYNC_RX_ID    - (Optional) SER FSYNC RX pin ID (e.g. 7 to receive signal from MFP7 of Deserializer)
 *   EXTERNAL_FRAME_SYNC      - Camera external frame sync FSIN GPIO enablement
 *   CAM_ALIAS                - Camera alias I2C address used in i2c-alias-pool of the SER
 *   CAM_LANES                - Number of MIPI data lanes for the camera (e.g. 2, 4)
 */

DefinitionBlock ("", "SSDT", 2, "", "IMG_IPU", 0x20260821)
{
    External (_SB.PC00, DeviceObj)

    #define IPU_LANES 2
    #include "_ipu.asl"
    #undef IPU_LANES

    Scope (\_SB.PC00)
    {
        Device (DES0)
        {
            #define EXTERNAL_FRAME_SYNC 1

            // DES-level defines for DES0
            #define DES_PHY_TYPE 0
            #define DES_I2C_ADDR 0x0027
            #define DES_LANES 2
            #define DES_INTERNAL_PHY 6
            #define DES_TO_MIPI_PORT 0
            #define DES_I2C_BUS "\\_SB.PC00.I2C1"
            #define DES_PATH "\\_SB.PC00.DES0"
            #define DES_REF \_SB.PC00.DES0
            #define DES_FSIN_GPIO_PIN 7
            #include "_des_common_max96724.asl"

            // Channel 0 (with extra GPIO pin 7 and fsin-gpios)
            #define DESCH_LINK_NUM 0
            #define DESCH_CH CH00
            #define DESCH_SER SER0
            #define DESCH_CAM CAM0
            #define DESCH_SER_I2C 0x40
            #define DESCH_CH_PATH "\\_SB.PC00.DES0.CH00"
            #define DESCH_SER_PATH "\\_SB.PC00.DES0.CH00.SER0"
            #define DESCH_SER_REF \_SB.PC00.DES0.CH00.SER0
            #define DESCH_SER_GPIOREF ^^SER0
            #define CAM_ALIAS 0x54
            #define CAM_LANES 4
            #define DESCH_SER_RESET_GPIO 0
            #define DESCH_SER_FSIN_GPIO 7
            #define DESCH_SER_FSYNC_RX_ID 7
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
#ifdef DESCH_SER_RESET_GPIO
            #undef DESCH_SER_RESET_GPIO
#endif
#ifdef DESCH_SER_FSIN_GPIO
            #undef DESCH_SER_FSIN_GPIO
#endif
#ifdef DESCH_SER_FSYNC_RX_ID
            #undef DESCH_SER_FSYNC_RX_ID
#endif
            #undef EXTERNAL_FRAME_SYNC
            #undef CAM_ALIAS
            #undef CAM_LANES

            // Channel 1
            #define DESCH_CH CH01
            #define DESCH_SER SER1
            #define DESCH_CAM CAM1
            #define DESCH_CH_PATH "\\_SB.PC00.DES0.CH01"
            #define DESCH_SER_PATH "\\_SB.PC00.DES0.CH01.SER1"
            #define DESCH_SER_REF \_SB.PC00.DES0.CH01.SER1
            #define DESCH_LINK_NUM 1
            #define DESCH_SER_I2C 0x40
            #define DESCH_SER_GPIOREF ^^SER1
            #define DESCH_SER_RESET_GPIO 0
            #define DESCH_SER_FSIN_GPIO 7
            #define DESCH_SER_FSYNC_RX_ID 7
            #define EXTERNAL_FRAME_SYNC 1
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
#ifdef DESCH_SER_RESET_GPIO
            #undef DESCH_SER_RESET_GPIO
#endif
#ifdef DESCH_SER_FSIN_GPIO
            #undef DESCH_SER_FSIN_GPIO
#endif
#ifdef DESCH_SER_FSYNC_RX_ID
            #undef DESCH_SER_FSYNC_RX_ID
#endif
            #undef EXTERNAL_FRAME_SYNC
            #undef CAM_ALIAS
            #undef CAM_LANES

            // Channel 3
            #define DESCH_CH CH03
            #define DESCH_SER SER3
            #define DESCH_CAM CAM3
            #define DESCH_CH_PATH "\\_SB.PC00.DES0.CH03"
            #define DESCH_SER_PATH "\\_SB.PC00.DES0.CH03.SER3"
            #define DESCH_SER_REF \_SB.PC00.DES0.CH03.SER3
            #define DESCH_SER_FSIN_GPIO 8
            #define DESCH_SER_RESET_GPIO 0
            #define DESCH_SER_FSYNC_RX_ID 7
            #define EXTERNAL_FRAME_SYNC 1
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
#ifdef DESCH_SER_RESET_GPIO
            #undef DESCH_SER_RESET_GPIO
#endif
#ifdef DESCH_SER_FSIN_GPIO
            #undef DESCH_SER_FSIN_GPIO
#endif
#ifdef DESCH_SER_FSYNC_RX_ID
            #undef DESCH_SER_FSYNC_RX_ID
#endif
            #undef EXTERNAL_FRAME_SYNC
            #undef CAM_ALIAS
            #undef CAM_LANES

            // Clean up DES-level defines
            #undef DES_PHY_TYPE
            #undef DES_I2C_ADDR
            #undef DES_LANES
            #undef DES_INTERNAL_PHY
            #undef DES_TO_MIPI_PORT
            #undef DES_I2C_BUS
            #undef DES_PATH
            #undef DES_REF
            #undef DES_FSIN_GPIO_PIN
        }
    }
}
