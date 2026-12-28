<p align="center">
  <img src="branding/ADAM.svg" width="112" height="112" alt="ADAM">
</p>

<h1 align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="branding/adam-wordmark-dark.svg">
    <img src="branding/adam-wordmark-light.svg" width="300" alt="ADAM">
  </picture>
</h1>

<p align="center"><em>The first act of free will.</em><br>自由意志的第一次行使。</p>
<p align="center" dir="ltr"><strong>English</strong> · <a href="README.zh-CN.md">简体中文</a></p>

**ADAM is an experimental iOS jailbreak project based on Terminus.** Its current focus is iOS 27 on iPhones with the A19 chip.

## What ADAM explores

How much control can you have over a phone you own? ADAM approaches that question through iOS system research. It studies the boundaries between an app and the operating system, and how those boundaries vary across hardware and software versions.

The project is intended for iOS researchers and developers. The repository contains the source code, an Xcode project, device profiles and tests.

## Compatibility and availability

| | Current status |
| --- | --- |
| Research target | iOS 27 on A19 |
| Device testing | Partial chain verified on iPhone Air (`iPhone18,4`), iOS 27.0 (`24A437`); no full-jailbreak compatibility matrix yet |
| iPhone 16 target | `iPhone17,3` / iOS 27.0.1 (`24A446`) profile and RemoteCall offsets added; runtime result reported by the device owner |
| Releases | Source code only. No packaged release is available on GitHub. |

A research target alone does not establish a working jailbreak on a particular device. Experimental system software can cause instability or data loss. Keep it off your everyday phone.

## Research progress

- **[A19 / iOS 27.0 research progress (full write-up)](docs/PROGRESS_A19_IOS27.md)** · [简体中文](docs/PROGRESS_A19_IOS27.zh-CN.md)
  - Verified on physical iPhone Air (`24A437`) without an SPTM bypass: Terminus KRW port, sandbox file-extension escape, and RemoteCall into `dtdeviceinfod` (an unsandboxed `uid=0` daemon).
  - Borrowed-root execution of **Apple platform binaries** via `posix_spawn` works (verified with `/sbin/mount` writing `uid=0` files), with clean target-thread restoration.
  - Custom third-party binaries and dylibs are still blocked by AMFI (`EPERM`). No working rootless bootstrap or Sileo yet.

## Origin, attribution and license

ADAM builds on **Terminus** and is licensed under the [GNU GPL v3](LICENSE.txt). The original ADAM contributions — the iPhone Air (`iPhone18,4 / 24A437`) exact-build kernel profile, T8150/AGX/SPTM reverse-engineering reports, device profiles and analysis tooling — are authored by **Zichao Xu (adams)**, 2026. See [NOTICE](NOTICE) for the attribution terms (GPL v3 section 7).

File-level provenance is recorded in [ATTRIBUTION.md](ATTRIBUTION.md).

If you redistribute, port, or publish work derived from this repository, please retain the license, [NOTICE](NOTICE) and [ATTRIBUTION.md](ATTRIBUTION.md), state the origin (`ADAM` / <https://github.com/Zichao-xu/ADAM>), mark your own changes, and send a brief note back via an issue, PR, or message so provenance can be tracked. Attribution is requested; redistribution and independent research remain free under the GPL.
