
## This fork (p34t1k/vm-host-modules)

[bytium/vm-host-modules](https://github.com/bytium/vm-host-modules) itself went quiet after Dec 2024 (6 open issues, 4 open/unmerged PRs for newer kernels as of this writing), after [mkubecek/vmware-host-modules](https://github.com/mkubecek/vmware-host-modules) - the project it was based on - went quiet in mid-2024. This fork exists to actually keep getting maintained rather than add another unmerged patch to the pile:

- **Branch `17.6.3-k7.1`**: fixes building `vmmon`/`vmnet` against Linux 7.x kernels - `EXTRA_CFLAGS` → `ccflags-y` in `vmmon-only/Makefile.kernel`, `del_timer_sync` → `timer_delete_sync`, `rdmsrl_safe` → `rdmsrq_safe` (renamed/removed kernel APIs).
- **DKMS packaging** (`dkms.conf` + `dkms-build.sh`): modules rebuild automatically on every kernel/header update instead of needing a manual `make`/`make install` each time. `dkms-build.sh` reads `CONFIG_CC_VERSION_TEXT` from the target kernel's `.config` and builds with the same compiler the kernel itself was built with (matters when the running kernel and the system's default `gcc` are different major versions).

Install via DKMS:
```bash
git clone https://github.com/p34t1k/vm-host-modules.git /usr/src/vmware-host-modules-17.6.3
cd /usr/src/vmware-host-modules-17.6.3 && git checkout 17.6.3-k7.1
sudo dkms add -m vmware-host-modules -v 17.6.3
sudo dkms install -m vmware-host-modules -v 17.6.3
```
Issues and PRs welcome - this one will actually get reviewed.

## Description

This repository provides a patch for VMware Workstation host modules (`vmmon` and `vmnet`) to ensure compatibility with newer Linux kernels on Debian and Ubuntu distributions. It includes automated scripts to build and install the patched modules for seamless integration with your VMware Workstation installation.


## Tested on

- VMware Workstation Pro: Version 17.5.2, 17.6.0, 17.6.1

The [original code](https://github.com/mkubecek/vmware-host-modules) was modified to provide immediate fixes for VMware Workstation versions 17.5.2 and 17.6, as the existing patches were not functional for our setup.

## Tested on

- VMware Workstation Pro: Version 17.6
- Linux Kernels: Up to version 6.10.x
- Distributions: Debian-based systems (Debian, Ubuntu, etc.) and Fedora

## Installation
```bash

git clone https://github.com/bytium/vm-host-modules.git
cd vm-host-modules
git checkout 17.6.2

make
sudo make install
```

What will it do?

- Install the compiled `vmmon.ko` and `vmnet.ko` modules to `/lib/modules/$(uname -r)/misc/`.
- Copy the generated `vmmon.tar` and `vmnet.tar` files to `/usr/lib/vmware/modules/source/`.
- Run `vmware-modconfig --console --install-all` to update VMware with the new modules.


## Additional Info
For detailed instruction(share this link if you want to help others with full instruction): https://bytium.com/vmware-workstation-host-module-patch-for-debian-and-ubuntu/


## By Jobyer Ahmed
Bytium - https://bytium.com

For Latest Update Follow Bytium on X: https://x.com/BytiumLLC

Original Repo: https://github.com/mkubecek/vmware-host-modules/tree/workstation-17.5.1

For detailed instruction(share this link if you want to help others with full instruction): https://bytium.com/vmware-workstation-host-module-patch-for-debian-and-ubuntu/


