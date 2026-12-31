# WISAM OS roadmap

## Stage 1 — boot proof
- [x] Establish x86_64 freestanding C project structure
- [x] Add Limine boot configuration
- [x] Add serial diagnostic output
- [ ] Build ISO on Windows 10 + WSL2
- [ ] Confirm kernel-entry message in QEMU

## Stage 2 — platform foundation
- [ ] Validate Limine base revision and collect memory map
- [ ] Framebuffer request and text/pixel output
- [ ] GDT/IDT and exception diagnostics
- [ ] Physical page-frame allocator

## Stage 3 — kernel services
- [ ] Virtual memory
- [ ] Timer and interrupt controller
- [ ] Keyboard and mouse input
- [ ] Cooperative then preemptive scheduler

## Stage 4 — user experience
- [ ] Window/compositor architecture
- [ ] Arabic/English localization and RTL
- [ ] Filesystem and storage drivers
- [ ] User-mode process and application ABI
