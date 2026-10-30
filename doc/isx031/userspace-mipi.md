## Description

This document details the configuration settings for the ISX031 MIPI CSI-2 sensor, providing essential information for system integration. The table below presents the key parameters and their respective values used during system setup and validation.

## Table of Contents

- [ACPI Setup - BIOS Configuration](#acpi-setup---bios-configuration)
  - [Disable C States](#disable-c-states)
  - [BIOS Settings for IPU6EP](#bios-settings-for-ipu6ep)
  - [BIOS Settings for IPU6EPMTL](#bios-settings-for-ipu6epmtl)
  - [BIOS Settings for IPU75XA](#bios-settings-for-ipu75xa)
  - [BIOS Settings for IPU8](#bios-settings-for-ipu8)
- [ACPI Setup - ASL Configuration](#acpi-setup---asl-configuration)
  - [ASL Configuration for IPU6EPMTL](#asl-configuration-for-ipu6epmtl)
  - [ASL Configuration for IPU75XA](#asl-configuration-for-ipu75xa)
  - [ASL Configuration for IPU8](#asl-configuration-for-ipu8)
- [Libcamhal Configuration File Setup (BIOS-Configured Systems)](#libcamhal-configuration-file-setup-bios-configured-systems)
  - [Libcamhal Config for IPU6EP](#libcamhal-config-for-ipu6ep)
  - [Libcamhal Config for IPU6EPMTL](#libcamhal-config-for-ipu6epmtl)
  - [Libcamhal Config for IPU75XA](#libcamhal-config-for-ipu75xa)
  - [Libcamhal Config for IPU8](#libcamhal-config-for-ipu8)
- [Libcamhal Configuration File Setup (ASL-Configured Systems)](#libcamhal-configuration-file-setup-asl-configured-systems)
- [Auto Media-Ctl Routing Setup (ASL Configured Systems)](#auto-media-ctl-routing-setup-asl-configured-systems)
- [Sensor Verification](#sensor-verification)
- [Supported Configurations](#supported-configurations)
- [Stream Verification](#stream-verification)
- [Environment Setup](#environment-setup)
- [Stream with GStreamer icamerasrc](#stream-with-gstreamer-icamerasrc)
  - [Device Name Selection](#device-name-selection)
  - [Frame Buffer Memory Type (IO Mode) Selection](#frame-buffer-memory-type-io-mode-selection)
  - [Sensor Resolution Selection](#sensor-resolution-selection)
  - [Sensor Format Selection](#sensor-format-selection)
  - [Number of Stream (Single Stream / Multi Stream) Selection](#number-of-stream-single-stream--multi-stream-selection)
- [Streaming Result](#streaming-result)
  - [Known Limitation](#known-limitation)

## ACPI Setup - BIOS Configuration

> **Note:** No External Clock required.

### Disable C States

Config path: `Intel Advanced Menu`->`Power & Performance`->`CPU - Power Management Control`

|                            | Options              |
|---                         |---                   |
| C states                   | Disabled             |

> **Note:** : This option is only applicable for IPU6EP platforms (ADL, TWL, ASL and RPL).

---
### BIOS Settings for IPU6EP

<details>
<summary> 2x ISX031 </summary>

>**BIOS Control Logic Option 1 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Control Logic Option 1` -> **Enabled**

>**BIOS Control Logic Option 2 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Control Logic Option 2` -> **Enabled**

>**BIOS Camera Option 1 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Camera Option 1` -> **Enabled**

>**BIOS Camera Option 2 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Camera Option 2` -> **Enabled**

|                            | Control Logic 1      | Control Logic 2      |
|---                         |---                   |---                   |
| Control Logic Type         | Discrete             | Discrete             |
| CRD Version                | CRD-D                | CRD-D                |
| Input Clock                | 19.2MHz              | 19.2MHz              |
| PCH Clock                  | IMGCLKOUT_0          | IMGCLKOUT_1          |
| Number of GPIOs            | 1                    | 1                    |
| GPIO 0                     |                      |                      |
| Group Pad Number           | 5                    | 15                   |
| Group Number               | F                    | E                    |
| Function                   | RESET                | RESET                |
| Active Value               | 1                    | 1                    |
| Initial Value              | 0                    | 0                    |

|                            | Camera1 Link options | Camera2 Link Options |
|---                         |---                   | ---                  |
| Sensor Model               | User Custom          | User Custom          |
| Custom HID                 | INTC113C             | INTC113C             |
| Lanes Clock division       | 4 4 2 2              | 4 4 2 2              |
| CRD Version                | CRD-D                | CRD-D                |
| GPIO control               | Control Logic 1      | Control Logic 2      |
| Camera position            | Front                | Back                 |
| Flash Support              | Disabled             | Disabled             |
| Privacy LED                | Driver default       | Driver default       |
| Rotation                   | 0                    | 0                    |
| PPR Value                  | 0                    | 0                    |
| PPR Unit                   | 0                    | 0                    |
| Camera module name         | _                    | _                    |
| MIPI port                  | 1                    | 2                    |
| LaneUsed                   | x4                   | x4                   |
| PortSpeed                  | 2                    | 2                    |
| MCLK                       | 19200000             | 19200000             |
| EEPROM Type                | ROM_NONE             | ROM_NONE             |
| VCM Type                   | VCM_NONE             | VCM_NONE             |
| Number of I2C Components   | 1                    | 1                    |
| I2C Channel                | I2C1                 | I2C5                 |
| Device 0                   |                      |                      |
| I2C Address                | 1A                   | 1A                   |
| Device Type                | Sensor               | Sensor               |
| Flash Driver Selection     | Disabled             | Disabled             |

</details>
<p align="right">(<a href="#libcamhal-config-for-ipu6ep">Go to Libcamhal Config</a>)</p>

---
### BIOS Settings for IPU6EPMTL

<details>
<summary> 2x ISX031 </summary>

>**BIOS Control Logic Option 1 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Control Logic Option 1` -> **Enabled**

>**BIOS Control Logic Option 2 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Control Logic Option 2` -> **Enabled**

>**BIOS Camera Option 1 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Camera Option 1` -> **Enabled**

>**BIOS Camera Option 2 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Camera Option 2` -> **Enabled**

|                            | Control Logic 1      | Control Logic 2      |
|---                         |---                   |---                   |
| Control Logic Type         | Discrete             | Discrete             |
| CRD Version                | CRD-D                | CRD-D                |
| Input Clock                | 19.2MHz              | 19.2MHz              |
| PCH Clock                  | IMGCLKOUT_0          | IMGCLKOUT_1          |
| Number of GPIOs            | 1                    | 1                    |
| GPIO 0                     |                      |                      |
| Group Pad Number           | 23                   | 0                    |
| Group Number               | D_E_F_V              | A_B_H_S              |
| Com Number                 | COM0                 | COM3                 |
| Function                   | RESET                | RESET                |
| Active Value               | 1                    | 1                    |
| Initial Value              | 0                    | 0                    |

|                            | Camera1 Link options | Camera2 Link Options |
|---                         |---                   | ---                  |
| Sensor Model               | User Custom          | User Custom          |
| Custom HID                 | INTC113C             | INTC113C             |
| Lanes Clock division       | 4 4 2 2              | 4 4 2 2              |
| CRD Version                | CRD-D                | CRD-D                |
| GPIO control               | Control Logic 1      | Control Logic 2      |
| Camera position            | Front                | Back                 |
| Flash Support              | Disabled             | Disabled             |
| Privacy LED                | Driver default       | Driver default       |
| Rotation                   | 0                    | 0                    |
| Voltage Rail               |                      | 3 voltage rail       |
| PPR Value                  | 0                    | 0                    |
| PPR Unit                   | 0                    | 0                    |
| Camera module name         | _                    | _                    |
| MIPI port                  | 0                    | 4                    |
| LaneUsed                   | x4                   | x4                   |
| MCLK                       | 19200000             | 19200000             |
| EEPROM Type                | ROM_NONE             | ROM_NONE             |
| VCM Type                   | VCM_NONE             | VCM_NONE             |
| Number of I2C Components   | 1                    | 1                    |
| I2C Channel                | I2C1                 | I2C0                 |
| Device 0                   |                      |                      |
| I2C Address                | 1A                   | 1A                   |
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
<summary> 2x ISX031 </summary>

>**BIOS Control Logic Option 1 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Control Logic Option 1` -> **Enabled**

>**BIOS Control Logic Option 2 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Control Logic Option 2` -> **Enabled**

>**BIOS Camera Option 1 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Camera Option 1` -> **Enabled**

>**BIOS Camera Option 2 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Camera Option 2` -> **Enabled**

|                            | Control Logic 1      | Control Logic 2      |
|---                         |---                   |---                   |
| Control Logic Type         | Discrete             | Discrete             |
| CRD Version                | CRD-D                | CRD-D                |
| Input Clock                | 19.2MHz              | 19.2MHz              |
| PCH Clock                  | IMGCLKOUT_0          | IMGCLKOUT_1          |
| Number of GPIOs            | 1                    | 1                    |
| GPIO Pin 0                 |                      |                      |
| Group Pad Number           | 10                   | 1                    |
| Group Number               | C_D_E_H              | C_D_E_H              |
| Com Number                 | COM1                 | COM1                 |
| Function                   | RESET                | RESET                |
| Active Value               | 1                    | 1                    |
| Initial Value              | 0                    | 0                    |

|                            | Camera1 Link options | Camera2 Link Options |
|---                         |---                   | ---                  |
| Sensor Model               | Custom Display Bridge| Custom Display Bridge|
| Audio HID                  | _                    | _                    |
| Custom HID                 | INTC113C             | INTC113C             |
| Lanes Clock division       | 4 4 2 2              | 4 4 2 2              |
| CRD Version                | CRD-D                | CRD-D                |
| GPIO control               | Control Logic 1      | Control Logic 2      |
| Camera position            | Front                | Back                 |
| Flash Support              | Disabled             | Disabled             |
| Privacy LED                | Driver default       | Driver default       |
| Rotation                   | 0                    | 0                    |
| Voltage Rail               |                      | 3 voltage rail       |
| PhyConfiguration           | DPHY                 | DPHY                 |
| PPR Value                  | 0                    | 0                    |
| PPR Unit                   | 0                    | 0                    |
| Camera module name         | _                    | _                    |
| MIPI port                  | 0                    | 2                    |
| LaneUsed                   | x4                   | x2                   |
| MCLK                       | 19200000             | 19200000             |
| EEPROM Type                | ROM_NONE             | ROM_NONE             |
| VCM Type                   | VCM_NONE             | VCM_NONE             |
| Number of I2C Components   | 1                    | 1                    |
| I2C Channel                | I2C1                 | I2C2                 |
| Device 0                   |                      |                      |
| I2C Address                | 1A                   | 1A                   |
| Device Type                | Sensor               | Sensor               |
| Customize Device ID List   |                      |                      |
| Customize Device ID Number | 17                   | 17                   |
| Customize Device ID Number | 18                   | 18                   |
| Customize Device ID Number | 19                   | 19                   |
| Flash Driver Selection     | Disabled             | Disabled             |

</details>
<p align="right">(<a href="#libcamhal-config-for-ipu75xa">Go to Libcamhal Config</a>)</p>

---
### BIOS Settings for IPU8

<details>
<summary> 2x ISX031 </summary>

>**BIOS Control Logic Option 1 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Control Logic Option 1` -> **Enabled**

>**BIOS Control Logic Option 2 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Control Logic Option 2` -> **Enabled**

>**BIOS Camera Option 1 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Camera Option 1` -> **Enabled**

>**BIOS Camera Option 2 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Camera Option 2` -> **Enabled**

**Note:** For CRD2, we need to use a Samtec cable to connect the second MIPI camera.

|                            | Control Logic 1      | Control Logic 2      |
|---                         |---                   |---                   |
| Control Logic Type         | Discrete             | Discrete             |
| CRD Version                | CRD-D                | CRD-D                |
| Input Clock                | 19.2MHz              | 19.2MHz              |
| PCH Clock                  | IMGCLKOUT_0          | IMGCLKOUT_1          |
| Number of GPIOs            | 1                    | 1                    |
| GPIO Pin 0                 |                      |                      |
| Group Pad Number           | 10                   | 1                    |
| Group Number               | C_E_V                | C_E_V                |
| Com Number                 | COM1                 | COM1                 |
| Function                   | RESET                | RESET                |
| Active Value               | 1                    | 1                    |
| Initial Value              | 0                    | 0                    |

|                            | Camera1 Link options | Camera2 Link options |
|---                         |---                   |---                   |
| Sensor Model               | Custom Display Bridge| Custom Display Bridge|
| Audio HID                  | _                    | _                    |
| Custom HID                 | INTC113C             | INTC113C             |
| Lanes Clock division       | 4 4 2 2              | 4 4 2 2              |
| CRD Version                | CRD-D                | CRD-D                |
| GPIO control               | Control Logic 1      | Control Logic 2      |
| Camera position            | Front                | Back                 |
| Flash Support              | Disabled             | Disabled             |
| Privacy LED                | Driver default       | Driver default       |
| Rotation                   | 0                    | 0                    |
| Voltage Rail               |                      | 3 voltage rail       |
| PPR Value                  | 0                    | 0                    |
| PPR Unit                   | 0                    | 0                    |
| PhyConfiguration           | DPHY                 | DPHY                 |
| LaneConfiguration          | 0                    | 0                    |
| Camera module name         | _                    | _                    |
| MIPI port                  | 0                    | 2                    |
| LaneUsed                   | x4                   | x2                   |
| MCLK                       | 19200000             | 19200000             |
| EEPROM Type                | ROM_NONE             | ROM_NONE             |
| VCM Type                   | VCM_NONE             | VCM_NONE             |
| Number of I2C Components   | 1                    | 1                    |
| I2C Channel                | I2C1                 | I2C0                 |
| Device 0                   |                      |                      |
| I2C Address                | 1A                   | 1A                   |
| Device Type                | Sensor               | Sensor               |
| Customize Device ID List   |                      |                      |
| Customize Device ID Number | 17                   | 17                   |
| Customize Device ID Number | 18                   | 18                   |
| Customize Device ID Number | 19                   | 19                   |
| Flash Driver Selection     | Disabled             | Disabled             |

> **Note:** CPHY-DPHY adapter board required only if connecting a DPHY sensor to CPHY MIPI Adapter.

DPHY sensor must be connecting to the front side of adapter.

![adapter](../images/cphy-dphy-adapter-front.png)

Connect the rear side of adapter to CPHY MIPI Adapter.

![adapter](../images/cphy-dphy-adapter-rear.png)

</details>
<p align="right">(<a href="#libcamhal-config-for-ipu8">Go to Libcamhal Config</a>)</p>

---
## ACPI Setup - ASL Configuration

<h3>IMPORTANT: Turn off the BIOS setting to use the ASL method.</h3>

>**BIOS Camera Option 1 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Camera Option 1` -> **Disabled**

>**BIOS Camera Option 2 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Camera Option 2` -> **Disabled**

To compile ASL and load an SSDT overlay image, refer to [acpi/kernelspace.md](../acpi/kernelspace.md#compile-and-load).

---
### ASL Configuration for IPU6EPMTL

>**ASL:** [mipi_isx031.asl](../../acpi/ipu6/mipi_isx031.asl)

  <p align="right">(<a href="#sensor-verification">Go to Sensor Verification</a>)</p>

---
### ASL Configuration for IPU75XA

>**ASL:** [mipi_isx031.asl](../../acpi/ipu7/mipi_isx031.asl)

  <p align="right">(<a href="#sensor-verification">Go to Sensor Verification</a>)</p>

---
### ASL Configuration for IPU8

>**ASL:** [mipi_isx031.asl](../../acpi/ipu8/mipi_isx031.asl)

  <p align="right">(<a href="#sensor-verification">Go to Sensor Verification</a>)</p>

---
## Libcamhal Configuration File Setup (BIOS-Configured Systems)

>**Note:** Only follow this section when using BIOS to configure the setup.

#### Libcamhal Config for IPU6EP

> Pre-requisite: The BIOS is configured according to [BIOS configuration for IPU6EP](#bios-settings-for-ipu6ep)

Replace target system with recommended [ipu6ep](../../config/isx031/ipu6ep) setting

> **Note:** Add config below only if using 2x ISX031 MIPI sensors.

    sudo cp -r ../../config/isx031/ipu6ep /etc/camera
    sudo sed -i '/availableSensors/c\        <availableSensors value="isx031-a-1,isx031-b-2"/>' /etc/camera/ipu6ep/libcamhal_profile.xml

---
#### Libcamhal Config for IPU6EPMTL

> Pre-requisite: The BIOS is configured according to [BIOS configuration for IPU6EPMTL](#bios-settings-for-ipu6epmtl)

Replace target system with recommended [ipu6epmtl](../../config/isx031/ipu6epmtl) setting

> **Note:** Add config below only if using 2x ISX031 MIPI sensors.

    sudo cp -r ../../config/isx031/ipu6epmtl /etc/camera
    sudo sed -i '/availableSensors/c\        <availableSensors value="isx031-a-0,isx031-b-4"/> ' /etc/camera/ipu6epmtl/libcamhal_profile.xml

 <p align="right">(<a href="#sensor-verification">Go to Sensor Verification</a>)</p>
 <p align="right">(<a href="#stream-verification">Go to Stream Verification</a>)</p>

---
#### Libcamhal Config for IPU75XA

> Pre-requisite: The BIOS is configured according to [BIOS configuration for IPU75XA](#bios-settings-for-ipu75xa)

Replace target system with recommended [ipu75xa](../../config/isx031/ipu75xa) setting

> **Note:** Add config below only if using 2x ISX031 MIPI sensors.

    sudo cp -r ../../config/isx031/ipu75xa /etc/camera
    sudo sed -i '/availableSensors/c\        "availableSensors": ["isx031-a-0","isx031-b-2"],' /etc/camera/ipu75xa/libcamhal_configs.json

 <p align="right">(<a href="#sensor-verification">Go to Sensor Verification</a>)</p>
 <p align="right">(<a href="#stream-verification">Go to Stream Verification</a>)</p>

---
#### Libcamhal Config for IPU8

> Pre-requisite: The BIOS is configured according to [BIOS configuration for IPU8](#bios-settings-for-ipu8)

Replace target system with recommended [ipu8](../../config/isx031/ipu8) setting

> **Note:** Add config below only if using 2x ISX031 MIPI sensors.

    sudo cp -r ../../config/isx031/ipu8 /etc/camera

 <p align="right">(<a href="#sensor-verification">Go to Sensor Verification</a>)</p>
 <p align="right">(<a href="#stream-verification">Go to Stream Verification</a>)</p>

---
## Libcamhal Configuration File Setup (ASL-Configured Systems)

For ASL-configured systems, refer to [acpi/userspace-mipi.md](../acpi/userspace-mipi.md#new-libcamhal-configuration-files) for the libcamhal configuration file setup.

Install ipu-camera-hal based on the IPU version of your system. Follow [steps](../../README.md#intel-ipu-camera-software-stack) in README.md.

<p align="right">(<a href="#sensor-verification">Go to Sensor Verification</a>)</p>

---
## Auto Media-Ctl Routing Setup (ASL Configured Systems)

Please refer to [How to use mc-setup.sh](../acpi/userspace-mipi.md#how-to-use-mc-setupsh)

---
## Sensor Verification

After completing the setup, verify that the sensor is probed and registered with the V4L2 framework:

    media-ctl -p

The output is similar for BIOS- and ASL-configured systems, as shown below.
![media-ctl output](img-entity-isx031-mipi.png)

---
## Supported Configurations

| Format | Resolution | Frame Rate |
|---|---|---|
| UYVY8_1X16 | 1920x1536 | 60, 30 |
|            | 1920x1440 | 30 |
|            | 1920x1080 | 60, 30 |
|            | 1280x960  | 30 |
|            | 1280x720  | 30 |

>**Note**: \
`isx031-a` and `isx031-b` in icamerasrc `device-name` only supports 1920x1080. \
>`acpi-a` and `acpi-b` in icamerasrc `device-name` supports all the listed resolutions.\

60 fps is NOT supported on certain hardware configurations. Check [known limitation](#known-limitation) for more details.

The default configuration after a cold reboot is 1920x1536 at 30 fps.

---
## Stream Verification

When using BIOS configuration, follow the sections below:
- [Environment Setup](#environment-setup)
- [Stream with GStreamer icamerasrc](#stream-with-gstreamer-icamerasrc)

When using ASL configuration, follow the sections in [../acpi/userspace-mipi.md](../acpi/userspace-mipi.md):
- [Construct Pipeline](../acpi/userspace-mipi.md#construct-pipeline)
- [Stream Verification for ASL](../acpi/userspace-mipi.md#stream-verification)

---
## Environment Setup

Export environment variables below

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

For IPU6EP and IPU6EPMTL only, configure the `isys_freq` value

    sudo bash -c 'echo "options intel-ipu6 isys_freq_override=475" >> /etc/modprobe.d/ipu.conf'

---
## Stream with GStreamer icamerasrc

> For ASL-configured systems, configure the pipeline using `mc-setup.sh` and reuse these GStreamer commands by setting `device-name` to one of `acpi-a` or `acpi-b`. For details, refer to [acpi/userspace-mipi.md](../acpi/userspace-mipi.md#sample-command-for-2d-yuv-mipi-sensor)

#### Device Name Selection

| MIPI Port | Command Pipeline |
|---|---|
| CRD1 | gst-launch-1.0 icamerasrc num-buffers=-1 scene-mode=normal device-name=acpi-a printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false |
| CRD2 | gst-launch-1.0 icamerasrc num-buffers=-1 scene-mode=normal device-name=acpi-b printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false |

> **Attention:** All commands in this section use ASL device names, i.e. `acpi-a` and `acpi-b`. On BIOS-configured systems, use only 1920x1080 example, and replace all `acpi-a` and `acpi-b` with `isx031-a` and `isx031-b`.

**Note**: Refer to icamerasrc device-name property for more sensor details.

---
#### Frame Buffer Memory Type (IO Mode) Selection

| IO Mode | Command Pipeline |
|---|---|
| MMAP | gst-launch-1.0 icamerasrc num-buffers=-1 scene-mode=normal device-name=acpi-a printfps=true io-mode=mmap ! 'video/x-raw,format=UYVY,width=1920,height=1080' ! glimagesink sync=false |
| DMA MODE | gst-launch-1.0 icamerasrc num-buffers=-1 scene-mode=normal device-name=acpi-a printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1080' ! glimagesink sync=false |

**Note**: Refer to icamerasrc io-mode property for more sensor details.

---
#### Sensor Resolution Selection

| Resolution | Command Pipeline |
|---|---|
| 1920x1536 | gst-launch-1.0 icamerasrc num-buffers=-1 scene-mode=normal device-name=acpi-a printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1536' ! glimagesink sync=false |
| 1920x1440 | gst-launch-1.0 icamerasrc num-buffers=-1 scene-mode=normal device-name=acpi-a printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1440' ! glimagesink sync=false |
| 1920x1080 | gst-launch-1.0 icamerasrc num-buffers=-1 scene-mode=normal device-name=acpi-a printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1080' ! glimagesink sync=false |
| 1280x960 | gst-launch-1.0 icamerasrc num-buffers=-1 scene-mode=normal device-name=acpi-a printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1280,height=960' ! glimagesink sync=false |
| 1280x720 | gst-launch-1.0 icamerasrc num-buffers=-1 scene-mode=normal device-name=acpi-a printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1280,height=720' ! glimagesink sync=false |

>**Note**: `isx031-a` and `isx031-b` in icamerasrc `device-name` only supports 1920x1080. \
`acpi-a` and `acpi-b` in icamerasrc `device-name` supports all the listed resolutions.

> Refer to [Supported Configurations](#supported-configurations) for more details.

<p align="right">(<a href="#supported-configurations">Back to Supported Configurations</a>)</p>

---
#### Sensor Format Selection

| Format | Command Pipeline |
|---|---|
| UYVY | gst-launch-1.0 icamerasrc num-buffers=-1 scene-mode=normal device-name=acpi-a printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1080' ! glimagesink sync=false |

<p align="right">(<a href="#supported-configurations">Back to Supported Configurations</a>)</p>

---
#### Number of Stream (Single Stream / Multi Stream) Selection

| Number of Stream | Command Pipeline |
|---|---|
| x1 | gst-launch-1.0 icamerasrc num-buffers=-1 scene-mode=normal device-name=acpi-a printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1080' ! glimagesink sync=false |
| x2 | gst-launch-1.0 icamerasrc num-buffers=-1 scene-mode=normal device-name=acpi-a printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1080' ! glimagesink sync=false icamerasrc num-buffers=-1 scene-mode=normal device-name=acpi-b printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=UYVY,width=1920,height=1080' ! glimagesink sync=false |

---
## Streaming Result

| Number of Streams | IO Mode  | ipu6ep|ipu6epmtl|ipu75xa|ipu8|
|:----------------:|:--------:|:----:|:-------:|:-----:|:--:|
| x1               | MMAP     |✅|✅|✅|✅|
| x1               | DMA MODE |✅|✅|✅|✅|
| x2               | MMAP     |✅|✅|✅|✅|
| x2               | DMA MODE |✅|✅|✅|✅|

### Known Limitation

The known limitations are listed below.

  1. The following configurations are NOT supported on a two-lane D-PHY MIPI port:
      - 1920x1536 @ 60fps
      - 1920x1080 @ 60fps

---
[↑ Back to Top](#description)
