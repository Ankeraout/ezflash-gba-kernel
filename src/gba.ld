OUTPUT_ARCH(arm)
ENTRY(_entry)

MEMORY {
    rom (rx) : ORIGIN = 0x08000000, LENGTH = 32M
    iwram (rwx) : ORIGIN = 0x03000000, LENGTH = 32k
    ewram (rwx) : ORIGIN = 0x02000000, LENGTH = 256k
}

SECTIONS
{
    .rom : {
        *(.header)
        . = ALIGN(4);
        *(.text*)
        . = ALIGN(4);
        *(.rodata*)
        . = ALIGN(4);
    } > rom = 0xff

    .iwram : {
        *(.iwramText*)
        . = ALIGN(4);
        *(.iwramRodata*)
        . = ALIGN(4);
        *(.iwramData*)
        . = ALIGN(4);
    } > iwram AT > rom = 0xff

    .iwramBss ALIGN(4) (NOLOAD) : {
        *(.iwramBss*)
        . = ALIGN(4);
    } > iwram

    .ewram : {
        *(.ewramText*)
        . = ALIGN(4);
        *(.ewramRodata*)
        . = ALIGN(4);
        *(.ewramData*)
        . = ALIGN(4);
        *(.data*)
        . = ALIGN(4);
    } > ewram AT > rom = 0xff

    .ewramBss ALIGN(4) (NOLOAD) : {
        *(.ewramBss*)
        . = ALIGN(4);
        *(.bss*)
        . = ALIGN(4);
    } AT > ewram

    g_sectionStart_virtualAddress_iwram = ADDR(.iwram);
    g_sectionStart_virtualAddress_iwramBss = ADDR(.iwramBss);
    g_sectionStart_virtualAddress_ewram = ADDR(.ewram);
    g_sectionStart_virtualAddress_ewramBss = ADDR(.ewramBss);
    g_sectionStart_romAddress_iwram = LOADADDR(.iwram);
    g_sectionStart_romAddress_ewram = LOADADDR(.ewram);
    g_sectionSize_iwram = SIZEOF(.iwram);
    g_sectionSize_iwramBss = SIZEOF(.iwramBss);
    g_sectionSize_ewram = SIZEOF(.ewram);
    g_sectionSize_ewramBss = SIZEOF(.ewramBss);

    /DISCARD/ : {
        *(*)
    }
}
