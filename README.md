# WISAM OS — Stage 1 starter

A freestanding x86_64 kernel prototype booted by Limine. This is **not yet a usable desktop OS**; it is the first bootable-kernel milestone.

## Host setup (Windows 10)

Use WSL2 with Ubuntu. In PowerShell (Administrator):

```powershell
wsl --install -d Ubuntu
```

Restart if Windows asks, launch Ubuntu, and run:

```bash
sudo apt update
sudo apt install -y build-essential gcc-x86-64-linux-gnu binutils-x86-64-linux-gnu git make xorriso mtools qemu-system-x86
```

## Build

```bash
git clone https://github.com/LIONHURT1978/WISAM-OS.git
cd WISAM-OS
make tools
make
make run
```

The first `make tools` fetches the Limine binary branch and official Limine protocol header into `vendor/`. QEMU should show this serial message:

`WISAM OS: kernel entered successfully.`

Close QEMU with `Ctrl+A`, then `X`.

## Notes

- Target: x86_64, Limine ISO, QEMU first.
- Kernel: freestanding C; no Linux kernel and no host OS runtime.
- This milestone validates boot and kernel entry only. Memory management, interrupts, scheduling, drivers, graphics, filesystem, and user mode come later.
- Do not install this prototype on a physical disk or USB. It is intended for virtual-machine testing.
