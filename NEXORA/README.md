# NEXORA OS

NEXORA is being developed as a Windows-based operating-system product and experience. **Windows remains the execution and installation foundation.** This repository's existing Microsoft boot manager, EFI loader, Windows Setup components, and servicing dependencies are treated as protected platform components.

## Product direction

- **NEXORA Classic** — a familiar, straightforward desktop experience.
- **NEXORA Flow** — a more streamlined, productivity-oriented desktop experience.
- **Architecture:** x64 / AMD64 initially.
- **Delivery goal:** tested, bootable installation media built from a properly licensed and supported Windows source.

NEXORA branding, original applications, configuration, setup guidance, and user experience may be layered around Windows using supported mechanisms. Microsoft binaries, signatures, licensing checks, activation, Secure Boot trust, and essential boot/servicing components must not be bypassed or replaced with untrusted files.

## Current repository status

The repository currently contains Windows installation-media boot and Setup files, including BIOS/UEFI boot components and Setup resources. The initial audit did **not** find an install image such as `sources/install.wim`, `sources/install.esd`, or split `install*.swm` files, nor a `sources/boot.wim`. Therefore a complete installable image cannot yet be built or honestly declared bootable.

## Safe development rules

1. Preserve the original media tree; develop NEXORA additions in separate folders.
2. Use a separate development branch and never overwrite the original Windows source.
3. Obtain Windows installation media from an authorized Microsoft source and confirm edition, architecture, version, and licensing.
4. Do not redistribute Microsoft installation images or proprietary binaries without the required rights.
5. Use documented Windows deployment/customization tools and supported configuration points.
6. Test in a disposable virtual machine before any physical-device installation.
7. Keep rollback copies and record hashes for source and output artifacts.

## Development plan

See [the 16-phase plan](docs/BUILD_PLAN_16_PHASES.md). Start with source validation; implementation phases that depend on a complete Windows image remain blocked until that prerequisite is supplied.
