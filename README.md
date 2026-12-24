# OpenX (.temp and Updates) by Mason Hughes

# NOTE: THE ORIGINAL BASES/REPOS ARE BY OpenCuser, This is a project for the imux64 operating system.
<img width="1282" height="854" alt="Screenshot_2026-11-27_09-57-28" src="https://github.com/user-attachments/assets/bc180798-0c3b-4db7-a0db-f0439b5de3fa" />


**IMUX is an independent Linux operating system project focused on simplicity, efficiency, privacy, and user control.** The project is ready to be presented as an established OS project, with a defined identity, repository, license, technical direction, and documentation.

## Overview

OpenX brings together selected upstream components into a cohesive Linux system with its own configuration, integration, and project direction. It aims to keep the system understandable, lightweight, and practical.

## Current system foundation

| Component | Current choice |
|---|---|
| Base root filesystem | IMUX64 RootFS |
| Kernel | OpenX Kernel |
| C library | glibc |
| Basic utilities | coreutlities |
| Init and service manager | sysvinit|
| Package manager | imux `pakger-bin` and `pakger-src` |
| Display server | none |

## Project principles

- **Simplicity:** prefer clear system structure and understandable configuration.
- **Efficiency:** keep the base system focused and avoid unnecessary services.
- **Privacy:** avoid unnecessary telemetry and tracking.
- **User control:** make system behavior and configuration manageable.
- **Maintainability:** use practical upstream components and document their integration.
- **usability on top of minimalism** minimality is good but not when it makes the software unusable.  
## Project readiness

imux is ready but its packages and package manager not
