BUILD := build
VENDOR := vendor
LIMINE_DIR := limine
CC := x86_64-linux-gnu-gcc
LD := x86_64-linux-gnu-ld

CFLAGS := -std=gnu11 -O2 -Wall -Wextra -Werror \
	-ffreestanding -fno-stack-protector -fno-pic -fno-pie \
	-m64 -mno-red-zone -mcmodel=large -mno-mmx -mno-sse -mno-sse2 \
	-I$(VENDOR)/limine-protocol/include

LDFLAGS := -nostdlib -static -z max-page-size=0x1000 -T linker.ld

.PHONY: all tools clean run
all: $(BUILD)/wisam-os.iso

tools:
	mkdir -p $(VENDOR)
	@if [ ! -d $(LIMINE_DIR) ]; then \
		git clone --depth=1 --branch=v8.x-binary https://github.com/limine-bootloader/limine.git $(LIMINE_DIR); \
	fi
	@if [ ! -d $(VENDOR)/limine-protocol ]; then \
		git clone --depth=1 https://github.com/limine-bootloader/limine-protocol.git $(VENDOR)/limine-protocol; \
	fi

$(BUILD):
	mkdir -p $(BUILD)

$(BUILD)/kernel.o: kernel/main.c | $(BUILD)
	$(CC) $(CFLAGS) -c $< -o $@

$(BUILD)/kernel.elf: $(BUILD)/kernel.o linker.ld
	$(LD) $(LDFLAGS) -o $@ $(BUILD)/kernel.o

$(BUILD)/wisam-os.iso: $(BUILD)/kernel.elf limine.conf
	mkdir -p $(BUILD)/iso/boot
	cp $(BUILD)/kernel.elf $(BUILD)/iso/boot/kernel.elf
	cp limine.conf $(BUILD)/iso/limine.conf
	cp $(LIMINE_DIR)/limine-bios.sys $(BUILD)/iso/limine-bios.sys
	cp $(LIMINE_DIR)/limine-bios-cd.bin $(BUILD)/iso/limine-bios-cd.bin
	cp $(LIMINE_DIR)/limine-uefi-cd.bin $(BUILD)/iso/limine-uefi-cd.bin
	xorriso -as mkisofs -R -r -J \
		-b limine-bios-cd.bin -no-emul-boot -boot-load-size 4 -boot-info-table \
		--efi-boot limine-uefi-cd.bin -efi-boot-part --efi-boot-image --protective-msdos-label \
		$(BUILD)/iso -o $@
	$(LIMINE_DIR)/limine bios-install $@

run: $(BUILD)/wisam-os.iso
	qemu-system-x86_64 -m 512M -cdrom $(BUILD)/wisam-os.iso -boot d -serial stdio -no-reboot -no-shutdown

clean:
	rm -rf $(BUILD)
