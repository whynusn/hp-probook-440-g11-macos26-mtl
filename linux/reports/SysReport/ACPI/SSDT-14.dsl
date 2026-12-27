/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20260408 (64-bit version)
 * Copyright (c) 2000 - 2026 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of /home/wangyu/src/hp-xegfx/reports/SysReport/ACPI/SSDT-14.aml
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x00001A39 (6713)
 *     Revision         0x02
 *     Checksum         0xA8
 *     OEM ID           "HP    "
 *     OEM Table ID     "UcsiAcpi"
 *     OEM Revision     0x00000001 (1)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20200717 (538969879)
 */
DefinitionBlock ("", "SSDT", 2, "HP    ", "UcsiAcpi", 0x00000001)
{
    External (_SB_.PC00, DeviceObj)
    External (_SB_.PC00.LPCB, DeviceObj)
    External (_SB_.PC00.LPCB.EC0_, DeviceObj)
    External (_SB_.PC00.LPCB.EC0_.ECMX, MutexObj)
    External (_SB_.PC00.LPCB.EC0_.ECRG, IntObj)
    External (_SB_.PC00.LPCB.EC0_.ECRM, OpRegionObj)
    External (_SB_.PC00.LPCB.EC0_.UB00, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UB01, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UB02, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UB03, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UB04, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UB05, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UB06, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UB07, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UB08, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UB09, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UB0A, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UB0B, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UB0C, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UB0D, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UB0E, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UB0F, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UB10, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UB11, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UB12, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UB13, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UB14, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UB15, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UB16, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UB17, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UB18, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UB19, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UCMD, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UCST, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UOTP, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.UPTO, FieldUnitObj)

    Scope (\_SB.PC00.LPCB.EC0)
    {
        Method (_Q27, 0, NotSerialized)  // _Qxx: EC Query, xx=0x00-0xFF
        {
            Debug = "Enter Q27"
            UNL1 = 0xC027
            \_SB.UBTC.UQDC ()
            Debug = "Exit Q27"
            UNL1 = 0xCF27
        }
    }

    Scope (\_SB)
    {
        Name (UNL1, Zero)
        Name (UNL2, Buffer (0x20){})
        Device (UBTC)
        {
            Name (_HID, EisaId ("USBC000"))  // _HID: Hardware ID
            Name (_CID, EisaId ("PNP0CA0"))  // _CID: Compatible ID
            Name (_UID, One)  // _UID: Unique ID
            Name (_DDN, "USB Type-C")  // _DDN: DOS Device Name
            Name (_ADR, Zero)  // _ADR: Address
            Name (UBCB, 0x63E4D000)
            Name (UBCL, 0x00001000)
            Name (CRS, Buffer (0x0E)
            {
                /* 0000 */  0x86, 0x09, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00,  // ........
                /* 0008 */  0x00, 0x10, 0x00, 0x00, 0x79, 0x00               // ....y.
            })
            Mutex (UMUT, 0x00)
            Name (UTE1, Zero)
            Mutex (UMU1, 0x00)
            Name (UTE2, Zero)
            Mutex (UMU2, 0x00)
            OperationRegion (USBC, SystemMemory, UBCB, 0x30)
            Field (USBC, ByteAcc, Lock, Preserve)
            {
                VER1,   8, 
                VER2,   8, 
                RSV1,   8, 
                RSV2,   8, 
                CCI0,   8, 
                CCI1,   8, 
                CCI2,   8, 
                CCI3,   8, 
                CTL0,   8, 
                CTL1,   8, 
                CTL2,   8, 
                CTL3,   8, 
                CTL4,   8, 
                CTL5,   8, 
                CTL6,   8, 
                CTL7,   8, 
                MGI0,   8, 
                MGI1,   8, 
                MGI2,   8, 
                MGI3,   8, 
                MGI4,   8, 
                MGI5,   8, 
                MGI6,   8, 
                MGI7,   8, 
                MGI8,   8, 
                MGI9,   8, 
                MGIA,   8, 
                MGIB,   8, 
                MGIC,   8, 
                MGID,   8, 
                MGIE,   8, 
                MGIF,   8, 
                MGO0,   8, 
                MGO1,   8, 
                MGO2,   8, 
                MGO3,   8, 
                MGO4,   8, 
                MGO5,   8, 
                MGO6,   8, 
                MGO7,   8, 
                MGO8,   8, 
                MGO9,   8, 
                MGOA,   8, 
                MGOB,   8, 
                MGOC,   8, 
                MGOD,   8, 
                MGOE,   8, 
                MGOF,   8
            }

            Method (_CRS, 0, Serialized)  // _CRS: Current Resource Settings
            {
                CreateDWordField (CRS, 0x04, CBAS)
                CBAS = UBCB /* \_SB_.UBTC.UBCB */
                Return (CRS) /* \_SB_.UBTC.CRS_ */
            }

            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                Return (0x0F)
            }

            Method (_DSM, 4, Serialized)  // _DSM: Device-Specific Method
            {
                Debug = "Enter UCSI _DSM"
                If ((Arg0 == ToUUID ("6f8398c2-7ca4-11e4-ad36-631042b5008f") /* Unknown UUID */))
                {
                    Debug = "Arg2 = "
                    Debug = Arg2
                    Switch (ToInteger (Arg2))
                    {
                        Case (Zero)
                        {
                            UNL1 = 0x0D50
                            Debug = "Exit UCSI _DSM Arg2=0"
                            Return (Buffer (One)
                            {
                                 0x0F                                             // .
                            })
                        }
                        Case (One)
                        {
                            UNL1 = 0x0D51
                            \_SB.UBTC.CCI0 = Zero
                            \_SB.UBTC.CCI1 = Zero
                            \_SB.UBTC.CCI2 = Zero
                            \_SB.UBTC.CCI3 = Zero
                            If ((\_SB.UBTC.CTL0 == One))
                            {
                                If ((URST () == One))
                                {
                                    \_SB.UBTC.CCI0 = Zero
                                    \_SB.UBTC.CCI1 = Zero
                                    \_SB.UBTC.CCI2 = Zero
                                    \_SB.UBTC.CCI3 = 0x08
                                    Notify (\_SB.UBTC, 0x80) // Status Change
                                }
                            }
                            Else
                            {
                                UOTE ()
                            }
                        }
                        Case (0x02)
                        {
                            UNL1 = 0x0D52
                        }
                        Case (0x03)
                        {
                            Debug = "Exit UCSI _DSM Arg2=3"
                            Return (Zero)
                        }

                    }
                }

                Debug = "Exit UCSI _DSM"
                Return (Buffer (One)
                {
                     0x00                                             // .
                })
            }

            Method (UCL1, 0, Serialized)
            {
                Debug = "Enter UCL1"
                UNL1 = 0xA001
                Local0 = Zero
                If (Acquire (UMU1, 0xFFFF))
                {
                    Return (Zero)
                }

                Local0 = 0xFFFFFFFFFFFFFFFE
                UTE1 &= Local0
                Release (UMU1)
                If (Acquire (UMU2, 0xFFFF))
                {
                    Return (Zero)
                }

                UTE2 = Zero
                Release (UMU2)
                Debug = "Exit UCL1"
                Return (Zero)
            }

            Method (UCRT, 1, Serialized)
            {
                Debug = "Enter UCRT"
                Local0 = Zero
                Local3 = Zero
                UETO (Arg0)
                If (Acquire (UMU1, 0xFFFF))
                {
                    Return (Zero)
                }

                Local1 = (UTE1 & One)
                Release (UMU1)
                If ((Local1 == One))
                {
                    If (!Acquire (UMUT, 0x03E8))
                    {
                        If (Acquire (UMU2, 0xFFFF))
                        {
                            Return (Zero)
                        }

                        Local2 = UTE2 /* \_SB_.UBTC.UTE2 */
                        Release (UMU2)
                        Debug = "Resignal EC to fetch cmd"
                        If ((UDHX (Local2) != One))
                        {
                            Local3 = One
                        }

                        Release (UMUT)
                    }
                    Else
                    {
                        UNL1 = 0xF031
                        Debug = "UCRT UMUT timeout"
                        Local3 = One
                    }
                }

                If ((Local3 == One))
                {
                    Debug = "UCRT bad exit"
                    Local0 = One
                    \_SB.UBTC.UCL1 ()
                }

                Debug = "Exit UCRT"
                Return (Local0)
            }

            Method (UQDC, 0, Serialized)
            {
                Debug = "Enter UQDC"
                If (\_SB.PC00.LPCB.EC0.ECRG)
                {
                    Local5 = Zero
                    If (Acquire (UMU1, 0xFFFF))
                    {
                        Return (Zero)
                    }

                    Local0 = UTE1 /* \_SB_.UBTC.UTE1 */
                    Release (UMU1)
                    If (Acquire (\_SB.PC00.LPCB.EC0.ECMX, 0xFFFF))
                    {
                        Return (Zero)
                    }

                    UNL1 = 0xC001
                    Local2 = \_SB.PC00.LPCB.EC0.UCST /* External reference */
                    Release (\_SB.PC00.LPCB.EC0.ECMX)
                    Debug = "UCST = "
                    Debug = Local2
                    Switch (ToInteger (Local2))
                    {
                        Case (Zero)
                        {
                            Local1 = (Local0 & One)
                            If ((Local1 != Zero))
                            {
                                Debug = "ASL slow execution timeout"
                                \_SB.UBTC.UCL1 ()
                            }

                            Return (One)
                        }
                        Case (One)
                        {
                            Return (Zero)
                        }
                        Case (0x02)
                        {
                            UNL1 = 0xC002
                            Local1 = (Local0 & One)
                            If ((Local1 != Zero))
                            {
                                Local3 = UTTE ()
                                If ((Local3 == One))
                                {
                                    UNL2 [Zero] = "UQ-0"
                                    Debug = "Exit UQDC Cmd Fetched"
                                    Return (One)
                                }

                                UNL2 [Zero] = "UQDC() failout."
                                UNL1 = 0xF002
                                Local5 = One
                            }
                            Else
                            {
                                Debug = "Panic cleanup"
                                Local5 = One
                            }
                        }
                        Case (0x04)
                        {
                            UNL1 = 0xC003
                            UNL2 [Zero] = "UQ-F"
                            If ((UCRT (Local2) == One))
                            {
                                UNL2 [Zero] = "FOOK - FullResp override."
                            }
                        }
                        Case (0x05)
                        {
                            UNL1 = 0xC003
                            UNL2 [Zero] = "UQ-F"
                            If ((UCRT (Local2) == One))
                            {
                                UNL2 [Zero] = "FOOK - AbbrevResp override."
                            }
                        }
                        Case (0x07)
                        {
                            UNL2 [Zero] = "EC indicate cmdFail"
                            UNL1 = 0xF003
                            Local5 = One
                        }
                        Default
                        {
                            UNL1 = 0xF004
                            Local5 = One
                        }

                    }
                }
                Else
                {
                    Debug = "UQDC Fail ECREG"
                    Local5 = One
                }

                If ((Local5 == One))
                {
                    UNL1 = 0xF005
                    UNL2 [Zero] = "BigErr!Cleanup."
                    Debug = "UQDC Exit Big Error Cleanup"
                    \_SB.UBTC.UCL1 ()
                    Return (Zero)
                }

                Debug = "Exit UQDC"
                Return (One)
            }

            Method (UTTE, 0, Serialized)
            {
                Debug = "Enter UTTE"
                Local0 = One
                If (Acquire (UMUT, 0x03E8))
                {
                    UNL1 = 0xF0F0
                    Debug = "UTTE UMUT timeout"
                    Local0 = Zero
                }
                Else
                {
                    If (\_SB.PC00.LPCB.EC0.ECRG)
                    {
                        UNL1 = 0xA003
                        If (Acquire (\_SB.PC00.LPCB.EC0.ECMX, 0xFFFF))
                        {
                            Return (Zero)
                        }

                        If (Acquire (UMU2, 0xFFFF))
                        {
                            Return (Zero)
                        }

                        \_SB.PC00.LPCB.EC0.UB00 = \_SB.UBTC.RSV1
                        \_SB.PC00.LPCB.EC0.UB01 = \_SB.UBTC.RSV2
                        \_SB.PC00.LPCB.EC0.UB02 = \_SB.UBTC.CTL0
                        \_SB.PC00.LPCB.EC0.UB03 = \_SB.UBTC.CTL1
                        \_SB.PC00.LPCB.EC0.UB04 = \_SB.UBTC.CTL2
                        \_SB.PC00.LPCB.EC0.UB05 = \_SB.UBTC.CTL3
                        \_SB.PC00.LPCB.EC0.UB06 = \_SB.UBTC.CTL4
                        \_SB.PC00.LPCB.EC0.UB07 = \_SB.UBTC.CTL5
                        \_SB.PC00.LPCB.EC0.UB08 = \_SB.UBTC.CTL6
                        \_SB.PC00.LPCB.EC0.UB09 = \_SB.UBTC.CTL7
                        If ((0x1A == UTE2))
                        {
                            \_SB.PC00.LPCB.EC0.UB0A = \_SB.UBTC.MGO0
                            \_SB.PC00.LPCB.EC0.UB0B = \_SB.UBTC.MGO1
                            \_SB.PC00.LPCB.EC0.UB0C = \_SB.UBTC.MGO2
                            \_SB.PC00.LPCB.EC0.UB0D = \_SB.UBTC.MGO3
                            \_SB.PC00.LPCB.EC0.UB0E = \_SB.UBTC.MGO4
                            \_SB.PC00.LPCB.EC0.UB0F = \_SB.UBTC.MGO5
                            \_SB.PC00.LPCB.EC0.UB10 = \_SB.UBTC.MGO6
                            \_SB.PC00.LPCB.EC0.UB11 = \_SB.UBTC.MGO7
                            \_SB.PC00.LPCB.EC0.UB12 = \_SB.UBTC.MGO8
                            \_SB.PC00.LPCB.EC0.UB13 = \_SB.UBTC.MGO9
                            \_SB.PC00.LPCB.EC0.UB14 = \_SB.UBTC.MGOA
                            \_SB.PC00.LPCB.EC0.UB15 = \_SB.UBTC.MGOB
                            \_SB.PC00.LPCB.EC0.UB16 = \_SB.UBTC.MGOC
                            \_SB.PC00.LPCB.EC0.UB17 = \_SB.UBTC.MGOD
                            \_SB.PC00.LPCB.EC0.UB18 = \_SB.UBTC.MGOE
                            \_SB.PC00.LPCB.EC0.UB19 = \_SB.UBTC.MGOF
                        }

                        \_SB.PC00.LPCB.EC0.UOTP = One
                        Debug = "UTTE Work done"
                        Release (UMU2)
                        Release (\_SB.PC00.LPCB.EC0.ECMX)
                        UNL1 = 0xA004
                    }
                    Else
                    {
                        UNL2 [Zero] = "UTTE fail ECREG"
                        UNL1 = 0xF006
                        Debug = "UTTE fail ECREG"
                        Local0 = Zero
                    }

                    UCL1 ()
                }

                Release (UMUT)
                Debug = "Exit UTTE"
                Return (Local0)
            }

            Method (UDCT, 0, Serialized)
            {
                Debug = "Enter UDCT"
                UNL1 = 0xA011
                If ((\_SB.UBTC.CTL1 != Zero))
                {
                    Debug = "Exit UDCT Long"
                    Return (0x1A)
                }

                Debug = "Exit UDCT short"
                Return (0x0A)
            }

            Method (UDHX, 1, Serialized)
            {
                Debug = "Enter UDHX"
                Local0 = Zero
                Local1 = 0x03
                If ((Arg0 == 0x1A))
                {
                    Local1 = 0x04
                }

                If (\_SB.PC00.LPCB.EC0.ECRG)
                {
                    If (Acquire (\_SB.PC00.LPCB.EC0.ECMX, 0xFFFF))
                    {
                        Return (Zero)
                    }

                    \_SB.PC00.LPCB.EC0.UCMD = Local1
                    \_SB.PC00.LPCB.EC0.UOTP = One
                    Release (\_SB.PC00.LPCB.EC0.ECMX)
                    UNL1 = 0xA020
                    Local0 = One
                }
                Else
                {
                    UNL2 [Zero] = "UDHX-Fail ECREG"
                    UNL1 = 0xF008
                    Debug = "UDHX fail ECREG"
                }

                Debug = "Exit UDHX"
                Return (Local0)
            }

            Method (UOTE, 0, Serialized)
            {
                Debug = "Enter UOTE"
                Local3 = One
                If (Acquire (UMUT, 0x03E8))
                {
                    UNL1 = 0xF011
                    Debug = "UMUT dumping command"
                    Return (Zero)
                }

                If (Acquire (UMU1, 0xFFFF))
                {
                    Return (Zero)
                }

                Local0 = (UTE1 & One)
                If ((Local0 == Zero))
                {
                    UTE1 |= One
                    Local2 = UDCT ()
                    If (Acquire (UMU2, 0xFFFF))
                    {
                        Return (Zero)
                    }

                    UTE2 = Local2
                    Release (UMU2)
                    If ((UDHX (Local2) != One))
                    {
                        UNL2 [Zero] = "UOTE-Fail ECREG"
                        UNL1 = 0xF008
                        Debug = "UOTE Fail ECREG"
                        Local3 = Zero
                    }
                }
                Else
                {
                    Debug = "OUTCMD already started"
                    If (Acquire (\_SB.PC00.LPCB.EC0.ECMX, 0xFFFF))
                    {
                        Return (Zero)
                    }

                    Local4 = \_SB.PC00.LPCB.EC0.UCST /* External reference */
                    Release (\_SB.PC00.LPCB.EC0.ECMX)
                    If ((Local4 == Zero))
                    {
                        Debug = "EC is illegally IDLE cleanup"
                        Local3 = Zero
                    }
                }

                Release (UMU1)
                If ((Local3 == Zero))
                {
                    UCL1 ()
                }

                Release (UMUT)
                Debug = "Exit UOTE"
                Return (Local3)
            }

            Method (UETO, 1, Serialized)
            {
                Debug = "Enter UETO"
                If (Acquire (UMUT, 0x03E8))
                {
                    UNL2 [Zero] = "UETO-failUMUTacquire"
                    UNL1 = 0xCF01
                    Debug = "UETO UMUT timeout"
                    Return (Zero)
                }

                UNL1 = 0xCF00
                If ((Arg0 == 0x04))
                {
                    Local1 = 0x18
                    UNL2 [Zero] = "FullUETO"
                    UNL1 = 0xCF10
                }
                ElseIf ((Arg0 == 0x05))
                {
                    Local1 = 0x08
                    UNL2 [Zero] = "AbbrvUETO"
                    UNL1 = 0xCF11
                }

                \_SB.UBTC.VER1 = \_SB.PC00.LPCB.EC0.UB00 /* External reference */
                \_SB.UBTC.VER2 = \_SB.PC00.LPCB.EC0.UB01 /* External reference */
                \_SB.UBTC.RSV1 = \_SB.PC00.LPCB.EC0.UB02 /* External reference */
                \_SB.UBTC.RSV2 = \_SB.PC00.LPCB.EC0.UB03 /* External reference */
                \_SB.UBTC.CCI0 = \_SB.PC00.LPCB.EC0.UB04 /* External reference */
                \_SB.UBTC.CCI1 = \_SB.PC00.LPCB.EC0.UB05 /* External reference */
                \_SB.UBTC.CCI2 = \_SB.PC00.LPCB.EC0.UB06 /* External reference */
                \_SB.UBTC.CCI3 = \_SB.PC00.LPCB.EC0.UB07 /* External reference */
                If ((0x18 == Local1))
                {
                    UNL1 = 0xCF13
                    \_SB.UBTC.MGI0 = \_SB.PC00.LPCB.EC0.UB08 /* External reference */
                    \_SB.UBTC.MGI1 = \_SB.PC00.LPCB.EC0.UB09 /* External reference */
                    \_SB.UBTC.MGI2 = \_SB.PC00.LPCB.EC0.UB0A /* External reference */
                    \_SB.UBTC.MGI3 = \_SB.PC00.LPCB.EC0.UB0B /* External reference */
                    \_SB.UBTC.MGI4 = \_SB.PC00.LPCB.EC0.UB0C /* External reference */
                    \_SB.UBTC.MGI5 = \_SB.PC00.LPCB.EC0.UB0D /* External reference */
                    \_SB.UBTC.MGI6 = \_SB.PC00.LPCB.EC0.UB0E /* External reference */
                    \_SB.UBTC.MGI7 = \_SB.PC00.LPCB.EC0.UB0F /* External reference */
                    \_SB.UBTC.MGI8 = \_SB.PC00.LPCB.EC0.UB10 /* External reference */
                    \_SB.UBTC.MGI9 = \_SB.PC00.LPCB.EC0.UB11 /* External reference */
                    \_SB.UBTC.MGIA = \_SB.PC00.LPCB.EC0.UB12 /* External reference */
                    \_SB.UBTC.MGIB = \_SB.PC00.LPCB.EC0.UB13 /* External reference */
                    \_SB.UBTC.MGIC = \_SB.PC00.LPCB.EC0.UB14 /* External reference */
                    \_SB.UBTC.MGID = \_SB.PC00.LPCB.EC0.UB15 /* External reference */
                    \_SB.UBTC.MGIE = \_SB.PC00.LPCB.EC0.UB16 /* External reference */
                    \_SB.UBTC.MGIF = \_SB.PC00.LPCB.EC0.UB17 /* External reference */
                }

                \_SB.PC00.LPCB.EC0.UPTO = One
                While ((\_SB.PC00.LPCB.EC0.UPTO == One))
                {
                    Sleep (One)
                }

                Notify (\_SB.UBTC, 0x80) // Status Change
                Release (UMUT)
                UNL2 [Zero] = "xUETO"
                UNL1 = 0xCFFF
                Debug = "Exit UETO"
            }

            Method (URST, 0, Serialized)
            {
                Debug = "Enter URST"
                Local0 = Zero
                If (\_SB.PC00.LPCB.EC0.ECRG)
                {
                    If (Acquire (\_SB.PC00.LPCB.EC0.ECMX, 0xFFFF))
                    {
                        Return (Zero)
                    }

                    \_SB.PC00.LPCB.EC0.UCMD = 0x07
                    \_SB.PC00.LPCB.EC0.UOTP = One
                    Local1 = 0x23
                    Local2 = \_SB.PC00.LPCB.EC0.UCST /* External reference */
                    While (((ToInteger (Local2) != Zero) && (Local1 > Zero)))
                    {
                        Sleep (0x0A)
                        Local2 = \_SB.PC00.LPCB.EC0.UCST /* External reference */
                        Local1--
                    }

                    Release (\_SB.PC00.LPCB.EC0.ECMX)
                    Debug = "UCST = "
                    Debug = Local2
                    If ((ToInteger (Local2) == Zero))
                    {
                        UNL1 = 0xA030
                        Local0 = One
                    }
                }
                Else
                {
                    UNL2 [Zero] = "URST-Fail ECREG"
                    UNL1 = 0xF013
                    Debug = "URST fail ECREG"
                }

                Debug = "Exit URST"
                Return (Local0)
            }
        }
    }
}

