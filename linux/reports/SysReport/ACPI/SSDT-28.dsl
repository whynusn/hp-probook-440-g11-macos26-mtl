/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20260408 (64-bit version)
 * Copyright (c) 2000 - 2026 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of /home/wangyu/src/hp-xegfx/reports/SysReport/ACPI/SSDT-28.aml
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x00000D18 (3352)
 *     Revision         0x02
 *     Checksum         0x43
 *     OEM ID           "HPQOEM"
 *     OEM Table ID     "HPPATT"
 *     OEM Revision     0x00001000 (4096)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20200717 (538969879)
 */
DefinitionBlock ("", "SSDT", 2, "HPQOEM", "HPPATT", 0x00001000)
{
    External (_SB_.IETM, UnknownObj)
    External (_SB_.IETM.ODVP, MethodObj)    // 0 Arguments
    External (_SB_.PC00.LPCB.EC0_, DeviceObj)
    External (_SB_.PC00.LPCB.EC0_._Q06, MethodObj)    // 0 Arguments
    External (_SB_.PC00.LPCB.EC0_._Q08, MethodObj)    // 0 Arguments
    External (_SB_.PC00.LPCB.EC0_._Q09, MethodObj)    // 0 Arguments
    External (_SB_.PC00.LPCB.EC0_._Q14, MethodObj)    // 0 Arguments
    External (_SB_.PC00.LPCB.EC0_._Q30, MethodObj)    // 0 Arguments
    External (_SB_.PC00.LPCB.EC0_._Q31, MethodObj)    // 0 Arguments
    External (_SB_.PC00.LPCB.EC0_.BFC_, IntObj)
    External (_SB_.PC00.LPCB.EC0_.EC12, MethodObj)    // 0 Arguments
    External (_SB_.PC00.LPCB.EC0_.EC18, MethodObj)    // 0 Arguments
    External (_SB_.PC00.LPCB.EC0_.EC22, MethodObj)    // 0 Arguments
    External (_SB_.PC00.LPCB.EC0_.EC23, MethodObj)    // 0 Arguments
    External (_SB_.PC00.LPCB.EC0_.ECMX, MutexObj)
    External (_SB_.PC00.LPCB.EC0_.ECRG, IntObj)
    External (_SB_.PC00.LPCB.EC0_.INDI, IntObj)
    External (_SB_.PC00.LPCB.EC0_.SEN4, DeviceObj)
    External (_SB_.WMIV, DeviceObj)
    External (_SB_.WMIV.EC25, MethodObj)    // 0 Arguments
    External (_TZ_.GFXZ._TMP, MethodObj)    // 0 Arguments
    External (ED80, FieldUnitObj)
    External (ED81, FieldUnitObj)
    External (ED82, FieldUnitObj)
    External (ED83, FieldUnitObj)
    External (ED84, FieldUnitObj)
    External (ED85, FieldUnitObj)
    External (ED90, FieldUnitObj)
    External (ED91, FieldUnitObj)
    External (ED92, FieldUnitObj)
    External (ED93, FieldUnitObj)
    External (ED94, FieldUnitObj)
    External (ED95, FieldUnitObj)
    External (EDA0, FieldUnitObj)
    External (EDA1, FieldUnitObj)
    External (EDA2, FieldUnitObj)
    External (EDA3, FieldUnitObj)
    External (EDA4, FieldUnitObj)
    External (EDA5, FieldUnitObj)
    External (EDA6, FieldUnitObj)
    External (EDA7, FieldUnitObj)
    External (EDA8, FieldUnitObj)
    External (ODVE, IntObj)

    Scope (\_SB)
    {
        Name (ED00, Zero)
        Name (ED01, Zero)
        Method (ED20, 0, Serialized)
        {
            If (ED81)
            {
                EDA0 = \_SB.PC00.LPCB.EC0.EC18 ()
                EDA1 = \_SB.PC00.LPCB.EC0.EC12 ()
                EDA2 = \_SB.PC00.LPCB.EC0.EC22 ()
                Acquire (\_SB.PC00.LPCB.EC0.ECMX, 0xFFFF)
                If (\_SB.PC00.LPCB.EC0.ECRG)
                {
                    EDA3 = \_SB.PC00.LPCB.EC0.BFC /* External reference */
                }

                Release (\_SB.PC00.LPCB.EC0.ECMX)
            }

            If (ED82)
            {
                Local0 = \_TZ.GFXZ._TMP ()
                Local1 = (Local0 - 0x0AAC)
                Local0 = (Local1 / 0x0A)
                EDA4 = Local0
            }

            If (ED83)
            {
                Local0 = \_SB.PC00.LPCB.EC0.EC23 ()
                If (((Local0 & 0x40) == 0x40))
                {
                    EDA5 = One
                }
                Else
                {
                    EDA5 = Zero
                }
            }

            If (ED84)
            {
                If (CondRefOf (\_SB.WMIV.EC25))
                {
                    Local0 = \_SB.WMIV.EC25 ()
                    EDA6 = DerefOf (Local0 [One])
                }
            }

            If (ED85)
            {
                EDA8 = \ODVE /* External reference */
            }
        }

        Method (ED21, 1, Serialized)
        {
            If (!ED90)
            {
                Return (Zero)
            }

            Switch (ToInteger (Arg0))
            {
                Case (Zero)
                {
                    If (ED91)
                    {
                        Return (One)
                    }
                }
                Case (One)
                {
                    If (ED92)
                    {
                        Return (One)
                    }
                }
                Case (0x02)
                {
                    If (ED93)
                    {
                        Return (One)
                    }
                }
                Case (0x03)
                {
                    If (ED84)
                    {
                        Return (One)
                    }
                }
                Case (0x04)
                {
                    If (ED85)
                    {
                        Return (One)
                    }
                }

            }

            Return (Zero)
        }

        Method (ED22, 1, Serialized)
        {
            Switch (ToInteger (Arg0))
            {
                Case (Zero)
                {
                    Return (EDA0) /* External reference */
                }
                Case (One)
                {
                    Return (EDA1) /* External reference */
                }
                Case (0x02)
                {
                    Return (EDA2) /* External reference */
                }
                Case (0x03)
                {
                    Return (EDA3) /* External reference */
                }
                Case (0x04)
                {
                    Return (EDA4) /* External reference */
                }
                Case (0x05)
                {
                    Return (EDA5) /* External reference */
                }
                Case (0x06)
                {
                    Return (EDA6) /* External reference */
                }
                Case (0x07)
                {
                    Return (EDA8) /* External reference */
                }

            }

            Return (0xFFFFFFFF)
        }
    }

    Scope (\_SB.WMIV)
    {
        Method (ED41, 0, Serialized)
        {
            Local0 = Package (0x02)
                {
                    Zero, 
                    Buffer (0x04)
                    {
                         0x00, 0x00, 0x00, 0x00                           // ....
                    }
                }
            CreateBitField (DerefOf (Local0 [One]), Zero, OT00)
            CreateBitField (DerefOf (Local0 [One]), One, OT01)
            CreateBitField (DerefOf (Local0 [One]), 0x02, OT02)
            CreateBitField (DerefOf (Local0 [One]), 0x03, OT03)
            CreateBitField (DerefOf (Local0 [One]), 0x04, OT04)
            CreateBitField (DerefOf (Local0 [One]), 0x05, OT05)
            If (ED80)
            {
                OT00 = One
                If (ED81)
                {
                    OT01 = One
                }

                If (ED82)
                {
                    OT02 = One
                }

                If (ED83)
                {
                    OT03 = One
                }

                If (ED84)
                {
                    OT04 = One
                }

                If (ED85)
                {
                    OT05 = One
                }
            }

            Return (Local0)
        }

        Method (ED42, 0, Serialized)
        {
            Local0 = Package (0x02)
                {
                    Zero, 
                    Buffer (0x04)
                    {
                         0x00, 0x00, 0x00, 0x00                           // ....
                    }
                }
            CreateBitField (DerefOf (Local0 [One]), Zero, OT00)
            CreateBitField (DerefOf (Local0 [One]), One, OT01)
            CreateBitField (DerefOf (Local0 [One]), 0x02, OT02)
            CreateBitField (DerefOf (Local0 [One]), 0x03, OT03)
            CreateBitField (DerefOf (Local0 [One]), 0x04, OT04)
            CreateBitField (DerefOf (Local0 [One]), 0x05, OT05)
            If (ED80)
            {
                If (ED90)
                {
                    OT00 = One
                }

                If (ED91)
                {
                    OT01 = One
                }

                If (ED92)
                {
                    OT02 = One
                }

                If (ED93)
                {
                    OT03 = One
                }

                If (ED94)
                {
                    OT04 = One
                }

                If (ED95)
                {
                    OT05 = One
                }
            }

            Return (Local0)
        }

        Method (ED43, 1, Serialized)
        {
            CreateBitField (Arg0, Zero, OT00)
            CreateBitField (Arg0, One, OT01)
            CreateBitField (Arg0, 0x02, OT02)
            CreateBitField (Arg0, 0x03, OT03)
            CreateBitField (Arg0, 0x04, OT04)
            CreateBitField (Arg0, 0x05, OT05)
            ED90 = OT00 /* \_SB_.WMIV.ED43.OT00 */
            If (ED81)
            {
                ED91 = OT01 /* \_SB_.WMIV.ED43.OT01 */
            }

            If (ED82)
            {
                ED92 = OT02 /* \_SB_.WMIV.ED43.OT02 */
                If (((\_SB.ED01 == One) && (ED92 == Zero)))
                {
                    \_SB.ED01 = Zero
                    If (CondRefOf (\_SB.PC00.LPCB.EC0.SEN4))
                    {
                        Notify (\_SB.PC00.LPCB.EC0.SEN4, 0x90) // Device-Specific
                    }
                }
            }

            If (ED83)
            {
                ED93 = OT03 /* \_SB_.WMIV.ED43.OT03 */
            }

            If (ED84)
            {
                ED94 = OT04 /* \_SB_.WMIV.ED43.OT04 */
            }

            If (ED85)
            {
                ED95 = OT05 /* \_SB_.WMIV.ED43.OT05 */
            }

            Return (Package (0x01)
            {
                Zero
            })
        }

        Method (ED44, 0, Serialized)
        {
            Local0 = Package (0x02)
                {
                    Zero, 
                    Buffer (0x04)
                    {
                         0x00, 0x00, 0x00, 0x00                           // ....
                    }
                }
            CreateByteField (DerefOf (Local0 [One]), Zero, BYT0)
            BYT0 = \_SB.PC00.LPCB.EC0.EC18 ()
            Return (Local0)
        }

        Method (ED45, 1, Serialized)
        {
            CreateByteField (Arg0, Zero, BYT0)
            EDA0 = BYT0 /* \_SB_.WMIV.ED45.BYT0 */
            If ((ED90 && ED91))
            {
                \_SB.PC00.LPCB.EC0._Q06 ()
                \_SB.PC00.LPCB.EC0._Q08 ()
            }

            Return (Package (0x01)
            {
                Zero
            })
        }

        Method (ED46, 0, Serialized)
        {
            Local0 = Package (0x02)
                {
                    Zero, 
                    Buffer (0x04)
                    {
                         0x00, 0x00, 0x00, 0x00                           // ....
                    }
                }
            CreateWordField (DerefOf (Local0 [One]), Zero, WRD0)
            WRD0 = \_SB.PC00.LPCB.EC0.EC12 ()
            Return (Local0)
        }

        Method (ED47, 1, Serialized)
        {
            CreateWordField (Arg0, Zero, WRD0)
            EDA1 = WRD0 /* \_SB_.WMIV.ED47.WRD0 */
            If ((ED90 && ED91))
            {
                \_SB.PC00.LPCB.EC0._Q06 ()
            }

            Return (Package (0x01)
            {
                Zero
            })
        }

        Method (ED48, 0, Serialized)
        {
            Local0 = Package (0x02)
                {
                    Zero, 
                    Buffer (0x04)
                    {
                         0x00, 0x00, 0x00, 0x00                           // ....
                    }
                }
            CreateByteField (DerefOf (Local0 [One]), Zero, BYT0)
            BYT0 = \_SB.PC00.LPCB.EC0.EC22 ()
            Return (Local0)
        }

        Method (ED49, 1, Serialized)
        {
            CreateByteField (Arg0, Zero, BYT0)
            EDA2 = BYT0 /* \_SB_.WMIV.ED49.BYT0 */
            If ((ED90 && ED91))
            {
                \_SB.PC00.LPCB.EC0._Q09 ()
            }

            Return (Package (0x01)
            {
                Zero
            })
        }

        Method (ED4A, 0, Serialized)
        {
            Local0 = Package (0x02)
                {
                    Zero, 
                    Buffer (0x04)
                    {
                         0x00, 0x00, 0x00, 0x00                           // ....
                    }
                }
            CreateWordField (DerefOf (Local0 [One]), Zero, WRD0)
            If ((ED90 && ED92))
            {
                WRD0 = EDA4 /* External reference */
            }
            Else
            {
                Local1 = \_TZ.GFXZ._TMP ()
                Local2 = (Local1 - 0x0AAC)
                Local1 = (Local2 / 0x0A)
                WRD0 = Local1
            }

            Return (Local0)
        }

        Method (ED4B, 1, Serialized)
        {
            CreateByteField (Arg0, Zero, BYT0)
            If ((ED90 && ED92))
            {
                EDA4 = BYT0 /* \_SB_.WMIV.ED4B.BYT0 */
                \_SB.ED01 = One
                If (CondRefOf (\_SB.PC00.LPCB.EC0.SEN4))
                {
                    Notify (\_SB.PC00.LPCB.EC0.SEN4, 0x90) // Device-Specific
                }
            }

            Return (Package (0x01)
            {
                Zero
            })
        }

        Method (ED4E, 1, Serialized)
        {
            CreateDWordField (Arg0, Zero, DWD0)
            EDA6 = DWD0 /* \_SB_.WMIV.ED4E.DWD0 */
            If ((ED90 && ED94))
            {
                \_SB.PC00.LPCB.EC0._Q14 ()
            }

            Return (Package (0x01)
            {
                Zero
            })
        }

        Method (ED4C, 0, Serialized)
        {
            Local0 = Package (0x02)
                {
                    Zero, 
                    Buffer (0x04)
                    {
                         0x00, 0x00, 0x00, 0x00                           // ....
                    }
                }
            CreateByteField (DerefOf (Local0 [One]), Zero, BYT0)
            Local1 = \_SB.PC00.LPCB.EC0.EC23 ()
            If ((Local1 & 0x40))
            {
                BYT0 = One
            }

            Return (Local0)
        }

        Method (ED4D, 1, Serialized)
        {
            CreateByteField (Arg0, Zero, BYT0)
            EDA5 = BYT0 /* \_SB_.WMIV.ED4D.BYT0 */
            If ((ED90 && ED93))
            {
                If ((EDA5 == Zero))
                {
                    \_SB.PC00.LPCB.EC0._Q30 ()
                }
                ElseIf ((EDA5 == One))
                {
                    \_SB.PC00.LPCB.EC0._Q31 ()
                }
            }

            Return (Package (0x01)
            {
                Zero
            })
        }

        Method (ED4F, 0, Serialized)
        {
            Local0 = Package (0x02)
                {
                    Zero, 
                    Buffer (0x04)
                    {
                         0x00, 0x00, 0x00, 0x00                           // ....
                    }
                }
            CreateByteField (DerefOf (Local0 [One]), Zero, BYT0)
            BYT0 = EDA7 /* External reference */
            Return (Local0)
        }

        Method (ED50, 0, Serialized)
        {
            Local0 = Package (0x02)
                {
                    Zero, 
                    Buffer (0x04)
                    {
                         0x00, 0x00, 0x00, 0x00                           // ....
                    }
                }
            CreateByteField (DerefOf (Local0 [One]), Zero, BYT0)
            BYT0 = EDA8 /* External reference */
            Return (Local0)
        }

        Method (ED51, 1, Serialized)
        {
            CreateByteField (Arg0, Zero, BYT0)
            EDA8 = BYT0 /* \_SB_.WMIV.ED51.BYT0 */
            If ((ED90 && ED95))
            {
                \ODVE = BYT0 /* \_SB_.WMIV.ED51.BYT0 */
                \_SB.IETM.ODVP ()
                Notify (\_SB.IETM, 0x88) // Device-Specific
            }

            Return (Package (0x01)
            {
                Zero
            })
        }

        Method (ED40, 3, Serialized)
        {
            If (!\_SB.ED00)
            {
                \_SB.ED20 ()
                \_SB.ED00 = One
            }

            Switch (ToInteger (Arg0))
            {
                Case (Zero)
                {
                    Return (ED41 ())
                }
                Case (0x02)
                {
                    Return (ED42 ())
                }
                Case (0x03)
                {
                    Return (ED43 (Arg2))
                }
                Case (0x04)
                {
                    Return (ED44 ())
                }
                Case (0x05)
                {
                    Return (ED45 (Arg2))
                }
                Case (0x06)
                {
                    Return (ED46 ())
                }
                Case (0x07)
                {
                    If (ED81)
                    {
                        Return (ED47 (Arg2))
                    }
                }
                Case (0x08)
                {
                    Return (ED48 ())
                }
                Case (0x09)
                {
                    If (ED81)
                    {
                        Return (ED49 (Arg2))
                    }
                }
                Case (0x0A)
                {
                    Return (ED4A ())
                }
                Case (0x0B)
                {
                    If (ED82)
                    {
                        Return (ED4B (Arg2))
                    }
                }
                Case (0x0C)
                {
                    Return (ED4C ())
                }
                Case (0x0D)
                {
                    If (ED83)
                    {
                        Return (ED4D (Arg2))
                    }
                }
                Case (0x0F)
                {
                    If (ED84)
                    {
                        Return (ED4E (Arg2))
                    }
                }
                Case (0x10)
                {
                    Return (ED4F ())
                }
                Case (0x12)
                {
                    Return (ED50 ())
                }
                Case (0x13)
                {
                    If (ED85)
                    {
                        Return (ED51 (Arg2))
                    }
                }

            }

            Return (Package (0x01)
            {
                0x04
            })
        }
    }
}

