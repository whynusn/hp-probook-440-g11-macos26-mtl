/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20260408 (64-bit version)
 * Copyright (c) 2000 - 2026 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of /home/wangyu/src/hp-xegfx/reports/SysReport/ACPI/SSDT-25.aml
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x00000526 (1318)
 *     Revision         0x02
 *     Checksum         0x97
 *     OEM ID           "HP"
 *     OEM Table ID     "INTTPL"
 *     OEM Revision     0x00001000 (4096)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20200717 (538969879)
 */
DefinitionBlock ("", "SSDT", 2, "HP", "INTTPL", 0x00001000)
{
    External (_SB_.PC00.I2C1.TPL0, DeviceObj)
    External (_SB_.THID, MethodObj)    // 0 Arguments
    External (E600, FieldUnitObj)
    External (EA00, FieldUnitObj)

    Scope (\_SB.PC00.I2C1.TPL0)
    {
        Method (_HID, 0, NotSerialized)  // _HID: Hardware ID
        {
            Local1 = E600 /* External reference */
            CreateWordField (Local1, 0x08, PNID)
            CreateWordField (Local1, 0x0A, DNID)
            If ((PNID == 0xAF06))
            {
                If ((DNID == 0x232D))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0x333D))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0x203D))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0x20ED))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0x518B))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0x9B8B))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0xA68B))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0xC2AC))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0xB9AC))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0xB0AC))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0x1DB0))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0x40AF))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0x43B2))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0x3EB2))
                {
                    Return ("ELAN2513")
                }
            }
            ElseIf ((PNID == 0xE509))
            {
                If ((DNID == 0x07F5))
                {
                    Return ("GTCH7503")
                }
                ElseIf ((DNID == 0x07EF))
                {
                    Return ("GTCH7503")
                }
                ElseIf ((DNID == 0x07F0))
                {
                    Return ("GTCH7503")
                }
                ElseIf ((DNID == 0x07EE))
                {
                    Return ("GTCH7503")
                }
                ElseIf ((DNID == 0x08A2))
                {
                    Return ("GTCH7503")
                }
                ElseIf ((DNID == 0x08BF))
                {
                    Return ("GTCH7503")
                }
                ElseIf ((DNID == 0x08CB))
                {
                    Return ("GTCH7503")
                }
                ElseIf ((DNID == 0x0999))
                {
                    Return ("GTCH7503")
                }
                ElseIf ((DNID == 0x0803))
                {
                    Return ("GTCH7503")
                }
                ElseIf ((DNID == 0x0A49))
                {
                    Return ("GTCH7503")
                }
                ElseIf ((DNID == 0x0C30))
                {
                    Return ("GTCH7503")
                }
                ElseIf ((DNID == 0x0CB1))
                {
                    Return ("GTCH7503")
                }
                ElseIf ((DNID == 0x0C27))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0x0C35))
                {
                    Return ("ELAN2513")
                }
            }
            ElseIf ((PNID == 0xAE0D))
            {
                If ((DNID == 0x1392))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0x14F5))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0x14F4))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0x1505))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0x1407))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0x13AB))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0x1518))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0x13BC))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0x141E))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0x1531))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0x13CA))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0x143D))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0x13D5))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0x1469))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0x1639))
                {
                    Return ("ELAN2513")
                }
                ElseIf ((DNID == 0x164A))
                {
                    Return ("ELAN2513")
                }
            }
            ElseIf ((PNID == 0xCF26))
            {
                If ((DNID == 0x057D))
                {
                    Return ("ELAN2513")
                }
            }

            If (CondRefOf (\_SB.THID))
            {
                Return (\_SB.THID ())
            }

            Return ("ELAN2513")
        }

        Name (_CID, "PNP0C50" /* HID Protocol Device (I2C bus) */)  // _CID: Compatible ID
        Method (_STA, 0, NotSerialized)  // _STA: Status
        {
            Return (EA00) /* External reference */
        }
    }
}

