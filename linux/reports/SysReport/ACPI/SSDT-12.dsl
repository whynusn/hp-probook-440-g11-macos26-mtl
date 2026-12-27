/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20260408 (64-bit version)
 * Copyright (c) 2000 - 2026 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of /home/wangyu/src/hp-xegfx/reports/SysReport/ACPI/SSDT-12.aml
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x0000013E (318)
 *     Revision         0x02
 *     Checksum         0xDF
 *     OEM ID           "HP    "
 *     OEM Table ID     "ShmTable"
 *     OEM Revision     0x00000001 (1)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20200717 (538969879)
 */
DefinitionBlock ("", "SSDT", 2, "HP    ", "ShmTable", 0x00000001)
{
    External (_SB_.PC00, DeviceObj)
    External (_SB_.PC00.LPCB, DeviceObj)

    Scope (\_SB.PC00.LPCB)
    {
        Device (NSHM)
        {
            Name (IOBA, 0x00000200)
            Name (IOLN, 0x00000080)
            Name (MEBA, 0xFEDF0000)
            Name (MELN, 0x00010000)
            Name (SMBA, 0xFEDF1000)
            Name (SMLN, 0x00001000)
            Name (_HID, EisaId ("PNP0C02") /* PNP Motherboard Resources */)  // _HID: Hardware ID
            Name (_UID, 0x1000)  // _UID: Unique ID
            Name (BUF0, Buffer (0x16)
            {
                /* 0000 */  0x47, 0x01, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00,  // G.......
                /* 0008 */  0x86, 0x09, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00,  // ........
                /* 0010 */  0x00, 0x00, 0x00, 0x00, 0x79, 0x00               // ....y.
            })
            Method (_CRS, 0, Serialized)  // _CRS: Current Resource Settings
            {
                CreateWordField (BUF0, 0x02, IMIN)
                CreateWordField (BUF0, 0x04, IMAX)
                CreateByteField (BUF0, 0x07, ILEN)
                IMIN = IOBA /* \_SB_.PC00.LPCB.NSHM.IOBA */
                IMAX = IOBA /* \_SB_.PC00.LPCB.NSHM.IOBA */
                ILEN = IOLN /* \_SB_.PC00.LPCB.NSHM.IOLN */
                CreateDWordField (BUF0, 0x0C, MBAS)
                CreateDWordField (BUF0, 0x10, MLEN)
                MBAS = MEBA /* \_SB_.PC00.LPCB.NSHM.MEBA */
                MLEN = MELN /* \_SB_.PC00.LPCB.NSHM.MELN */
                Return (BUF0) /* \_SB_.PC00.LPCB.NSHM.BUF0 */
            }
        }
    }
}

