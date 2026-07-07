ENTRY(start)

SECTIONS {
    . = 0x100000; /*tell GRUB to load the kernel starting at the 1MB*/

    .boot : 
    {
        /*ensure that multiboot header is at the beginning */
        *(.multiboot_header);
    }

    .text :
    {
        *(.text)
    }
}