/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20260408 (64-bit version)
 * Copyright (c) 2000 - 2026 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of /home/wangyu/src/hp-xegfx/reports/SysReport/ACPI/SSDT-21.aml
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x0000034D (845)
 *     Revision         0x02
 *     Checksum         0xE7
 *     OEM ID           "HPQOEM"
 *     OEM Table ID     "MS-SSDT"
 *     OEM Revision     0x00003000 (12288)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20200717 (538969879)
 */
DefinitionBlock ("", "SSDT", 2, "HPQOEM", "MS-SSDT", 0x00003000)
{
    External (_SB_.PC00.LPCB.EC0_.ECNT, MethodObj)    // 1 Arguments
    External (P8XH, MethodObj)    // 2 Arguments
    External (PTNT, MethodObj)    // 1 Arguments

    Name (BUFN, Zero)
    Name (MBUF, Buffer (0xFF){})
    Name (TM_T, Zero)
    OperationRegion (MSNV, SystemMemory, 0x63E77818, 0x00000100)
    Field (MSNV, AnyAcc, NoLock, Preserve)
    {
        MSND,   1, 
        DBDE,   1, 
        Offset (0x01), 
        DDMG,   2040
    }

    Method (NGBG, 1, Serialized)
    {
        If (DBDE)
        {
            Local0 = SizeOf (Arg0)
            Name (BUFS, Buffer (Local0){})
            BUFS = Arg0
            While (Local0)
            {
                MDGC (DerefOf (BUFS [(SizeOf (Arg0) - Local0)]))
                Local0--
            }

            DDMG = MBUF /* \MBUF */
        }
        ElseIf ((BUFN != Zero))
        {
            BUFN = Zero
            DDMG = Zero
            MBUF = Zero
        }
    }

    Method (PTMM, 2, Serialized)
    {
        If (DBDE)
        {
            If ((Arg0 == Zero))
            {
                TM_T = Timer
            }
            Else
            {
                NGBG (Arg1)
                Local0 = ((Timer - TM_T) / 0x2710)
                NGBG (Concatenate (ToDecimalString (Local0), "ms; "))
            }
        }
        Else
        {
            NGBG ("")
        }
    }

    Method (MDGC, 1, Serialized)
    {
        MBUF [BUFN] = Arg0
        BUFN += One
        If ((BUFN > 0xFE))
        {
            BUFN &= 0xFE
            UP_L (0x0F)
        }
    }

    Method (UP_L, 1, Serialized)
    {
        Local2 = Arg0
        Local2 <<= 0x04
        MOVE (Local2)
        Local3 = (0xFF - Local2)
        While (Local2)
        {
            MBUF [Local3] = Zero
            Local3++
            Local2--
        }
    }

    Method (MOVE, 1, Serialized)
    {
        Local4 = Arg0
        BUFN = Zero
        Local5 = (0xFF - Local4)
        While (Local5)
        {
            Local5--
            MBUF [BUFN] = DerefOf (MBUF [Local4])
            BUFN++
            Local4++
        }
    }

    Method (MSNT, 1, Serialized)
    {
        If (MSND)
        {
            Return (Zero)
        }

        Switch (ToInteger (Arg0))
        {
            Case (Zero)
            {
                P8XH (Zero, 0xC6)
                If (CondRefOf (\_SB.PC00.LPCB.EC0.ECNT))
                {
                    \_SB.PC00.LPCB.EC0.ECNT (Zero)
                }

                If (CondRefOf (PTNT))
                {
                    PTNT (Zero)
                }

                Return (Zero)
            }
            Case (One)
            {
                P8XH (Zero, 0xC5)
                If (CondRefOf (\_SB.PC00.LPCB.EC0.ECNT))
                {
                    \_SB.PC00.LPCB.EC0.ECNT (One)
                }

                If (CondRefOf (PTNT))
                {
                    PTNT (One)
                }

                Return (Zero)
            }
            Case (0x02)
            {
                P8XH (Zero, 0xC8)
                If (CondRefOf (\_SB.PC00.LPCB.EC0.ECNT))
                {
                    \_SB.PC00.LPCB.EC0.ECNT (0x02)
                }

                If (CondRefOf (PTNT))
                {
                    PTNT (0x02)
                }

                Return (Zero)
            }
            Case (0x03)
            {
                P8XH (Zero, 0xC7)
                If (CondRefOf (\_SB.PC00.LPCB.EC0.ECNT))
                {
                    \_SB.PC00.LPCB.EC0.ECNT (0x03)
                }

                If (CondRefOf (PTNT))
                {
                    PTNT (0x03)
                }

                Return (Zero)
            }
            Default
            {
                Return (0xFF)
            }

        }
    }
}

