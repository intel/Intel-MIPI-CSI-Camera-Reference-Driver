## Description

This document details the configuration settings for the AR0234 GMSL sensor, providing essential information for system integration. The table below presents the key parameters and their respective values used during system setup and validation.

## Table of Contents

- [Hardware Connection](#hardware-connection)
  - [MAX9296 AIC (REV B) Connection](#max9296-aic-rev-b-connection)
  - [MAX96724 AIC (C-PHY) (REV A) Connection](#max96724-aic-c-phy-rev-a-connection)
  - [MAX96724 AIC (C-PHY) (REV B) Connection](#max96724-aic-c-phy-rev-b-connection)
  - [MAX96724 AIC (D-PHY) (REV B) Connection](#max96724-aic-d-phy-rev-b-connection)
  - [MAX96724 AIC (C-PHY to D-PHY Adapter) (REV B) Connection](#max96724-aic-c-phy-to-d-phy-adapter-rev-b-connection)
- [ACPI Setup - BIOS Configuration](#acpi-setup---bios-configuration)
  - [BIOS Settings for IPU6EPMTL](#bios-settings-for-ipu6epmtl)
- [ACPI Setup - ASL Configuration](#acpi-setup---asl-configuration)
  - [ASL Configuration for IPU6EPMTL](#asl-configuration-for-ipu6epmtl)
  - [ASL Configuration for IPU75XA](#asl-configuration-for-ipu75xa)
  - [ASL Configuration for IPU8](#asl-configuration-for-ipu8)
- [Libcamhal Configuration File Setup](#libcamhal-configuration-file-setup)
  - [Libcamhal Config for IPU6EPMTL](#libcamhal-config-for-ipu6epmtl)
  - [Libcamhal Config for IPU75XA](#libcamhal-config-for-ipu75xa)
  - [Libcamhal Config for IPU8](#libcamhal-config-for-ipu8)
- [Libcamhal Tuning File Setup](#libcamhal-tuning-file-setup)
  - [Libcamhal Tuning for IPU6EPMTL](#libcamhal-tuning-for-ipu6epmtl)
  - [Libcamhal Tuning for IPU75XA](#libcamhal-tuning-for-ipu75xa)
  - [Libcamhal Tuning for IPU8](#libcamhal-tuning-for-ipu8)
- [Auto Media-Ctl Routing Setup (ASL Configured Systems)](#auto-media-ctl-routing-setup-asl-configured-systems)
  - [mc-setup.sh for IPU6EPMTL](#mc-setupsh-for-ipu6epmtl)
  - [mc-setup.sh for IPU75XA / IPU8](#mc-setupsh-for-ipu75xa--ipu8)
- [Sensor Verification](#sensor-verification)
- [Stream Verification](#stream-verification)
  - [Environment Setup](#environment-setup)
  - [Stream with GStreamer icamerasrc](#stream-with-gstreamer-icamerasrc)
    - [Device Name Selection](#device-name-selection)
    - [Frame Buffer Memory Type (IO Mode) Selection](#frame-buffer-memory-type-io-mode-selection)
    - [Sensor Resolution and FPS Selection](#sensor-resolution-and-fps-selection)
    - [Sensor Format Selection](#sensor-format-selection)
    - [Multi-Stream Selection](#multi-stream-selection)
      - [Multiprocessing Multi-Stream](#multiprocessing-multi-stream)
      - [Multithreading Multi-Stream](#multithreading-multi-stream)
- [Streaming Result](#streaming-result)
  - [Highest Bandwidth Configuration](#highest-bandwidth-configuration)

## Hardware Connection

This section describes the physical AIC (Add-In Card) hardware setup, including link port layout and jumper configurations for MIPI PHY selection.

### MAX9296 AIC (REV B) Connection

> [!NOTE]
> Samtec cables and an external power supply are required to connect the MAX9296 AIC to the baseboard.

![link-port](../images/max9296-fabb-dphy.png)

### MAX96724 AIC (C-PHY) (REV A) Connection

> [!NOTE]
> The MAX96724 AIC (REV A) supports only C-PHY connections, selectable via the J14 jumper highlighted in the image below.

![link-port](../images/max96724-faba-cphy.png)

### MAX96724 AIC (C-PHY) (REV B) Connection

> [!NOTE]
> The MAX96724 AIC (REV B) supports both C-PHY and D-PHY connections, selectable via the J14 jumper.

The image below shows the C-PHY setup.

![link-port](../images/max96724-fabb-cphy.png)

### MAX96724 AIC (D-PHY) (REV B) Connection

> [!NOTE]
> Ensure the J14 jumper pins are oriented toward the D-PHY connector, as shown in the image below.

The image below shows the D-PHY setup.

![link-port](../images/max96724-fabb-dphy.png)

### MAX96724 AIC (C-PHY to D-PHY Adapter) (REV B) Connection

The image below shows the C-PHY to D-PHY adapter setup.

![link-port](../images/max96724-fabb-cphy-dphy.png)

The following sections show the BIOS settings for each platform. Configure the BIOS for the platform in use.

> [!NOTE]
> If you want to configure ACPI using ASL, please refer to the [ASL configuration](#acpi-setup---asl-configuration) section below.

---
## ACPI Setup - BIOS Configuration

> [!IMPORTANT]
> Turn on the BIOS setting to use the BIOS method.

Using the BIOS configuration exercises the [ipu-acpi](../../drivers/media/platform/intel/) and [max9x](../../drivers/media/i2c/max9x/) drivers.

### BIOS Settings for IPU6EPMTL

<details>
<summary>MAX9296 DPHY + 2x AR0234</summary>
<p align="left">(<a href="#max9296-aic-rev-b-connection">Back to Hardware Setup</a>)</p>

>**BIOS Camera Option 1 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Camera Option 1` -> **Enabled**

|                            | Camera1 Link options |
|---                         |---                   |
| Sensor Model               | User Custom          |
| Custom HID                 | INTC0234             |
| Lanes Clock division       | 4 4 2 2              |
| CRD Version                | CRD-D                |
| GPIO control               | No Control Logic     |
| Camera position            | Front                |
| Flash Support              | Driver default       |
| Privacy LED                | Driver default       |
| Rotation                   | 90                   |
| PPR Value                  | 2                    |
| PPR Unit                   | 2                    |
| Camera module name         | _                    |
| MIPI port                  | 0                    |
| LaneUsed                   | x2                   |
| MCLK                       | 19200000             |
| EEPROM Type                | ROM_NONE             |
| VCM Type                   | VCM_NONE             |
| Number of I2C Components   | 3                    |
| I2C Channel                | I2C1                 |
| Device 0                   |                      |
| I2C Address                | 48                   |
| Device Type                | Sensor               |
| Device 1                   |                      |
| I2C Address                | 44                   |
| Device Type                | Sensor               |
| Device 2                   |                      |
| I2C Address                | 50                   |
| Device Type                | Sensor               |
| Customize Device ID List   |                      |
| Customize Device ID Number | 17                   |
| Customize Device ID Number | 18                   |
| Customize Device ID Number | 19                   |
| Flash Driver Selection     | Disabled             |

</details>

---
## ACPI Setup - ASL Configuration

> [!IMPORTANT]
> Turn off the BIOS setting to use the ASL method.

>**BIOS Camera Option 1 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Camera Option 1` -> **Disabled**

>**BIOS Camera Option 2 Path:**\
 `Intel Advanced Menu`->`System Agent (SA) Configuration`->`MIPI Camera Configuration` -> `Camera Option 2` -> **Disabled**

Using the ASL configuration exercises the [maxim-serdes](../../drivers/media/i2c/maxim-serdes/) drivers.

To compile the ASL and load an SSDT overlay image, refer to [Compile ASL source file and load SSDT initramfs](../acpi/kernelspace.md#compile-asl-source-file-and-load-ssdt-initramfs).

To unload an SSDT overlay image, refer to [Unload SSDT initramfs](../acpi/kernelspace.md#unload-ssdt-initramfs).

### ASL Configuration for IPU6EPMTL

<details open>
<summary> MAX9296 DPHY + 4x D3 AR0234 GMSL sensors use case </summary>
<p align="left">(<a href="#max9296-aic-rev-b-connection">Back to Hardware Setup</a>)</p>

>**ASL:** [max9296_d3_ar0234.asl](../../acpi/ipu6/max9296_d3_ar0234.asl)

</details>

<details>
<summary> MAX96724 DPHY + 8x D3 AR0234 GMSL sensors use case </summary>
<p align="left">(<a href="#max96724-aic-d-phy-rev-b-connection">Back to Hardware Setup</a>)</p>

>**ASL:** [max96724_dphy_d3_ar0234.asl](../../acpi/ipu6/max96724_dphy_d3_ar0234.asl)

</details>

### ASL Configuration for IPU75XA

<details open>
<summary> MAX96724 CPHY + 8x D3 AR0234 GMSL sensors use case </summary>
<p align="left">(<a href="#max96724-aic-c-phy-rev-b-connection">Back to Hardware Setup</a>)</p>

>**ASL:** [max96724_d3_ar0234.asl](../../acpi/ipu7/max96724_d3_ar0234.asl)

</details>

### ASL Configuration for IPU8

<details open>
<summary> MAX96724 CPHY + 8x D3 AR0234 GMSL sensors use case </summary>
<p align="left">(<a href="#max96724-aic-c-phy-rev-b-connection">Back to Hardware Setup</a>)</p>

>**ASL:** [max96724_d3_ar0234.asl](../../acpi/ipu8/max96724_d3_ar0234.asl)

</details>

---
## Libcamhal Configuration File Setup

Prerequisite: Clear the cached GStreamer plugin registry to rescan new environment below.

    rm -f /root/.cache/gstreamer-1.0/registry.*.bin

### Libcamhal Config for IPU6EPMTL

    export CAMERA_CFG_PATH=<repo_path>/drivers.camera.scaling.sensor/config/ar0234/ipu6epmtl/

### Libcamhal Config for IPU75XA

    export CAMERA_CFG_PATH=<repo_path>/drivers.camera.scaling.sensor/config/ar0234/ipu75xa/

### Libcamhal Config for IPU8

    export CAMERA_CFG_PATH=<repo_path>/drivers.camera.scaling.sensor/config/ar0234/ipu8/

---
## Libcamhal Tuning File Setup

RAW sensor required respective tuning configuration files below for streaming:

1. Arithmetic Image Quality Binary (AIQB)
2. Graph Setting Configuration (GCSS)

### Libcamhal Tuning for IPU6EPMTL

1. Download [AR0234_TGL_10bits.aiqb](https://github.com/intel/ipu6-camera-hal/blob/iotg_ipu6/config/linux/ipu6epmtl/AR0234_TGL_10bits.aiqb)
2. Download [graph_settings_ar0234.xml](https://github.com/intel/ipu6-camera-hal/blob/iotg_ipu6/config/linux/ipu6epmtl/gcss/graph_settings_ar0234.xml)
3. Copy the files into target system:

    ```
    sudo cp AR0234_TGL_10bits.aiqb <repo_path>/drivers.camera.scaling.sensor/config/ar0234/ipu6epmtl/
    sudo cp graph_settings_ar0234.xml <repo_path>/drivers.camera.scaling.sensor/config/ar0234/ipu6epmtl/gcss
    ```

### Libcamhal Tuning for IPU75XA

The tuning files are available in [ipu75xa](../../config/ar0234/ipu75xa). In the future, this will be hosted at [here](https://github.com/intel/ipu7-camera-hal/tree/main/config/linux/ipu75xa).

### Libcamhal Tuning for IPU8

The tuning files are available in [ipu8](../../config/ar0234/ipu8). In the future, this will be hosted at [here](https://github.com/intel/ipu7-camera-hal/tree/main/config/linux/ipu8).

---
## Auto Media-Ctl Routing Setup (ASL Configured Systems)

#### mc-setup.sh for IPU6EPMTL

    $ ./script/acpi/mc-setup.sh res=1280x960

    Configuration summary:
      DES0 LINK0     Sensor model    ar0234
                    Stream          [single] 1280x960   SGRBG10_1X10  30.000 FPS -->  /dev/video0
      DES0 LINK1     Sensor model    ar0234
                    Stream          [single] 1280x960   SGRBG10_1X10  30.000 FPS -->  /dev/video1
      DES1 LINK0     Sensor model    ar0234
                    Stream          [single] 1280x960   SGRBG10_1X10  30.000 FPS -->  /dev/video32
      DES1 LINK1     Sensor model    ar0234
                    Stream          [single] 1280x960   SGRBG10_1X10  30.000 FPS -->  /dev/video33

> [!NOTE]
> IPU6 only supports AR0234 streaming at 1280x960 (960p) @ 30 FPS.

#### mc-setup.sh for IPU75XA / IPU8

    $ ./script/acpi/mc-setup.sh res=1920x1200

    Configuration summary:
      DES0 LINK0     Sensor model    ar0234
                    Stream          [single] 1920x1200  SGRBG10_1X10  60.000 FPS -->  /dev/video0
      DES0 LINK1     Sensor model    ar0234
                    Stream          [single] 1920x1200  SGRBG10_1X10  60.000 FPS -->  /dev/video1
      DES0 LINK2     Sensor model    ar0234
                    Stream          [single] 1920x1200  SGRBG10_1X10  60.000 FPS -->  /dev/video2
      DES0 LINK3     Sensor model    ar0234
                    Stream          [single] 1920x1200  SGRBG10_1X10  60.000 FPS -->  /dev/video3
      DES1 LINK0     Sensor model    ar0234
                    Stream          [single] 1920x1200  SGRBG10_1X10  60.000 FPS -->  /dev/video16
      DES1 LINK1     Sensor model    ar0234
                    Stream          [single] 1920x1200  SGRBG10_1X10  60.000 FPS -->  /dev/video17
      DES1 LINK2     Sensor model    ar0234
                    Stream          [single] 1920x1200  SGRBG10_1X10  60.000 FPS -->  /dev/video18
      DES1 LINK3     Sensor model    ar0234
                    Stream          [single] 1920x1200  SGRBG10_1X10  60.000 FPS -->  /dev/video19

Learn more on mc-setup.sh at [How to use mc-setup.sh](../acpi/userspace-gmsl.md#how-to-use-mc-setupsh)

---
## Sensor Verification

After completing the setup, verify that the sensor is probed and registered with the V4L2 framework:

    media-ctl -p

When using the BIOS configuration, the output for a single camera should look like the example below.

![media-ctl output](img-entity-ar0234-gmsl.png)

---
## Stream Verification

Follow the sections below to verify streaming:

- [Environment Setup](#environment-setup)
- [Stream with GStreamer icamerasrc](#stream-with-gstreamer-icamerasrc)

For more details on verification setup guide, please refer to [construct-pipeline](../acpi/userspace-gmsl.md#construct-pipeline) & [stream-verification](../acpi/userspace-gmsl.md#stream-verification).

### Environment Setup

For IPU6 only, configure the `isys_freq` value:

    sudo bash -c 'echo "options intel-ipu6 isys_freq_override=475" >> /etc/modprobe.d/ipu.conf'

For IPU6 + 8X AR0234 on MAX96724 DPHY only, configure the `psys_freq` value:

    sudo bash -c 'echo "options intel-ipu6 psys_freq_override=575" >> /etc/modprobe.d/ipu.conf'

Reboot the system to apply the module options, and export the environment variables below before streaming.

> With default PSYS frequency, Streaming 8x AR0234 concurrently will observe low frame rate on all streams.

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

### Stream with GStreamer icamerasrc

> [!IMPORTANT]
> The sample pipelines below default to the IPU75XA/IPU8 resolution and FPS (`width=1920,height=1200,framerate=60/1`). IPU6EPMTL only supports AR0234 at 1280x960 @ 30 FPS, so replace that segment with `width=1280,height=960,framerate=30/1` in every command when targeting IPU6EPMTL.

> [!NOTE]
> PSYS library requires superuser access, please login as root to run the sample commands given below.

#### Device Name Selection

| AIC Link | Supported Device-name | Command Pipeline |
|---|---|---|
| 0/A | ar0234_acpi-1 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=ar0234_acpi-1 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=NV12,width=1920,height=1200,framerate=60/1' ! glimagesink sync=false |
| 1/B | ar0234_acpi-2 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=ar0234_acpi-2 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=NV12,width=1920,height=1200,framerate=60/1' ! glimagesink sync=false |
| 2/C | ar0234_acpi-3 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=ar0234_acpi-3 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=NV12,width=1920,height=1200,framerate=60/1' ! glimagesink sync=false |
| 3/D | ar0234_acpi-4 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=ar0234_acpi-4 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=NV12,width=1920,height=1200,framerate=60/1' ! glimagesink sync=false |
| 0/E | ar0234_acpi-5 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=ar0234_acpi-5 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=NV12,width=1920,height=1200,framerate=60/1' ! glimagesink sync=false |
| 1/F | ar0234_acpi-6 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=ar0234_acpi-6 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=NV12,width=1920,height=1200,framerate=60/1' ! glimagesink sync=false |
| 2/G | ar0234_acpi-7 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=ar0234_acpi-7 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=NV12,width=1920,height=1200,framerate=60/1' ! glimagesink sync=false |
| 3/H | ar0234_acpi-8 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=ar0234_acpi-8 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=NV12,width=1920,height=1200,framerate=60/1' ! glimagesink sync=false |

> [!IMPORTANT]
> If the target is set up using "ACPI Setup - BIOS Configuration", replace the 'device-name' prefix in the sample commands above from 'ar0234_acpi-' to 'ar0234-'. For example, 'ar0234_acpi-1' becomes 'ar0234-1'.

> [!NOTE]
> Link ports E, F, G, and H apply only to the MAX96724 AIC.
>
> Refer to icamerasrc device-name property for more sensor details.

> **Note**: On MAX9296, use `ar0234_acpi-1|2` for `LINK A|B (DES0 LINK A|B)`, `ar0234_acpi-5|6` for `LINK E|F (DES1 LINK A|B)`.

#### Frame Buffer Memory Type (IO Mode) Selection

| IO Mode | Command Pipeline |
|---|---|
| USERPTR | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=ar0234_acpi-1 printfps=true io-mode=userptr ! 'video/x-raw,format=NV12,width=1920,height=1200,framerate=60/1' ! glimagesink sync=false |
| DMA MODE | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=ar0234_acpi-1 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=NV12,width=1920,height=1200,framerate=60/1' ! glimagesink sync=false |

#### Sensor Resolution and FPS Selection

| Description | Resolution | FPS |
|---|---|---|
| 1200p(8:5)  | 1920x1200 | 60 (default), 30 |
| 1080p(16:9) | 1920x1080 | 60, 30 |
| 960p(4:3)   | 1280x960  | 60, 30 |
| 720p(16:9)  | 1280x720  | 60, 30 |
| 480p(4:3)   | 640x480   | 60, 30 |

Substitute `<WIDTH>`, `<HEIGHT>`, and `<FPS>` in the pipeline below with any combination from the table above.

    gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=ar0234_acpi-1 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=NV12,width=<WIDTH>,height=<HEIGHT>,framerate=<FPS>/1' ! glimagesink sync=false

#### Sensor Format Selection

| Format | Command Pipeline |
|---|---|
| NV12 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=ar0234_acpi-1 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=NV12,width=1920,height=1200,framerate=60/1' ! glimagesink sync=false |

#### Multi-Stream Selection

Multi-stream support can be configured using either of the following approaches:

- [Multiprocessing Multi-Stream](#multiprocessing-multi-stream)
- [Multithreading Multi-Stream](#multithreading-multi-stream)

##### Multiprocessing Multi-Stream

To stream N sensors concurrently, launch N terminal windows.
In each terminal, run the command below with the corresponding sensor number.

| Number of Streams | Command Pipeline |
|---|---|
| xN | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=ar0234_acpi-N printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=NV12,width=1920,height=1200,framerate=60/1' ! glimagesink sync=false |

##### Multithreading Multi-Stream

Open a terminal window and run the command below, replacing the sensor number as needed.

| Number of Streams | Command Pipeline |
|---|---|
| x1 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=1 scene-mode=normal device-name=ar0234_acpi-1 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=NV12,width=1920,height=1200,framerate=60/1' ! glimagesink sync=false |
| x2 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=2 scene-mode=normal device-name=ar0234_acpi-1 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=NV12,width=1920,height=1200,framerate=60/1' ! glimagesink sync=false icamerasrc num-buffers=-1 num-vc=2 scene-mode=normal device-name=ar0234_acpi-2 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=NV12,width=1920,height=1200,framerate=60/1' ! glimagesink sync=false |
| x4 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=4 scene-mode=normal device-name=ar0234_acpi-1 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=NV12,width=1920,height=1200,framerate=60/1' ! glimagesink sync=false icamerasrc num-buffers=-1 num-vc=4 scene-mode=normal device-name=ar0234_acpi-2 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=NV12,width=1920,height=1200,framerate=60/1' ! glimagesink sync=false icamerasrc num-buffers=-1 num-vc=4 scene-mode=normal device-name=ar0234_acpi-3 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=NV12,width=1920,height=1200,framerate=60/1' ! glimagesink sync=false icamerasrc num-buffers=-1 num-vc=4 scene-mode=normal device-name=ar0234_acpi-4 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=NV12,width=1920,height=1200,framerate=60/1' ! glimagesink sync=false |
| x8 | gst-launch-1.0 icamerasrc num-buffers=-1 num-vc=8 scene-mode=normal device-name=ar0234_acpi-1 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=NV12,width=1920,height=1200,framerate=60/1' ! glimagesink sync=false icamerasrc num-buffers=-1 num-vc=8 scene-mode=normal device-name=ar0234_acpi-2 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=NV12,width=1920,height=1200,framerate=60/1' ! glimagesink sync=false icamerasrc num-buffers=-1 num-vc=8 scene-mode=normal device-name=ar0234_acpi-3 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=NV12,width=1920,height=1200,framerate=60/1' ! glimagesink sync=false icamerasrc num-buffers=-1 num-vc=8 scene-mode=normal device-name=ar0234_acpi-4 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=NV12,width=1920,height=1200,framerate=60/1' ! glimagesink sync=false icamerasrc num-buffers=-1 num-vc=8 scene-mode=normal device-name=ar0234_acpi-5 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=NV12,width=1920,height=1200,framerate=60/1' ! glimagesink sync=false icamerasrc num-buffers=-1 num-vc=8 scene-mode=normal device-name=ar0234_acpi-6 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=NV12,width=1920,height=1200,framerate=60/1' ! glimagesink sync=false icamerasrc num-buffers=-1 num-vc=8 scene-mode=normal device-name=ar0234_acpi-7 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=NV12,width=1920,height=1200,framerate=60/1' ! glimagesink sync=false icamerasrc num-buffers=-1 num-vc=8 scene-mode=normal device-name=ar0234_acpi-8 printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format=NV12,width=1920,height=1200,framerate=60/1' ! glimagesink sync=false |

> **Note**: On MAX9296, use `ar0234_acpi-1|2` for `LINK A|B (DES0 LINK A|B)`, `ar0234_acpi-5|6` for `LINK E|F (DES1 LINK A|B)`.

---
## Streaming Result

> [!NOTE]
> Please ensure your system supports the specified number of streams before testing.

| Number of Streams | IO Mode  | FPS Result |ipu6ep|ipu6epmtl|ipu75xa|ipu8|
|:----------------:|:--------:|:----------:|:----:|:-------:|:-----:|:--:|
| x1               | USERPTR  | 30         |❌|✅|✅|✅|
| x2               | USERPTR  | 30         |❌|✅|✅|✅|
| x4               | USERPTR  | 30         |❌|✅|✅|✅|
| x8               | USERPTR  | 30         |❌|✅|✅|❌|
| x1               | DMA MODE | 30         |❌|✅|✅|✅|
| x2               | DMA MODE | 30         |❌|✅|✅|✅|
| x4               | DMA MODE | 30         |❌|✅|✅|✅|
| x8               | DMA MODE | 30         |❌|✅|✅|❌|

---
### Highest Bandwidth Configuration

The highest-bandwidth configurations tested are listed below.

  1. CPHY 2-lane per MIPI Port
     - 8x 1920x1200 @ 60fps

---
[↑ Back to Top](#description)
