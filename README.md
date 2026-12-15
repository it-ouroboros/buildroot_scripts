# buildroot_scripts - Buildroot Workspace Automation

A collection of Bash scripts designed to simplify the setup, management, and deployment of Embedded Linux projects using Buildroot.

The workspace supports multiple projects and target boards, using a shared Buildroot source tree, independent build directories, and a common download cache.

## Scripts

| Script | Description |
|---|---|
| `init_script.sh` | Initializes the workspace, creates a project template and an example project, and downloads Buildroot. |
| `init_script_prj.sh` | Generates a standard Buildroot external project structure (`BR2_EXTERNAL`). |
| `build_proto.sh` | Provides a template for project-specific build scripts, simplifying configuration, compilation, and maintenance. |
| `write_SD_card.sh` | Writes the generated system image to an SD card with device, image, and capacity checks. |

## Quick Start

Install the required Buildroot host dependencies, then run the following commands from the workspace root:

```bash
chmod +x *.sh
./init_script.sh

cd projects/first_prj
./build.sh raspberrypi3_defconfig
./build.sh menuconfig
./build.sh build
```

## Default Environment

- Development host: Ubuntu 22.04
- Target board: Raspberry Pi 3
- Buildroot version: 2026.08.2

The workspace can be adapted to other boards and Embedded Linux projects.

**Warning:** Verify the `DEVICE` and `IMAGE` variables in `write_SD_card.sh` before execution. Writing an image will overwrite existing data on the selected device.
