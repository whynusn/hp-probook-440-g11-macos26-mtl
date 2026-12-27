/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20260408 (64-bit version)
 * Copyright (c) 2000 - 2026 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of /home/wangyu/src/hp-xegfx/reports/SysReport/ACPI/SSDT-11.aml
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x00000353 (851)
 *     Revision         0x02
 *     Checksum         0xE8
 *     OEM ID           "HP    "
 *     OEM Table ID     "NVTEC"
 *     OEM Revision     0x00000001 (1)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20200717 (538969879)
 */
DefinitionBlock ("", "SSDT", 2, "HP    ", "NVTEC", 0x00000001)
{
    External (_SB_.ED21, MethodObj)    // 1 Arguments
    External (_SB_.ED22, MethodObj)    // 1 Arguments
    External (_SB_.PC00, DeviceObj)
    External (_SB_.PC00.LPCB, DeviceObj)
    External (_SB_.PC00.LPCB.EC0_, DeviceObj)
    External (_SB_.PC00.LPCB.EC0_.ACPR, IntObj)
    External (_SB_.PC00.LPCB.EC0_.ADP_, IntObj)
    External (_SB_.PC00.LPCB.EC0_.BDC_, IntObj)
    External (_SB_.PC00.LPCB.EC0_.BDV_, IntObj)
    External (_SB_.PC00.LPCB.EC0_.CLID, IntObj)
    External (_SB_.PC00.LPCB.EC0_.ECMX, MutexObj)
    External (_SB_.PC00.LPCB.EC0_.ECRG, IntObj)

    Scope (\_SB.PC00.LPCB.EC0)
    {
        Method (EC10, 0, NotSerialized)
        {
            Local0 = \_SB.PC00.LPCB.EC0.CLID /* External reference */
            Return (Local0)
        }

        Method (EC11, 0, NotSerialized)
        {
            Local0 = Zero
            If (CondRefOf (\_SB.ED21))
            {
                If (\_SB.ED21 (Zero))
                {
                    Local0 = \_SB.ED22 (Zero)
                    If (((Local0 == One) || (Local0 == 0x02)))
                    {
                        Return (One)
                    }

                    Return (Zero)
                }
            }

            Acquire (\_SB.PC00.LPCB.EC0.ECMX, 0xFFFF)
            If (\_SB.PC00.LPCB.EC0.ECRG)
            {
                Local0 = \_SB.PC00.LPCB.EC0.ADP /* External reference */
            }

            Release (\_SB.PC00.LPCB.EC0.ECMX)
            Return (Local0)
        }

        Method (EC12, 0, NotSerialized)
        {
            Local0 = Zero
            If (CondRefOf (\_SB.ED21))
            {
                If (\_SB.ED21 (Zero))
                {
                    Local0 = \_SB.ED22 (One)
                    Return (Local0)
                }
            }

            Acquire (\_SB.PC00.LPCB.EC0.ECMX, 0xFFFF)
            If (\_SB.PC00.LPCB.EC0.ECRG)
            {
                Local0 = \_SB.PC00.LPCB.EC0.ACPR /* External reference */
            }

            Release (\_SB.PC00.LPCB.EC0.ECMX)
            Return (Local0)
        }

        Method (EC13, 0, NotSerialized)
        {
            Local0 = Zero
            Acquire (\_SB.PC00.LPCB.EC0.ECMX, 0xFFFF)
            If (\_SB.PC00.LPCB.EC0.ECRG)
            {
                Local1 = \_SB.PC00.LPCB.EC0.BDV /* External reference */
                Local2 = \_SB.PC00.LPCB.EC0.BDC /* External reference */
                Local0 = (Local1 * Local2)
                Divide (Local0, 0x000F4240, Local3, Local0)
                If ((Local3 >= 0x0007A120))
                {
                    Local0++
                }
            }

            Release (\_SB.PC00.LPCB.EC0.ECMX)
            Return (Local0)
        }
    }
}

