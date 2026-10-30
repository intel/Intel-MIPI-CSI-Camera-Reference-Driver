## Description

This document details the steps to validate ACPI-enumerated MIPI sensors, providing essential information for system integration.

For kernel-space ASL source file creation and compilation, please refer to [kernelspace.md](./kernelspace.md).

## Table of Contents

- [Introduction to ASL-Configured System](#introduction-to-asl-configured-system)
    - [New mc-setup script](#new-mc-setup-script)
    - [New libcamhal configuration files](#new-libcamhal-configuration-files)
- [How to use mc-setup.sh](#how-to-use-mc-setupsh)
    - [Construct pipeline](#construct-pipeline)
    - [Sample Commands](#sample-commands)
    - [Advanced - Per stream Configuration](#advanced---per-stream-configuration)
- [Stream verification](#stream-verification)
    - [Sanity Streaming Test using v4l2-ctl](#sanity-streaming-test-using-v4l2-ctl)
    - [GStreamer streaming using v4l2src](#gstreamer-streaming-using-v4l2src)
    - [GStreamer streaming using icamerasrc](#gstreamer-streaming-using-icamerasrc)

## Introduction to ASL-Configured System

### New mc-setup script
The same [mc-setup.sh](../../script/acpi/mc-setup.sh) used for GMSL also discovers and programs direct MIPI cameras.

<details>
<summary> Supported MIPI setup </summary>

| Device        | Supported Models | Default Stream |
| ---           | ---              | --- |
| 2D YUV sensor | ISX031           | Single |
| 2D RAW sensor | OV13B10          | Single |

The script can be used for MIPI and GMSL sensors. There are default streams for each sensor type. For 2D sensors, the default stream is the only stream available.

</details>

<p align="right">(<a href="#how-to-use-mc-setupsh"> How to use mc-setup.sh</a>)</p>

### New libcamhal configuration files

> 2D YUV MIPI sensors (e.g. ISX031) : acpi.xml or acpi.json

A new libcamhal configuration file called **acpi.xml or acpi.json** is created. It is designed to be sensor-agnostic so it can be reused for different 2D YUV sensors, provided that mc-setup is maintained properly and extended when new hardware or configuration needs arise.

> 2D RAW MIPI sensors (e.g. OV13B10) : ov13b10-wf.xml, ov13b10-uf.xml or ov13b10-wf.json, ov13b10-uf.json

Reuse the ov13b10-wf and ov13b10-uf configurations in `ipu-camera-hal` because RAW sensors require dedicated graph settings and tuning files.

## How to use mc-setup.sh

Prerequisites:

1. ACPI ASL created correctly.
2. ACPI ASL loaded correctly.
3. Kernel driver probed successfully.

### Construct pipeline

A direct-MIPI pipeline is simpler than a GMSL pipeline because it does not involve deserializers. Each direct MIPI camera connects directly to the IPU CSI2 input, and mc-setup.sh programs the sensor and the corresponding CSI2 pads accordingly.

> Note: OV13B10 MIPI sensor configuration files already contain the pipeline configuration, so running mc-setup.sh before streaming with icamerasrc is **optional**.

#### Sample Commands

<details>
<summary> Default streams </summary>

Without arguments, `mc-setup.sh` reads active sensor settings and configures pipelines for all discovered cameras.

### Command

    ../../script/acpi/mc-setup.sh

### Output

>1x ISX031 MIPI on 1 MIPI port setup

    Configuration summary:
      MIPI0          Sensor model    isx031
                     Stream          [single] 1920x1536  UYVY8_1X16    30.000 FPS -->  /dev/video0

>2x ISX031 MIPI on 2 MIPI ports setup

    Configuration summary:
      MIPI0          Sensor model    isx031
                     Stream          [single] 1920x1536  UYVY8_1X16    30.000 FPS -->  /dev/video0
      MIPI1          Sensor model    isx031
                     Stream          [single] 1920x1536  UYVY8_1X16    30.000 FPS -->  /dev/video16

</details>

<details>
<summary> Selected MIPI cameras </summary>

Use `mipi=N` to select ASL device `CAMn`. CAM0 corresponds to mipi=0, CAM1 corresponds to mipi=1.

### Command

> command 1: \
MIPI0, default streams

    ../../script/acpi/mc-setup.sh mipi=0

> command 2: \
MIPI1, default streams

    ../../script/acpi/mc-setup.sh mipi=1

### Output

> 2x ISX031 MIPI on 2 MIPI ports setup

    # command 1
    Configuration summary:
      MIPI0          Sensor model    isx031
                     Stream          [single] 1920x1536  UYVY8_1X16    30.000 FPS -->  /dev/video0

    # command 2
    Configuration summary:
      MIPI1          Sensor model    isx031
                     Stream          [single] 1920x1536  UYVY8_1X16    30.000 FPS -->  /dev/video16

>TODO: Might need GMSL-MIPI.md

</details>

<details>
<summary> Selected Stream </summary>

ISX031 and OV13B10 each support only one stream, so stream selection is unnecessary.

</details>

### Advanced - Per stream Configuration

<details>
<summary> Change Resolution </summary>

Refer to the list below for supported configurations:

  - [ISX031 MIPI Supported Configurations](../isx031/userspace-mipi.md#supported-configurations)


### Command

> command 1: \
MIPI0 (2D YUV) -> 1920x1440

    ../../script/acpi/mc-setup.sh mipi=0,res=1920x1440

> command 2: \
MIPI0 (2D YUV) -> 1280x960 \
MIPI1 (2D YUV) -> 1280x720

    ../../script/acpi/mc-setup.sh mipi=0,res=1280x960 mipi=1,res=1280x720

### Output

> MIPI0 2D YUV, \
MIPI1 2D YUV setup

    # command 1:
    Configuration summary:
      MIPI0          Sensor model    isx031
                     Stream          [single] 1920x1440  UYVY8_1X16    30.000 FPS -->  /dev/video0

    # command 2:
    Configuration summary:
      MIPI0          Sensor model    isx031
                     Stream          [single] 1280x960  UYVY8_1X16    30.000 FPS -->  /dev/video0
      MIPI1          Sensor model    isx031
                     Stream          [single] 1280x720  UYVY8_1X16    30.000 FPS -->  /dev/video16

</details>

<details>
<summary> Change Format </summary>

ISX031 and OV13B10 each support only one media-bus format.

</details>

<details>
<summary> Change FPS </summary>

### Command

> command 1: \
MIPI0 (2D YUV) -> 60 FPS

    ../../script/acpi/mc-setup.sh mipi=0,fps=60

> command 2: \
MIPI0 (2D YUV) -> 60 FPS \
MIPI1 (2D YUV) -> 30 FPS

    ../../script/acpi/mc-setup.sh mipi=0,fps=60 mipi=1,fps=30


### Output

> MIPI0 2D YUV, \
MIPI1 2D YUV setup

    # command 1:
    Configuration summary:
      MIPI0          Sensor model    isx031
                     Stream          [single] 1920x1536  UYVY8_1X16    60.000 FPS -->  /dev/video0

    # command 2:
    Configuration summary:
      MIPI0          Sensor model    isx031
                     Stream          [single] 1920x1536  UYVY8_1X16    60.000 FPS -->  /dev/video0
      MIPI1          Sensor model    isx031
                     Stream          [single] 1920x1536  UYVY8_1X16    30.000 FPS -->  /dev/video16

</details>


<details>
<summary> Change Resolution and FPS </summary>

Commands in this section show mixed combinations for configuring resolution and FPS.
The commands **combine the tokens** from the previous sections into the same command.

### Command

> command 1: \
MIPI0 (2D YUV) -> 1920x1536 60 FPS

    ../../script/acpi/mc-setup.sh mipi=0,res=1920x1536,fps=60

> command 2: \
MIPI0 (2D YUV) -> 1280x960 30 FPS \
MIPI1 (2D YUV) -> 1920x1536 30 FPS

    ../../script/acpi/mc-setup.sh mipi=0,res=1280x960,fps=30 mipi=1,res=1920x1536,fps=30


### Output

> MIPI0 2D YUV, \
MIPI1 2D YUV setup

    # command 1:
    Configuration summary:
      MIPI0          Sensor model    isx031
                     Stream          [single] 1920x1536  UYVY8_1X16    60.000 FPS -->  /dev/video0

    # command 2:
    Configuration summary:
      MIPI0          Sensor model    isx031
                     Stream          [single] 1280x960  UYVY8_1X16    30.000 FPS -->  /dev/video0
      MIPI1          Sensor model    isx031
                     Stream          [single] 1920x1536  UYVY8_1X16    30.000 FPS -->  /dev/video16

</details>

---
## Stream verification

### Sanity Streaming Test using v4l2-ctl

Please refer to [Sanity Streaming Test using v4l2-ctl](./userspace-gmsl.md#sanity-streaming-test-using-v4l2-ctl)

---
### GStreamer streaming using v4l2src

Please refer to [GStreamer streaming using v4l2src](./userspace-gmsl.md#gstreamer-streaming-using-v4l2src)

For Raw sensors (OV13B10 or AR0234), it will require additional plugin to convert the Bayer pattern to a supported format for display.

---
### GStreamer streaming using icamerasrc

>**Pro:** \
icamerasrc supports DMABuf which offers better performance.

Prerequisites:

1. Follow the [Intel IPU Camera Software Stack setup](../../README.md#intel-ipu-camera-software-stack) for your platform, including `icamerasrc`. Make sure the [libcamhal configuration file for your sensor](#new-libcamhal-configuration-files) is installed.
2. Configure the stream using [`mc-setup.sh`](#how-to-use-mc-setupsh). This step is optional for OV13B10 when the HAL profile configures the pipeline.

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

#### Sample Command for 2D YUV MIPI sensor

Run mc-setup.sh first, then replace the device-name, format, width and height with the correct values for the sensor.

DMA Command

    gst-launch-1.0 icamerasrc num-buffers=-1 scene-mode=normal device-name=acpi-{a|b} printfps=true io-mode=dma_mode ! 'video/x-raw(memory:DMABuf),drm-format={FORMAT},width={WIDTH},height={HEIGHT}' ! glimagesink sync=false

MMAP Command

    gst-launch-1.0 icamerasrc num-buffers=-1 scene-mode=normal device-name=acpi-{a|b} printfps=true io-mode=mmap ! 'video/x-raw,format={FORMAT},width={WIDTH},height={HEIGHT}' ! glimagesink sync=false

<details>
<summary> device-name </summary>

|ASL Camera| device-name |
|:---:|:---: |
|`CAM0`| acpi-a |
|`CAM1`| acpi-b |

CAM0 and CAM1 depend on the ASL configuration of the system.

</details>

<details>
<summary> io-mode </summary>

|use case| io-mode | caps |
|:---:|:---: |---|
|DMA| dma_mode | 'video/x-raw(memory:DMABuf),drm-format={},width={},height={}' |
|MMAP| mmap | 'video/x-raw,format={},width={},height={}' |

</details>

<details>
<summary> configuration </summary>

Refer to the list below for supported configurations:

  - [ISX031 MIPI Supported Configurations](../isx031/userspace-mipi.md#supported-configurations)

</details>
