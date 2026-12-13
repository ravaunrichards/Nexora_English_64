# NEXORA OS — 16-Phase Development Plan

**Foundation:** Windows x64. This project does not switch to Linux.  
**Editions:** NEXORA Classic and NEXORA Flow.  
**Rule:** inspect, stage, test, verify, then promote. Never destructively replace the source media.

| Phase | Name | Main work | Exit evidence |
|---:|---|---|---|
| 1 | Repository audit | Inventory media, boot paths, Setup files, source images, scripts, licenses, and gaps. | Audited inventory and blocker list. |
| 2 | Windows source validation | Acquire authorized Windows source; identify edition/build/architecture; verify image files, hashes, signatures, and license requirements. | Complete, verified source set. |
| 3 | Product architecture | Define supported Windows release, minimum hardware, servicing strategy, feature boundaries, and edition differences. | Approved architecture and compatibility matrix. |
| 4 | Media engineering | Build a reproducible working copy; preserve BIOS/UEFI paths; configure supported unattended/setup options. | Staged media passes structural validation. |
| 5 | Brand identity | Create NEXORA logos, color system, typography, wallpapers, icons, and product naming assets. | Original asset pack and usage guide. |
| 6 | Boot experience | Customize supported boot/setup presentation without replacing trusted boot components or weakening Secure Boot. | BIOS and UEFI boot tests pass. |
| 7 | Desktop experience | Implement supported Windows shell, theme, settings, and first-run experience customizations. | Working NEXORA desktop prototype. |
| 8 | NEXORA Classic | Configure conservative defaults, familiar navigation, accessibility, and core productivity tools. | Classic profile installs and passes smoke tests. |
| 9 | NEXORA Flow | Configure streamlined workflow, multitasking, shortcuts, and productivity defaults. | Flow profile installs and passes smoke tests. |
| 10 | Built-in applications | Select, package, sign, and integrate original or properly licensed applications. | App inventory, install/uninstall tests, and licenses. |
| 11 | Drivers and hardware | Validate supported driver strategy and device classes; avoid bundling untrusted drivers. | Hardware compatibility results. |
| 12 | Security and privacy | Preserve Defender, firewall, UAC, Secure Boot, update and recovery behavior; document privacy settings. | Security baseline and test evidence. |
| 13 | Performance and reliability | Measure boot, idle resource use, update reliability, app launch, and stability before tuning. | Baseline and repeatable benchmark results. |
| 14 | Installer and recovery | Validate setup, partition handling, recovery environment, repair, rollback, and error paths. | Install/recovery test matrix passes. |
| 15 | QA and ISO verification | Test clean installs and upgrades where supported, BIOS/UEFI, Secure Boot, drivers, updates, and both editions. | Signed-off test report and verified ISO hash. |
| 16 | Release and deployment | Prepare release notes, documentation, checksums, legal notices, support process, and controlled distribution. | Release candidate approved for distribution. |

## Current phase status

- **Phase 1:** Initial remote repository inspection completed.
- **Phase 2:** Blocked — the repository does not contain the Windows install/boot images needed to build and test installation media.
- **Phases 3–16:** Planning is documented; implementation is gated by the source validation and subsequent phase exit criteria.

## Required source input

Provide an authorized Windows x64 ISO or a complete extracted installation-media directory that includes the matching `sources/boot.wim` and `sources/install.wim` or `sources/install.esd` (or valid split `install*.swm` set). Keep the original source untouched. The build workflow should operate on a separate copy.

Do not commit the ISO or proprietary Windows image files to this public repository. Use a local, access-controlled build workspace.
