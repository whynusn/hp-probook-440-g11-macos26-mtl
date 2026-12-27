/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20260408 (64-bit version)
 * Copyright (c) 2000 - 2026 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of /home/wangyu/src/hp-xegfx/reports/SysReport/ACPI/SSDT-2.aml
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x000005E7 (1511)
 *     Revision         0x02
 *     Checksum         0xC8
 *     OEM ID           "PmRef"
 *     OEM Table ID     "Cpu0Hwp"
 *     OEM Revision     0x00003000 (12288)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20200717 (538969879)
 */
DefinitionBlock ("", "SSDT", 2, "PmRef", "Cpu0Hwp", 0x00003000)
{
    External (_SB_.CFGD, IntObj)
    External (_SB_.HWPE, IntObj)
    External (_SB_.HWPV, IntObj)
    External (_SB_.OSCP, IntObj)
    External (_SB_.PR00, DeviceObj)
    External (ADBG, MethodObj)    // 1 Arguments
    External (BSFQ, UnknownObj)
    External (CORE, UnknownObj)
    External (IS00, UnknownObj)
    External (MXP1, UnknownObj)
    External (P100, UnknownObj)
    External (RPEF, UnknownObj)
    External (TCNT, FieldUnitObj)

    Scope (\_SB.PR00)
    {
        Name (CPC3, Package (0x17)
        {
            0x17, 
            0x03, 
            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x08, 0x00, 0x04, 0x71,  // .......q
                /* 0008 */  0x07, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x08, 0x08, 0x04, 0xCE,  // ........
                /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x08, 0x10, 0x04, 0x71,  // .......q
                /* 0008 */  0x07, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x08, 0x18, 0x04, 0x71,  // .......q
                /* 0008 */  0x07, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x08, 0x08, 0x04, 0x71,  // .......q
                /* 0008 */  0x07, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x08, 0x10, 0x04, 0x74,  // .......t
                /* 0008 */  0x07, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x08, 0x00, 0x04, 0x74,  // .......t
                /* 0008 */  0x07, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x08, 0x08, 0x04, 0x74,  // .......t
                /* 0008 */  0x07, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x40, 0x00, 0x04, 0xE7,  // ....@...
                /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x40, 0x00, 0x04, 0xE8,  // ....@...
                /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x02, 0x01, 0x04, 0x77,  // .......w
                /* 0008 */  0x07, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x01, 0x00, 0x04, 0x70,  // .......p
                /* 0008 */  0x07, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            One, 
            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x0A, 0x20, 0x04, 0x74,  // ..... .t
                /* 0008 */  0x07, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x08, 0x18, 0x04, 0x74,  // .......t
                /* 0008 */  0x07, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Zero, 
            Zero, 
            Zero
        })
        Name (CPC4, Package (0x19)
        {
            0x19, 
            0x04, 
            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x08, 0x00, 0x04, 0x71,  // .......q
                /* 0008 */  0x07, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x08, 0x08, 0x04, 0xCE,  // ........
                /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x08, 0x10, 0x04, 0x71,  // .......q
                /* 0008 */  0x07, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x08, 0x18, 0x04, 0x71,  // .......q
                /* 0008 */  0x07, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x08, 0x08, 0x04, 0x71,  // .......q
                /* 0008 */  0x07, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x08, 0x10, 0x04, 0x74,  // .......t
                /* 0008 */  0x07, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x08, 0x00, 0x04, 0x74,  // .......t
                /* 0008 */  0x07, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x08, 0x08, 0x04, 0x74,  // .......t
                /* 0008 */  0x07, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x40, 0x00, 0x04, 0xE7,  // ....@...
                /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x40, 0x00, 0x04, 0xE8,  // ....@...
                /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x02, 0x01, 0x04, 0x77,  // .......w
                /* 0008 */  0x07, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x01, 0x00, 0x04, 0x70,  // .......p
                /* 0008 */  0x07, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            One, 
            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x0A, 0x20, 0x04, 0x74,  // ..... .t
                /* 0008 */  0x07, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Buffer (0x11)
            {
                /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x08, 0x18, 0x04, 0x74,  // .......t
                /* 0008 */  0x07, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                /* 0010 */  0x00                                             // .
            }, 

            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Package (0x01)
            {
                Package (0x05)
                {
                    Package (0x03)
                    {
                        0x03, 
                        0x04, 
                        0x05
                    }, 

                    One, 
                    Buffer (0x11)
                    {
                        /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x01, 0x00, 0x04, 0x88,  // ........
                        /* 0008 */  0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                        /* 0010 */  0x00                                             // .
                    }, 

                    0x04, 
                    Buffer (0x11)
                    {
                        /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x04, 0x20, 0x04, 0x8F,  // ..... ..
                        /* 0008 */  0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                        /* 0010 */  0x00                                             // .
                    }
                }
            }
        })
        Method (GCPC, 3, NotSerialized)
        {
            ADBG (Concatenate ("_CPC CPU = ", ToDecimalString (Arg0)))
            ADBG (Concatenate ("  _CPC Max P1 = ", ToDecimalString (MXP1)))
            ADBG (Concatenate ("  _CPC BusFrequency = ", ToDecimalString (BSFQ)))
            ADBG (Concatenate ("  _CPC P1 = ", ToDecimalString (Arg1)))
            ADBG (Concatenate ("  _CPC Scaling = ", ToDecimalString (Arg2)))
            Local0 = (MXP1 * Arg2)
            Local0 /= 0x64
            ADBG (Concatenate ("  _CPC.ReferencePerformance (Max P1 * Scaling / 100) = ", ToDecimalString (Local0)))
            CPC3 [0x14] = Local0
            CPC4 [0x14] = Local0
            Local0 = (Arg1 * BSFQ) /* External reference */
            ADBG (Concatenate ("  _CPC.NominalFrequency (P1 * BusFrequency) =", ToDecimalString (Local0)))
            CPC3 [0x16] = Local0
            CPC4 [0x16] = Local0
            Local0 = (Arg1 * Arg2)
            Local0 /= 0x64
            ADBG (Concatenate ("  _CPC.NominalPerformance (P1 * Scaling / 100) = ", ToDecimalString (Local0)))
            CPC3 [0x03] = Local0
            CPC4 [0x03] = Local0
            If ((\_SB.CFGD & 0x01000000))
            {
                If (((\_SB.CFGD & 0x02000000) == Zero))
                {
                    CPC3 [0x02] = 0xFF
                    CPC4 [0x02] = 0xFF
                }
            }

            If (RPEF)
            {
                Return (CPC4) /* \_SB_.PR00.CPC4 */
            }
            Else
            {
                Return (CPC3) /* \_SB_.PR00.CPC3 */
            }
        }

        Method (_CPC, 0, NotSerialized)  // _CPC: Continuous Performance Control
        {
            Return (GCPC (Zero, P100, IS00))
        }
    }
}

