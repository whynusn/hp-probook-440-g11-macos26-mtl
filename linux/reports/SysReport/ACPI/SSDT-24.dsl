/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20260408 (64-bit version)
 * Copyright (c) 2000 - 2026 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of /home/wangyu/src/hp-xegfx/reports/SysReport/ACPI/SSDT-24.aml
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x00000045 (69)
 *     Revision         0x02
 *     Checksum         0xC7
 *     OEM ID           "HP"
 *     OEM Table ID     "HPNBCONV"
 *     OEM Revision     0x00001000 (4096)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20200717 (538969879)
 */
DefinitionBlock ("", "SSDT", 2, "HP", "HPNBCONV", 0x00001000)
{
    External (CDP1, IntObj)
    External (CDP2, IntObj)

    Scope (\_GPE)
    {
    }

    Scope (\_SB)
    {
    }
}

