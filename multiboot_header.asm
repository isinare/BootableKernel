; Multiboot 2 - Compliant Header
ALIGN 4

section .multiboot_header
header_start:
    MULTIBOOT_PAGE_ALIGN equ 1<<0
    MULTIBOOT_HEADER_ARCH equ 0	;32-bit (protected) mode of i386
    MULTIBOOT_HEADER_MAGIC equ 0xe85250d6 ;multiboot magic number
    ;MULTIBOOT_HEADER_FLAGS equ MULTIBOOT_PAGE_ALIGN | MULTIBOOT_MEMORY_INFO
    MULTIBOOT_CHECKSUM equ - (MULTIBOOT_HEADER_MAGIC + (header_end - header_start)) ;checksum
        ;magic number + checksum + flags = 0

    MULTIBOOT_TYPE equ 0
    MULTIBOOT_FLAGS equ 0
    MULTIBOOT_SIZE equ 8

    ;GRUB Multiboot header. boot signature
    dd MULTIBOOT_HEADER_MAGIC
    dd MULTIBOOT_HEADER_ARCH
    dd header_end - header_start ;size of the header
    dd MULTIBOOT_CHECKSUM

    ;required end tag
    dw MULTIBOOT_TYPE
    dw MULTIBOOT_FLAGS
    dw MULTIBOOT_SIZE
header_end:
