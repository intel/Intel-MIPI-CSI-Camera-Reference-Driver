## Description

This document details the configuration settings for the ISX031 GMSL sensor, providing essential information for system integration. The table below presents the key parameters and their respective values used during system setup and validation.

## Table of Contents

- [Hardware Connection](#hardware-connection)
  - [MAX9296 AIC (REV B) Connection](#max9296-aic-rev-b-connection)
  - [MAX96724 AIC (C-PHY) (REV A) Connection](#max96724-aic-c-phy-rev-a-connection)
  - [MAX96724 AIC (C-PHY) (REV B) Connection](#max96724-aic-c-phy-rev-b-connection)
  - [MAX96724 AIC (D-PHY) (REV B) Connection](#max96724-aic-d-phy-rev-b-connection)
  - [MAX96724 AIC (C-PHY to D-PHY Adapter) (REV B) Connection](#max96724-aic-c-phy-to-d-phy-adapter-rev-b-connection)
- [ACPI Setup - BIOS Configuration](#acpi-setup---bios-configuration)
  - [Disable C States](#disable-c-states)
  - [Sensor ACPI HID](#sensor-acpi-hid)
  - [BIOS Settings for IPU6EP](#bios-settings-for-ipu6ep)
  - [BIOS Settings for IPU6EPMTL](#bios-settings-for-ipu6epmtl)
  - [BIOS Settings for IPU75XA](#bios-settings-for-ipu75xa)
  - [BIOS Settings for IPU8](#bios-settings-for-ipu8)
- [ACPI Setup - ASL Configuration](#acpi-setup---asl-configuration)
  - [ASL Configuration for IPU6EPMTL](#asl-configuration-for-ipu6epmtl)
  - [ASL Configuration for IPU75XA](#asl-configuration-for-ipu75xa)
  - [ASL Configuration for IPU8](#asl-configuration-for-ipu8)
- [Libcamhal Configuration File Setup (BIOS configured systems)](#libcamhal-configuration-file-setup-bios-configured-systems)
  - [Libcamhal Config for IPU6EP](#libcamhal-config-for-ipu6ep)
  - [Libcamhal Config for IPU6EPMTL](#libcamhal-config-for-ipu6epmtl)
  - [Libcamhal Config for IPU75XA](#libcamhal-config-for-ipu75xa)
  - [Libcamhal Config for IPU8](#libcamhal-config-for-ipu8)
- [Libcamhal Configuration File Setup (ASL configured systems)](#libcamhal-configuration-file-setup-asl-configured-systems)
- [Auto Media-Ctl Routing Setup (ASL Configured Systems)](#auto-media-ctl-routing-setup-asl-configured-systems)
- [Sensor Verification](#sensor-verification)
- [Supported Configurations](#supported-configurations)
- [Stream Verification](#stream-verification)
  - [Environment Setup](#environment-setup)
  - [Stream with GStreamer icamerasrc](#stream-with-gstreamer-icamerasrc)
    - [Device Name Selection](#device-name-selection)
    - [io-mode Selection](#io-mode-selection)
    - [Sensor Resolution Selection](#sensor-resolution-selection)
    - [Sensor Format Selection](#sensor-format-selection)
    - [Number of Streams (Single-Stream / Multi-Stream) Selection](#number-of-streams-single-stream--multi-stream-selection)
- [Streaming Result](#streaming-result)
  - [Highest Bandwidth Configuration](#highest-bandwidth-configuration)


## Hardware Connection

This section describes the physical AIC (Add-In Card) hardware setup, including link port layout and jumper configurations for MIPI PHY selection.

### MAX9296 AIC (REV B) Connection

> **Note:** Samtec cables and an external power supply are required to connect the MAX9296 AIC to the baseboard.

![link-port](../images/max9296-fabb-dphy.png)

### MAX96724 AIC (C-PHY) (REV A) Connection

> **Note:** The MAX96724 AIC (REV A) supports only C-PHY connections, selectable via the J14 jumper highlighted in the image below.

![link-port](../images/max96724-faba-cphy.png)

### MAX96724 AIC (C-PHY) (REV B) Connection

> **Note:** The MAX96724 AIC (REV B) supports both C-PHY and D-PHY connections, selectable via the J14 jumper.

The image below shows the C-PHY setup.

![link-port](../images/max96724-fabb-cphy.png)

### MAX96724 AIC (D-PHY) (REV B) Connection

> **Note:** Ensure the J14 jumper pins are oriented toward the D-PHY connector, as shown in the image below.

The image below shows the D-PHY setup.

![link-port](../images/max96724-fabb-dphy.png)

### MAX96724 AIC (C-PHY to D-PHY Adapter) (REV B) Connection

The image below shows the C-PHY to D-PHY adapter setup.

![link-port](../images/max96724-fabb-cphy-dphy.png)

The following sections show the BIOS settings for each platform. Configure the BIOS for the platform in use.

>**Note:** If you want to configure ACPI using ASL, please refer to the [ASL configuration](#acpi-setup---asl-configuration) section below.

---
## ACPI Setup - BIOS Configuration

Using the BIOS configuration exercises the [ipu-acpi](../../drivers/media/platform/intel/) and [max9x](../../drivers/media/i2c/max9x/) drivers.

### Disable C States

Disabling C-states prevents the system from entering low-power states, helping maintain consistent performance and reduce latency during camera operation.

> **Note:** This option applies only to IPU6EP platforms.

>**BIOS path**: `Intel Advanced Menu`->`Power & Performance`->`CPU - Power Management Control` -> C states -> **Disabled**

---
### Sensor ACPI HID

Use the sensor ACPI HID in the **Custom HID** field.

| Vendor          | Sensor ACPI HID |
|-----------------|:---------------:|
| D3 Embedded     | INTC031M        |
| Leopard Imaging | INTC031L        |
| Otobrite        | INTC031O        |
| Sensing         | INTC031S        |

---
### BIOS Settings for IPU6EP

<details>
<summary> MAX9296 DPHY + 4x ISX031 </summary>
<p align="left">(<a href="#max9296-aic-rev-b-connection">Back to Hardware Setup</a>)</p>
> **Note:** No control logic or external clock is required.

>**BIOS Camera Option 1 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Camera Option 1` -> **Enabled**

>**BIOS Camera Option 2 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Camera Option 2` -> **Enabled**

|                            | Camera1 Link options | Camera2 Link Options |
|---                         |---                   | ---                  |
| Sensor Model               | User Custom          | User Custom          |
| Custom HID                 | <sensor_acpi_hid>    | <sensor_acpi_hid>    |
| Lanes Clock division       | 4 4 2 2              | 4 4 2 2              |
| CRD Version                | CRD-D                | CRD-D                |
| GPIO control               | No Control Logic     | No Control Logic     |
| Camera position            | Front                | Back                 |
| Flash Support              | Disabled             | Disabled             |
| Privacy LED                | Driver default       | Driver default       |
| Rotation                   | 90                   | 90                   |
| PPR Value                  | 2                    | 2                    |
| PPR Unit                   | 2                    | 2                    |
| Camera module name         | _                    | _                    |
| MIPI port                  | 1                    | 2                    |
| LaneUsed                   | x4                   | x4                   |
| PortSpeed                  | 1                    | 2                    |
| MCLK                       | 19200000             | 19200000             |
| EEPROM Type                | ROM_NONE             | ROM_NONE             |
| VCM Type                   | VCM_NONE             | VCM_NONE             |
| Number of I2C Components   | 3                    | 3                    |
| I2C Channel                | I2C1                 | I2C5                 |
| Device 0                   |                      |                      |
| I2C Address                | 48                   | 48                   |
| Device Type                | Sensor               | Sensor               |
| Device 1                   |                      |                      |
| I2C Address                | 44                   | 44                   |
| Device Type                | Sensor               | Sensor               |
| Device 2                   |                      |                      |
| I2C Address                | 50                   | 50                   |
| Device Type                | Sensor               | Sensor               |
| Customize Device ID List   |                      |                      |
| Flash Driver Selection     | Disabled             | Disabled             |

</details>
<p align="right">(<a href="#libcamhal-config-for-ipu6ep">Go to Libcamhal Config</a>)</p>

---
### BIOS Settings for IPU6EPMTL

<details>
<summary>MAX9296 DPHY + 4x ISX031</summary>
<p align="left">(<a href="#max9296-aic-rev-b-connection">Back to Hardware Setup</a>)</p>

>**Connection:**\
 Refer to [MAX9296 AIC (REV B) Connection](#max9296-aic-rev-b-connection) for hardware connection and jumper setup.

> **Note:** No control logic or external clock is required.

>**BIOS Camera Option 1 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Camera Option 1` -> **Enabled**

>**BIOS Camera Option 2 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Camera Option 2` -> **Enabled**

|                            | Camera1 Link options | Camera2 Link Options |
|---                         |---                   | ---                  |
| Sensor Model               | User Custom          | User Custom          |
| Custom HID                 | <sensor_acpi_hid>    | <sensor_acpi_hid>    |
| Lanes Clock division       | 4 4 2 2              | 4 4 2 2              |
| CRD Version                | CRD-D                | CRD-D                |
| GPIO control               | No Control Logic     | No Control Logic     |
| Camera position            | Front                | Back                 |
| Flash Support              | Disabled             | Disabled             |
| Privacy LED                | Driver default       | Driver default       |
| Rotation                   | 90                   | 90                   |
| PPR Value                  | 2                    | 2                    |
| PPR Unit                   | 2                    | 2                    |
| Camera module name         | _                    | _                    |
| MIPI port                  | 0                    | 4                    |
| LaneUsed                   | x4                   | x4                   |
| MCLK                       | 19200000             | 19200000             |
| EEPROM Type                | ROM_NONE             | ROM_NONE             |
| VCM Type                   | VCM_NONE             | VCM_NONE             |
| Number of I2C Components   | 3                    | 3                    |
| I2C Channel                | I2C1                 | I2C0                 |
| Device 0                   |                      |                      |
| I2C Address                | 48                   | 48                   |
| Device Type                | Sensor               | Sensor               |
| Device 1                   |                      |                      |
| I2C Address                | 44                   | 44                   |
| Device Type                | Sensor               | Sensor               |
| Device 2                   |                      |                      |
| I2C Address                | 50                   | 50                   |
| Device Type                | Sensor               | Sensor               |
| Customize Device ID List   |                      |                      |
| Customize Device ID Number | 17                   | 17                   |
| Customize Device ID Number | 18                   | 18                   |
| Customize Device ID Number | 19                   | 19                   |
| Flash Driver Selection     | Disabled             | Disabled             |

</details>

<details>
<summary>MAX96724 DPHY + 8x ISX031 </summary>
<p align="left">(<a href="#max96724-aic-d-phy-rev-b-connection">Back to Hardware Setup</a>)</p>

>**Connection:**\
 Refer to [MAX96724 AIC (D-PHY) (REV B) Connection](#max96724-aic-d-phy-rev-b-connection) for hardware connection and jumper setup.

>**BIOS path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration`

|                            | Camera1 Link options | Camera2 Link Options |
|---                         |---                   | ---                  |
| Sensor Model               | User Custom          | User Custom          |
| Custom HID                 | <sensor_acpi_hid>    | <sensor_acpi_hid>    |
| Lanes Clock division       | 4 4 2 2              | 4 4 2 2              |
| CRD Version                | CRD-D                | CRD-D                |
| GPIO control               | No Control Logic     | No Control Logic     |
| Camera position            | Front                | Back                 |
| Flash Support              | Disabled             | Disabled             |
| Privacy LED                | Driver default       | Driver default       |
| Rotation                   | 90                   | 180                  |
| PPR Value                  | 4                    | 4                    |
| PPR Unit                   | 4                    | 4                    |
| Camera module name         | _                    | _                    |
| MIPI port                  | 0                    | 4                    |
| LaneUsed                   | x4                   | x4                   |
| MCLK                       | 19200000             | 19200000             |
| EEPROM Type                | ROM_NONE             | ROM_NONE             |
| VCM Type                   | VCM_NONE             | VCM_NONE             |
| Number of I2C Components   | 3                    | 3                    |
| I2C Channel                | I2C1                 | I2C0                 |
| Device 0                   |                      |                      |
| I2C Address                | 27                   | 27                   |
| Device Type                | Sensor               | Sensor               |
| Device 1                   |                      |                      |
| I2C Address                | 44                   | 44                   |
| Device Type                | Sensor               | Sensor               |
| Device 2                   |                      |                      |
| I2C Address                | 50                   | 50                   |
| Device Type                | Sensor               | Sensor               |
| Customize Device ID List   |                      |                      |
| Customize Device ID Number | 17                   | 17                   |
| Customize Device ID Number | 18                   | 18                   |
| Customize Device ID Number | 19                   | 19                   |
| Flash Driver Selection     | Disabled             | Disabled             |

</details>

<p align="right">(<a href="#libcamhal-config-for-ipu6epmtl">Go to Libcamhal Config</a>)</p>

---
### BIOS Settings for IPU75XA

<details>
<summary>MAX96724 CPHY + 8x ISX031</summary>
<p align="left">(<a href="#max96724-aic-c-phy-rev-b-connection">Back to Hardware Setup</a>)</p>

>**Connection:**\
 Refer to [MAX96724 AIC (C-PHY) (REV B) Connection](#max96724-aic-c-phy-rev-b-connection) for hardware connection and jumper setup.

> **Note:** No control logic or external clock is required.

>**BIOS Camera Option 1 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Camera Option 1` -> **Enabled**

>**BIOS Camera Option 2 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Camera Option 2` -> **Enabled**

|                            | Camera1 Link options | Camera2 Link Options |
|---                         |---                   | ---                  |
| Sensor Model               | User Custom          | User Custom          |
| Custom HID                 | <sensor_acpi_hid>    | <sensor_acpi_hid>    |
| Lanes Clock division       | 4 4 2 2              | 4 4 2 2              |
| CRD Version                | CRD-D                | CRD-D                |
| GPIO control               | No Control Logic     | No Control Logic     |
| Camera position            | Front                | Back                 |
| Flash Support              | Disabled             | Disabled             |
| Privacy LED                | Driver default       | Driver default       |
| Rotation                   | 180                  | 0                    |
| Voltage Rail               |                      | 3 voltage rail       |
| PhyConfiguration           | CPHY                 | CPHY                 |
| PPR Value                  | 2                    | 2                    |
| PPR Unit                   | 4                    | 4                    |
| Camera module name         | _                    | _                    |
| MIPI port                  | 0                    | 2                    |
| LaneUsed                   | x4                   | x4                   |
| MCLK                       | 19200000             | 19200000             |
| EEPROM Type                | ROM_NONE             | ROM_NONE             |
| VCM Type                   | VCM_NONE             | VCM_NONE             |
| Number of I2C Components   | 3                    | 3                    |
| I2C Channel                | I2C1                 | I2C2                 |
| Device 0                   |                      |                      |
| I2C Address                | 27                   | 27                   |
| Device Type                | Sensor               | Sensor               |
| Device 1                   |                      |                      |
| I2C Address                | 44                   | 44                   |
| Device Type                | Sensor               | Sensor               |
| Device 2                   |                      |                      |
| I2C Address                | 54                   | 54                   |
| Device Type                | Sensor               | Sensor               |
| Customize Device ID List   |                      |                      |
| Customize Device ID Number | 17                   | 17                   |
| Customize Device ID Number | 18                   | 18                   |
| Customize Device ID Number | 19                   | 19                   |
| Flash Driver Selection     | Disabled             | Disabled             |

</details>

<details>
<summary>MAX96724 DPHY (via C-to-D-PHY adapter) + 6x ISX031 </summary>
<p align="left">(<a href="#max96724-aic-c-phy-to-d-phy-adapter-rev-b-connection">Back to Hardware Setup</a>)</p>

>**Connection:**\
 Refer to [MAX96724 AIC DPHY (via C-PHY to D-PHY Adapter) (REV B) Connection](#max96724-aic-c-phy-to-d-phy-adapter-rev-b-connection) for hardware connection and jumper setup.

>**BIOS path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration`

<details>
<summary>Click to expand BIOS camera link options</summary>

|                            | Camera1 Link options | Camera2 Link Options |
|---                         |---                   | ---                  |
| Sensor Model               | User Custom          | User Custom          |
| Custom HID                 | <sensor_acpi_hid>    | <sensor_acpi_hid>    |
| Lanes Clock division       | 4 4 2 2              | 4 4 2 2              |
| CRD Version                | CRD-D                | CRD-D                |
| GPIO control               | No Control Logic     | No Control Logic     |
| Camera position            | Front                | Back                 |
| Flash Support              | Disabled             | Disabled             |
| Privacy LED                | Driver default       | Driver default       |
| Rotation                   | 180                  | 0                    |
| Voltage Rail               |                      | 3 voltage rail       |
| PhyConfiguration           | DPHY                 | DPHY                 |
| PPR Value                  | 4                    | 2                    |
| PPR Unit                   | 4                    | 4                    |
| Camera module name         | _                    | _                    |
| MIPI port                  | 0                    | 2                    |
| LaneUsed                   | x4                   | x4                   |
| MCLK                       | 19200000             | 19200000             |
| EEPROM Type                | ROM_NONE             | ROM_NONE             |
| VCM Type                   | VCM_NONE             | VCM_NONE             |
| Number of I2C Components   | 3                    | 3                    |
| I2C Channel                | I2C1                 | I2C2                 |
| Device 0                   |                      |                      |
| I2C Address                | 27                   | 27                   |
| Device Type                | Sensor               | Sensor               |
| Device 1                   |                      |                      |
| I2C Address                | 44                   | 44                   |
| Device Type                | Sensor               | Sensor               |
| Device 2                   |                      |                      |
| I2C Address                | 54                   | 54                   |
| Device Type                | Sensor               | Sensor               |
| Customize Device ID List   |                      |                      |
| Customize Device ID Number | 17                   | 17                   |
| Customize Device ID Number | 18                   | 18                   |
| Customize Device ID Number | 19                   | 19                   |
| Flash Driver Selection     | Disabled             | Disabled             |

</details>
</details>

<p align="right">(<a href="#libcamhal-config-for-ipu75xa">Go to Libcamhal Config</a>)</p>

---
### BIOS Settings for IPU8

<details>
<summary>MAX96724 CPHY + 8x ISX031</summary>
<p align="left">(<a href="#max96724-aic-c-phy-rev-a-connection">Back to Hardware Setup</a>)</p>

>**Connection:**\
 Refer to [MAX96724 AIC (C-PHY) (REV A) Connection](#max96724-aic-c-phy-rev-a-connection) for hardware connection and jumper setup.

> **Note:** No control logic or external clock is required.

>**BIOS Camera Option 1 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Camera Option 1` -> **Enabled**

>**BIOS Camera Option 2 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Camera Option 2` -> **Enabled**

|                            | Camera1 Link options | Camera2 Link Options |
|---                         |---                   | ---                  |
| Sensor Model               | User Custom          | User Custom          |
| Custom HID                 | <sensor_acpi_hid>    | <sensor_acpi_hid>    |
| Lanes Clock division       | 4 4 2 2              | 4 4 2 2              |
| CRD Version                | CRD-D                | CRD-D                |
| GPIO control               | No Control Logic     | No Control Logic     |
| Camera position            | Front                | Back                 |
| Flash Support              | Disabled             | Disabled             |
| Privacy LED                | Driver default       | Driver default       |
| Rotation                   | 180                  | 0                    |
| Voltage Rail               |                      | 3 voltage rail       |
| PPR Value                  | 2                    | 2                    |
| PPR Unit                   | 4                    | 4                    |
| PhyConfiguration           | CPHY                 | CPHY                 |
| Camera module name         | MAX96724             | MAX96724             |
| MIPI port                  | 0                    | 2                    |
| LaneUsed                   | x4                   | x4                   |
| MCLK                       | 19200000             | 19200000             |
| EEPROM Type                | ROM_NONE             | ROM_NONE             |
| VCM Type                   | VCM_NONE             | VCM_NONE             |
| Number of I2C Components   | 3                    | 3                    |
| I2C Channel                | I2C1                 | I2C0                 |
| Device 0                   |                      |                      |
| I2C Address                | 27                   | 27                   |
| Device Type                | Sensor               | Sensor               |
| Device 1                   |                      |                      |
| I2C Address                | 44                   | 44                   |
| Device Type                | Sensor               | Sensor               |
| Device 2                   |                      |                      |
| I2C Address                | 54                   | 54                   |
| Device Type                | Sensor               | Sensor               |
| Customize Device ID List   |                      |                      |
| Customize Device ID Number | 17                   | 17                   |
| Customize Device ID Number | 18                   | 18                   |
| Customize Device ID Number | 19                   | 19                   |
| Flash Driver Selection     | Disabled             | Disabled             |

</details>

<p align="right">(<a href="#libcamhal-config-for-ipu8">Go to Libcamhal Config</a>)</p>

---
## ACPI Setup - ASL Configuration

<h3>IMPORTANT: Turn off the BIOS setting to use the ASL method.</h3>

>**BIOS Camera Option 1 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Camera Option 1` -> **Disabled**

>**BIOS Camera Option 2 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Camera Option 2` -> **Disabled**

Using the ASL configuration exercises the [maxim-serdes](../../drivers/media/i2c/maxim-serdes/) drivers.

To compile ASL and load an SSDT overlay image, refer to [acpi/kernelspace.md](../acpi/kernelspace.md#compile-and-load).

---
### ASL Configuration for IPU6EPMTL

<details>
<summary> MAX9296 DPHY + 4x D3 ISX031 GMSL sensor use case </summary>
<p align="left">(<a href="#max9296-aic-rev-b-connection">Back to Hardware Setup</a>)</p>

>**ASL:** [max9296_d3_isx031.asl](../../acpi/ipu6/max9296_d3_isx031.asl)

</details>

<details>
<summary> MAX9296 DPHY + 1x LI ISX031 GMSL sensor use case </summary>
<p align="left">(<a href="#max9296-aic-rev-b-connection">Back to Hardware Setup</a>)</p>

>**ASL:** [max9296_li_isx031.asl](../../acpi/ipu6/max9296_li_isx031.asl)

</details>

<details>
<summary> MAX9296 DPHY + 1x Sensing ISX031 GMSL sensor use case </summary>
<p align="left">(<a href="#max9296-aic-rev-b-connection">Back to Hardware Setup</a>)</p>

>**ASL:** [max9296_sensing_isx031.asl](../../acpi/ipu6/max9296_sensing_isx031.asl)

</details>

<details>
<summary> MAX96724 DPHY + 8x D3 ISX031 GMSL sensor use case </summary>
<p align="left">(<a href="#max96724-aic-d-phy-rev-b-connection">Back to Hardware Setup</a>)</p>

>**ASL:** [max96724_dphy_d3_isx031.asl](../../acpi/ipu6/max96724_dphy_d3_isx031.asl)

</details>

  <p align="right">(<a href="#sensor-verification">Go to Sensor Verification</a>)</p>

---
### ASL Configuration for IPU75XA

<details>
<summary> MAX96724 CPHY + 8x D3 ISX031 GMSL sensor use case </summary>
<p align="left">(<a href="#max96724-aic-c-phy-rev-b-connection">Back to Hardware Setup</a>)</p>

>**ASL:** [max96724_d3_isx031.asl](../../acpi/ipu7/max96724_d3_isx031.asl)

</details>

<details>
<summary> MAX96724 CPHY + 1x LI ISX031 GMSL sensor use case </summary>
<p align="left">(<a href="#max96724-aic-c-phy-rev-b-connection">Back to Hardware Setup</a>)</p>

>**ASL:** [max96724_li_isx031.asl](../../acpi/ipu7/max96724_li_isx031.asl)

</details>

<details>
<summary> MAX96724 CPHY + 1x Sensing ISX031 GMSL sensor use case </summary>
<p align="left">(<a href="#max96724-aic-c-phy-rev-b-connection">Back to Hardware Setup</a>)</p>

>**ASL:** [max96724_sensing_isx031.asl](../../acpi/ipu7/max96724_sensing_isx031.asl)

</details>

<details>
<summary> MAX96724 DPHY + 6x D3 ISX031 GMSL sensor use case </summary>
<p align="left">(<a href="#max96724-aic-d-phy-rev-b-connection">Back to Hardware Setup</a>)</p>

>**ASL:** [max96724_dphy_d3_isx031.asl](../../acpi/ipu7/max96724_dphy_d3_isx031.asl)

</details>

  <p align="right">(<a href="#sensor-verification">Go to Sensor Verification</a>)</p>

---
### ASL Configuration for IPU8

<details>
<summary> MAX96724 CPHY + 8x D3 ISX031 GMSL sensor use case </summary>
<p align="left">(<a href="#max96724-aic-c-phy-rev-b-connection">Back to Hardware Setup</a>)</p>

>**ASL:** [max96724_d3_isx031.asl](../../acpi/ipu8/max96724_d3_isx031.asl)

</details>

<details>
<summary> MAX96724 CPHY + 1x LI ISX031 GMSL sensor use case </summary>
<p align="left">(<a href="#max96724-aic-c-phy-rev-b-connection">Back to Hardware Setup</a>)</p>

>**ASL:** [max96724_li_isx031.asl](../../acpi/ipu8/max96724_li_isx031.asl)

</details>

<details>
<summary> MAX96724 CPHY + 1x Sensing ISX031 GMSL sensor use case </summary>
<p align="left">(<a href="#max96724-aic-c-phy-rev-b-connection">Back to Hardware Setup</a>)</p>

>**ASL:** [max96724_sensing_isx031.asl](../../acpi/ipu8/max96724_sensing_isx031.asl)

</details>

<details>
<summary> MAX96724 DPHY + 6x D3 ISX031 GMSL sensor use case </summary>
<p align="left">(<a href="#max96724-aic-d-phy-rev-b-connection">Back to Hardware Setup</a>)</p>

>**ASL:** [max96724_dphy_d3_isx031.asl](../../acpi/ipu8/max96724_dphy_d3_isx031.asl)

</details>

  <p align="right">(<a href="#sensor-verification">Go to Sensor Verification</a>)</p>

---
## Libcamhal Configuration File Setup (BIOS-Configured Systems)

>**Note:** Only follow this section when using BIOS to configure the setup.

---
#### Libcamhal Config for IPU6EP

> Pre-requisite: The BIOS is configured according to [BIOS configuration for IPU6EP](#bios-settings-for-ipu6ep)

<details>
<summary>1x GMSL sensor use case </summary>

Please use recommended config from [ipu6ep](../../config/isx031/ipu6ep).

> **Note:** Add config below only if using 1x GMSL sensor.

    sudo cp -r ../../config/isx031/ipu6ep /etc/camera
    sudo sed -i '/availableSensors/c\        <availableSensors value="isx031-1-1"/>' /etc/camera/ipu6ep/libcamhal_profile.xml

</details>

<details>
<summary>4x GMSL sensor use case </summary>

**BIOS configuration:** [IPU6EP 4x GMSL sensor use case](#bios-settings-for-ipu6ep)

Please use config from [VTG ipu6ep](https://github.com/intel/ipu6-camera-hal/tree/iotg_ipu6/config/linux/ipu6ep).

</details>

<p align="right">(<a href="#sensor-verification">Go to Sensor Verification</a>)</p>
<p align="right">(<a href="#stream-verification">Go to Stream Verification</a>)</p>

---
#### Libcamhal Config for IPU6EPMTL

> Pre-requisite: The BIOS is configured according to [BIOS configuration for IPU6EPMTL](#bios-settings-for-ipu6epmtl)

<details>
<summary>1x GMSL sensor use case </summary>

Please use config from [ipu6epmtl](../../config/isx031/ipu6epmtl).

> **Note:** Add config below only if using 1x GMSL sensor.

    sudo cp -r ../../config/isx031/ipu6epmtl /etc/camera
    sudo sed -i '/availableSensors/c\        <availableSensors value="isx031-1"/>' /etc/camera/ipu6epmtl/libcamhal_profile.xml

</details>

<details>
<summary>4x GMSL sensor use case </summary>

Please use config from [VTG ipu6epmtl](https://github.com/intel/ipu6-camera-hal/tree/iotg_ipu6/config/linux/ipu6epmtl).

</details>

<details>
<summary>8x GMSL sensor use case </summary>

Please use config from [ipu6epmtl](../../config/isx031/ipu6epmtl).

> **Note:** Add config below only if using 8x GMSL sensors.

    sudo cp -r ../../config/isx031/ipu6epmtl /etc/camera
    sudo sed -i '/availableSensors/c\        <availableSensors value="isx031-8"/>' /etc/camera/ipu6epmtl/libcamhal_profile.xml
</details>

  <p align="right">(<a href="#sensor-verification">Go to Sensor Verification</a>)</p>
  <p align="right">(<a href="#stream-verification">Go to Stream Verification</a>)</p>

---
#### Libcamhal Config for IPU75XA

> Pre-requisite: The BIOS is configured according to [BIOS configuration for IPU75XA](#bios-settings-for-ipu75xa)

<details>
<summary>1x GMSL sensor use case </summary>

Please use recommended config from [ipu75xa](../../config/isx031/ipu75xa).

> **Note:** Add config below only if using 1x GMSL sensor.

    sudo cp -r ../../config/isx031/ipu75xa /etc/camera
    sudo sed -i '/"availableSensors"/c\                "availableSensors": ["isx031-1-0"],' /etc/camera/ipu75xa/libcamhal_configs.json

</details>

<details>
<summary>8x GMSL sensor use case </summary>

> **Note:** Add config below only if using 8x GMSL sensors.

Please use config from [VTG ipu75xa](https://github.com/intel/ipu7-camera-hal/tree/main/config/linux/ipu75xa).

</details>

<p align="right">(<a href="#sensor-verification">Go to Sensor Verification</a>)</p>
<p align="right">(<a href="#stream-verification">Go to Stream Verification</a>)</p>

---
#### Libcamhal Config for IPU8

> Pre-requisite: The BIOS is configured according to [BIOS configuration for IPU8](#bios-settings-for-ipu8)

<details>
<summary>1x GMSL sensor use case </summary>

Please use recommended config from [ipu8](../../config/isx031/ipu8).

> **Note:** Add config below only if using 1x GMSL sensor.

    sudo cp -r ../../config/isx031/ipu8 /etc/camera
    sudo sed -i '/"availableSensors"/c\                "availableSensors": ["isx031-1-0"],' /etc/camera/ipu8/libcamhal_configs.json

</details>

<details>
<summary>8x GMSL sensor use case </summary>

> **Note:** Add config below only if using 8x GMSL sensors.

Please use config from [VTG ipu8](https://github.com/intel/ipu7-camera-hal/tree/main/config/linux/ipu8).

</details>

<p align="right">(<a href="#sensor-verification">Go to Sensor Verification</a>)</p>
<p align="right">(<a href="#stream-verification">Go to Stream Verification</a>)</p>

---
## Libcamhal Configuration File Setup (ASL-Configured Systems)

For ASL-configured systems, refer to [acpi/userspace-gmsl.md](../acpi/userspace-gmsl.md#new-libcamhal-configuration-files) for the libcamhal configuration file setup.

Install ipu-camera-hal based on the IPU version of your system. Follow [steps](../../README.md#intel-ipu-camera-software-stack) in README.md.

<p align="right">(<a href="#sensor-verification">Go to Sensor Verification</a>)</p>

---
## Auto Media-Ctl Routing Setup (ASL Configured Systems)

Please refer to [How to use mc-setup.sh](../acpi/userspace-gmsl.md#how-to-use-mc-setupsh)

---
## Sensor Verification

After completing the setup, verify that the sensor is probed and registered with the V4L2 framework:

    media-ctl -p

When using the BIOS configuration, the output for a single camera should look like the example below.
![media-ctl output](img-entity-isx031-gmsl.png)

When using the ASL configuration, the output for a single camera should look like the example below.
![media-ctl output-asl](img-entity-isx031-gmsl-asl.png)

---
## Supported Configurations

| Format | Resolution | Frame Rate |
|---|---|---|
| UYVY8_1X16 | 1920x1536* | 60*, 30* |
|            | 1920x1440 | 30 |
|            | 1920x1080* | 60*, 30* |
|            | 1280x960  | 30 |
|            | 1280x720*  | 30* |

> **Note:** `isx031-1` to `isx031-8` in icamerasrc `device-name`, only support the modes marked with an asterisk (*), depending on the installed configuration file.\
`acpi-1` to `acpi-8` in icamerasrc `device-name`, all listed resolutions and frame rates are supported.

The default configuration after a cold reboot is 1920x1536 at 30 fps.

---
## Stream Verification

When using BIOS configuration, follow the sections below:
- [Environment Setup](#environment-setup)
- [Stream with GStreamer icamerasrc](#stream-with-gstreamer-icamerasrc)

When using ASL configuration, follow sections in [acpi/userspace-gmsl.md](../acpi/userspace-gmsl.md):
- [Construct Pipeline](../acpi/userspace-gmsl.md#construct-pipeline)
- [Stream Verification for ASL](../acpi/userspace-gmsl.md#stream-verification)

---
### Environment Setup

Export the environment variables below:

    unset XDG_RUNTIME_DIR
    export DISPLAY=:0; xhost +
    export GST_PLUGIN_PATH=/usr/lib/gstreamer-1.0
    export LIBVA_DRIVER_NAME=iHD
    export GST_GL_API=gles2
    export GST_GL_PLATFORM=egl
    export LIBVA_DRIVERS_PATH=/usr/lib/x86_64-linux-gnu/dri
    export PKG_CONFIG_PATH=/usr/local/lib/pkgconfig:/usr/lib64/pkgconfig:/usr/lib/pkgconfig
    export LD_LIBRARY_PATH=/usr/local/lib/pkgconfig:/usr/local/lib:/usr/lib64:/usr/lib:/usr/lib/x86_64-linux-gnu
    export logSink=terminal
    rm -rf ~/.cache/gstreamer-1.0

For IPU6EP and IPU6EPMTL only, configure the `isys_freq` value:

    sudo bash -c 'echo "options intel-ipu6 isys_freq_override=475" >> /etc/modprobe.d/ipu.conf'

---
### Stream with GStreamer icamerasrc

> For ASL-configured systems, configure the pipeline using `mc-setup.sh` and reuse these GStreamer commands by setting `device-name` to one of `acpi-1` through `acpi-8`. For details, refer to [acpi/userspace-gmsl.md](../acpi/userspace-gmsl.md#sample-command-for-2d-gmsl-yuv-sensor)

> For BIOS-configured systems, use the `isx031-*` name for each camera’s link as mapped below, and choose a mode supported by the installed BIOS libcamhal profile.

#### Device Name Selection

| AIC Link | Supported Device-name | Command Pipeline |
|:--------:|:---------------------:|------------------|
| DES0 0/A | acpi-1 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=acpi-1 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false |
| DES0 1/B | acpi-2 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=acpi-2 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false |
| DES0 2/C | acpi-3 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=acpi-3 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false |
| DES0 3/D | acpi-4 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=acpi-4 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false |
| DES1 0/E | acpi-5 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=acpi-5 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false |
| DES1 1/F | acpi-6 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=acpi-6 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false |
| DES1 2/G | acpi-7 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=acpi-7 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false |
| DES1 3/H | acpi-8 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=acpi-8 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false |
<br>

> **Note:**
> 1. Refer to the icamerasrc `device-name` property for more sensor details.
> 2. Use only the configurations supported in libcamhal profile (acpi.json/xml for ASL configuration or isx031-X.json/xml for BIOS configuration), see [Supported Configurations](#supported-configurations).

> Each MAX9296 supports local links 0 and 1. With two MAX9296 deserializers, use A/B on `DES0` and E/F on `DES1`, which corresponds to [`acpi-1`, `acpi-2`, `acpi-5`, and `acpi-6`] for ASL configuration or [`isx031-1`, `isx031-2`, `isx031-3`, and `isx031-4`] for BIOS configuration.

> Each MAX96724 supports local link 0 to 3, so use `acpi-1` to `acpi-8` for ASL configuration or `isx031-1` to `isx031-8` for BIOS configuration.

---
#### io-mode Selection

| IO Mode | Command Pipeline |
|---|---|
| MMAP | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=acpi-1 printfps=true io-mode=mmap ! 'video/x-raw,format=UYVY,width=1920,height=1536' ! glimagesink sync=false |
| DMA MODE | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=acpi-1 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false |

> **Note:** Refer to the icamerasrc `io-mode` property for more sensor details.

---
#### Sensor Resolution Selection

| Resolution | Command Pipeline |
|---|---|
| 1920x1536 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=acpi-1 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false |
| 1920x1440 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=acpi-1 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1440' ! glimagesink sync=false |
| 1920x1080 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=acpi-1 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1080' ! glimagesink sync=false |
| 1280x960 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=acpi-1 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1280,height=960' ! glimagesink sync=false |
| 1280x720 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=acpi-1 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1280,height=720' ! glimagesink sync=false |

> Refer to [Supported Configurations](#supported-configurations) for more details.

>**Note**: `isx031-1` to `isx031-8` in icamerasrc `device-name` only supports 1920x1536, 1920x1080 and 1280x720 resolutions. \
`acpi-1` to `acpi-8` in icamerasrc `device-name` supports all the listed resolutions and frame rates.

<p align="right">(<a href="#supported-configurations">Back to Supported Configurations</a>)</p>

---
#### Sensor Format Selection

| Format | Command Pipeline |
|---|---|
| UYVY | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=acpi-1 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false |

<p align="right">(<a href="#supported-configurations">Back to Supported Configurations</a>)</p>

---
#### Number of Streams (Single-Stream / Multi-Stream) Selection

| Number of Stream | Command Pipeline |
|---|---|
| x1 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=acpi-1 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false |
| x2 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=2 scene-mode=normal device-name=acpi-1 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false icamerasrc num-buffers=-1 num-vc=2 scene-mode=normal device-name=acpi-2 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false |
| x4 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=4 scene-mode=normal device-name=acpi-1 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false icamerasrc num-buffers=-1 num-vc=4 scene-mode=normal device-name=acpi-2 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false icamerasrc num-buffers=-1 num-vc=4 scene-mode=normal device-name=acpi-3 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false icamerasrc num-buffers=-1 num-vc=4 scene-mode=normal device-name=acpi-4 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false |
| x6 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=6 scene-mode=normal device-name=acpi-1 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false icamerasrc num-buffers=-1 num-vc=6 scene-mode=normal device-name=acpi-2 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false icamerasrc num-buffers=-1 num-vc=6 scene-mode=normal device-name=acpi-3 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false icamerasrc num-buffers=-1 num-vc=6 scene-mode=normal device-name=acpi-4 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false icamerasrc num-buffers=-1 num-vc=6 scene-mode=normal device-name=acpi-5 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false icamerasrc num-buffers=-1 num-vc=6 scene-mode=normal device-name=acpi-6 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false |
| x8 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=8 scene-mode=normal device-name=acpi-1 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false icamerasrc num-buffers=-1 num-vc=8 scene-mode=normal device-name=acpi-2 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false icamerasrc num-buffers=-1 num-vc=8 scene-mode=normal device-name=acpi-3 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false icamerasrc num-buffers=-1 num-vc=8 scene-mode=normal device-name=acpi-4 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false icamerasrc num-buffers=-1 num-vc=8 scene-mode=normal device-name=acpi-5 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false icamerasrc num-buffers=-1 num-vc=8 scene-mode=normal device-name=acpi-6 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false icamerasrc num-buffers=-1 num-vc=8 scene-mode=normal device-name=acpi-7 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false icamerasrc num-buffers=-1 num-vc=8 scene-mode=normal device-name=acpi-8 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false |

>**Note:**
> command for x4 case above is for 4 cameras on single MAX96724 deserializer `DES0`. For 4 cameras distributed across two MAX9296 deserializers, use `acpi-1`,`acpi-2`,`acpi-5`,`acpi-6`.

---
## Streaming Result

| Number of Streams | IO Mode  | ipu6ep|ipu6epmtl|ipu75xa|ipu8|
|:----------------:|:--------:|:----:|:-------:|:-----:|:--:|
| x1               | MMAP     |✅|✅|✅|✅|
| x2               | MMAP     |✅|✅|✅|✅|
| x4               | MMAP     |✅|✅|✅|✅|
| x6               | MMAP     |❌|❌|✅|✅|
| x8               | MMAP     |❌|✅|✅|✅|
| x1               | DMA MODE |✅|✅|✅|✅|
| x2               | DMA MODE |✅|✅|✅|✅|
| x4               | DMA MODE |✅|✅|✅|✅|
| x6               | DMA MODE |❌|❌|✅|✅|
| x8               | DMA MODE |❌|✅|✅|✅|

> **Note:** Ensure that the system supports the specified number of streams before testing.

### Highest Bandwidth Configuration

The highest-bandwidth configurations tested are listed below.

  1. DPHY 4-lane per MIPI Port
     - 4x 1920x1536 @ 30fps (default)
     - 3x 1920x1536 @ 60fps

  2. DPHY 2-lane per MIPI Port
     - 2x 1920x1536 @ 30fps (default)

  3. CPHY 2-trio per MIPI Port
     - 4x 1920x1536 @ 30fps (default)
     - 3x 1920x1536 @ 60fps

---
[↑ Back to Top](#description)