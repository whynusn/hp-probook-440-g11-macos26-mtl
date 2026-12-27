/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20260408 (64-bit version)
 * Copyright (c) 2000 - 2026 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of /home/wangyu/src/hp-xegfx/reports/SysReport/ACPI/SSDT-20.aml
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x00006805 (26629)
 *     Revision         0x02
 *     Checksum         0x32
 *     OEM ID           "DptfTb"
 *     OEM Table ID     "DptfTabl"
 *     OEM Revision     0x00001000 (4096)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20200717 (538969879)
 */
DefinitionBlock ("", "SSDT", 2, "DptfTb", "DptfTabl", 0x00001000)
{
    External (_SB_.AAC0, FieldUnitObj)
    External (_SB_.ACRT, FieldUnitObj)
    External (_SB_.APSV, FieldUnitObj)
    External (_SB_.CBMI, FieldUnitObj)
    External (_SB_.CFGD, FieldUnitObj)
    External (_SB_.CLVL, FieldUnitObj)
    External (_SB_.CPPC, FieldUnitObj)
    External (_SB_.CTC0, FieldUnitObj)
    External (_SB_.CTC1, FieldUnitObj)
    External (_SB_.CTC2, FieldUnitObj)
    External (_SB_.ED21, MethodObj)    // 1 Arguments
    External (_SB_.IETM.HGDM, IntObj)
    External (_SB_.OSCP, IntObj)
    External (_SB_.PAGD, DeviceObj)
    External (_SB_.PAGD._PUR, PkgObj)
    External (_SB_.PAGD._STA, MethodObj)    // 0 Arguments
    External (_SB_.PC00, DeviceObj)
    External (_SB_.PC00.E980, MethodObj)    // 2 Arguments
    External (_SB_.PC00.E9A3, MethodObj)    // 1 Arguments
    External (_SB_.PC00.E9B2, MethodObj)    // 1 Arguments
    External (_SB_.PC00.FBDX, UnknownObj)
    External (_SB_.PC00.LPCB.EC0_, DeviceObj)
    External (_SB_.PC00.LPCB.EC0_.ACPR, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.AFAN, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.BATP, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.BDC_, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.BDV_, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.CPSN, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.CRZN, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.DGPS, MethodObj)    // 4 Arguments
    External (_SB_.PC00.LPCB.EC0_.DPTP, MethodObj)    // 1 Arguments
    External (_SB_.PC00.LPCB.EC0_.EC12, MethodObj)    // 0 Arguments
    External (_SB_.PC00.LPCB.EC0_.EC13, MethodObj)    // 0 Arguments
    External (_SB_.PC00.LPCB.EC0_.ECMX, MutexObj)
    External (_SB_.PC00.LPCB.EC0_.ECRG, IntObj)
    External (_SB_.PC00.LPCB.EC0_.GBAP, MethodObj)    // 0 Arguments
    External (_SB_.PC00.LPCB.EC0_.IOBP, UnknownObj)
    External (_SB_.PC00.LPCB.EC0_.PHTP, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.PLTP, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.SCPS, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.SEN1.S1CH, UnknownObj)
    External (_SB_.PC00.LPCB.EC0_.SEN1.S1CL, UnknownObj)
    External (_SB_.PC00.LPCB.EC0_.SEN2.S2CH, UnknownObj)
    External (_SB_.PC00.LPCB.EC0_.SEN2.S2CL, UnknownObj)
    External (_SB_.PC00.MC__.MHBR, FieldUnitObj)
    External (_SB_.PC00.SXTP, MethodObj)    // 0 Arguments
    External (_SB_.PC00.TCPU, DeviceObj)
    External (_SB_.PC00.TM08, MethodObj)    // 1 Arguments
    External (_SB_.PC00.TM09, MethodObj)    // 0 Arguments
    External (_SB_.PL10, FieldUnitObj)
    External (_SB_.PL11, FieldUnitObj)
    External (_SB_.PL12, FieldUnitObj)
    External (_SB_.PL20, FieldUnitObj)
    External (_SB_.PL21, FieldUnitObj)
    External (_SB_.PL22, FieldUnitObj)
    External (_SB_.PLW0, FieldUnitObj)
    External (_SB_.PLW1, FieldUnitObj)
    External (_SB_.PLW2, FieldUnitObj)
    External (_SB_.PR00, ProcessorObj)
    External (_SB_.PR00._PSS, MethodObj)    // 0 Arguments
    External (_SB_.PR00._TPC, IntObj)
    External (_SB_.PR00._TSD, MethodObj)    // 0 Arguments
    External (_SB_.PR00._TSS, MethodObj)    // 0 Arguments
    External (_SB_.PR00.LPSS, PkgObj)
    External (_SB_.PR00.TPSS, PkgObj)
    External (_SB_.PR00.TSMC, PkgObj)
    External (_SB_.PR00.TSMF, PkgObj)
    External (_SB_.PR01, ProcessorObj)
    External (_SB_.PR02, ProcessorObj)
    External (_SB_.PR03, ProcessorObj)
    External (_SB_.PR04, ProcessorObj)
    External (_SB_.PR05, ProcessorObj)
    External (_SB_.PR06, ProcessorObj)
    External (_SB_.PR07, ProcessorObj)
    External (_SB_.PR08, ProcessorObj)
    External (_SB_.PR09, ProcessorObj)
    External (_SB_.PR10, ProcessorObj)
    External (_SB_.PR11, ProcessorObj)
    External (_SB_.PR12, ProcessorObj)
    External (_SB_.PR13, ProcessorObj)
    External (_SB_.PR14, ProcessorObj)
    External (_SB_.PR15, ProcessorObj)
    External (_SB_.PR16, ProcessorObj)
    External (_SB_.PR17, ProcessorObj)
    External (_SB_.PR18, ProcessorObj)
    External (_SB_.PR19, ProcessorObj)
    External (_SB_.PR20, ProcessorObj)
    External (_SB_.PR21, ProcessorObj)
    External (_SB_.PR22, ProcessorObj)
    External (_SB_.PR23, ProcessorObj)
    External (_SB_.SLPB, DeviceObj)
    External (_SB_.TAR0, FieldUnitObj)
    External (_SB_.TAR1, FieldUnitObj)
    External (_SB_.TAR2, FieldUnitObj)
    External (_SB_.WMIV.GVWE, MethodObj)    // 2 Arguments
    External (_TZ_.CPUZ, ThermalZoneObj)
    External (_TZ_.EXTZ._TMP, MethodObj)    // 0 Arguments
    External (_TZ_.GFXZ._TMP, MethodObj)    // 0 Arguments
    External (_TZ_.LOCZ._TMP, MethodObj)    // 0 Arguments
    External (_TZ_.SK1Z._TMP, MethodObj)    // 0 Arguments
    External (_TZ_.TZ00, ThermalZoneObj)
    External (ACTT, IntObj)
    External (APLD, UnknownObj)
    External (APLH, UnknownObj)
    External (APLL, UnknownObj)
    External (ATPC, IntObj)
    External (BATR, IntObj)
    External (CHGE, IntObj)
    External (CRTT, IntObj)
    External (DBRQ, UnknownObj)
    External (DCFE, IntObj)
    External (DPOS, UnknownObj)
    External (DPTF, IntObj)
    External (DV10, IntObj)
    External (DV11, IntObj)
    External (DV12, IntObj)
    External (DV13, IntObj)
    External (DV14, IntObj)
    External (DV15, IntObj)
    External (DV16, IntObj)
    External (DV17, IntObj)
    External (DV18, IntObj)
    External (DV19, IntObj)
    External (DV1A, IntObj)
    External (DV1B, IntObj)
    External (DV1C, IntObj)
    External (DV1D, IntObj)
    External (DV1E, IntObj)
    External (DV1F, IntObj)
    External (E540, UnknownObj)
    External (E743, UnknownObj)
    External (E748, UnknownObj)
    External (E7E6, FieldUnitObj)
    External (E7EC, UnknownObj)
    External (EB08, UnknownObj)
    External (EB51, UnknownObj)
    External (EB77, UnknownObj)
    External (EB7B, UnknownObj)
    External (EB7F, UnknownObj)
    External (EB83, UnknownObj)
    External (EB87, UnknownObj)
    External (EB89, UnknownObj)
    External (EB8B, UnknownObj)
    External (EB8D, UnknownObj)
    External (EB8F, UnknownObj)
    External (EB91, UnknownObj)
    External (EB93, UnknownObj)
    External (EB95, UnknownObj)
    External (EB97, UnknownObj)
    External (EB99, UnknownObj)
    External (EB9B, UnknownObj)
    External (EB9D, UnknownObj)
    External (EB9F, UnknownObj)
    External (EBA3, UnknownObj)
    External (EBA7, UnknownObj)
    External (EBAB, UnknownObj)
    External (EBAF, UnknownObj)
    External (EBB3, UnknownObj)
    External (EBB7, UnknownObj)
    External (EBBB, UnknownObj)
    External (EBBF, UnknownObj)
    External (EBC3, UnknownObj)
    External (EBC7, UnknownObj)
    External (EBC9, UnknownObj)
    External (EBCB, UnknownObj)
    External (EBCF, UnknownObj)
    External (EBD3, UnknownObj)
    External (EBD4, UnknownObj)
    External (EBD5, UnknownObj)
    External (EBD6, UnknownObj)
    External (EBD7, UnknownObj)
    External (EBD8, UnknownObj)
    External (EBD9, UnknownObj)
    External (EC8F, UnknownObj)
    External (EC90, UnknownObj)
    External (EDA4, UnknownObj)
    External (FND1, IntObj)
    External (FND2, IntObj)
    External (FND3, IntObj)
    External (HIDW, MethodObj)    // 4 Arguments
    External (HIWC, MethodObj)    // 1 Arguments
    External (HPMF, UnknownObj)
    External (IN34, IntObj)
    External (NPLD, UnknownObj)
    External (NPLH, UnknownObj)
    External (NPLL, UnknownObj)
    External (ODV0, IntObj)
    External (ODV1, IntObj)
    External (ODV2, IntObj)
    External (ODV3, IntObj)
    External (ODV4, IntObj)
    External (ODV5, IntObj)
    External (ODV6, IntObj)
    External (ODV7, IntObj)
    External (ODV8, IntObj)
    External (ODV9, IntObj)
    External (ODVA, IntObj)
    External (ODVB, IntObj)
    External (ODVC, IntObj)
    External (ODVD, IntObj)
    External (ODVE, IntObj)
    External (ODVF, IntObj)
    External (PCHE, FieldUnitObj)
    External (PF00, IntObj)
    External (PNHM, IntObj)
    External (PPPR, IntObj)
    External (PPSZ, IntObj)
    External (PSVT, IntObj)
    External (PTPC, IntObj)
    External (PWRE, IntObj)
    External (PWRS, IntObj)
    External (S1AT, IntObj)
    External (S1CT, IntObj)
    External (S1DE, IntObj)
    External (S1HT, IntObj)
    External (S1P2, IntObj)
    External (S1PT, IntObj)
    External (S1S3, IntObj)
    External (S2DE, IntObj)
    External (S3DE, IntObj)
    External (S4DE, IntObj)
    External (S5DE, IntObj)
    External (S6DE, IntObj)
    External (S6P2, IntObj)
    External (S6PE, IntObj)
    External (S6PT, IntObj)
    External (SADE, IntObj)
    External (SSP1, IntObj)
    External (SSP2, IntObj)
    External (SSP3, IntObj)
    External (SSP4, IntObj)
    External (SSP5, IntObj)
    External (TCNT, IntObj)
    External (TSOD, IntObj)

    Scope (\_SB)
    {
        Device (IETM)
        {
            Method (GHID, 1, Serialized)
            {
                If ((Arg0 == "IETM"))
                {
                    Return ("INTC1042")
                }

                If ((Arg0 == "SEN1"))
                {
                    Return ("INTC1062")
                }

                If ((Arg0 == "SEN2"))
                {
                    Return ("INTC1062")
                }

                If ((Arg0 == "SEN3"))
                {
                    Return ("INTC1062")
                }

                If ((Arg0 == "SEN4"))
                {
                    Return ("INTC1062")
                }

                If ((Arg0 == "SEN5"))
                {
                    Return ("INTC1062")
                }

                If ((Arg0 == "SEN6"))
                {
                    Return ("INTC1062")
                }

                If ((Arg0 == "TPCH"))
                {
                    Return ("INTC1064")
                }

                If ((Arg0 == "TFN1"))
                {
                    Return ("INTC1063")
                }

                If ((Arg0 == "TFN2"))
                {
                    Return ("INTC1063")
                }

                If ((Arg0 == "TFN3"))
                {
                    Return ("INTC1063")
                }

                If ((Arg0 == "TPWR"))
                {
                    Return ("INTC1065")
                }

                If ((Arg0 == "DPLY"))
                {
                    Return (0x0634D425)
                }

                If ((Arg0 == "1"))
                {
                    Return ("INTC1066")
                }

                If ((Arg0 == "CHRG"))
                {
                    Return ("INTC1062")
                }

                Return ("XXXX9999")
            }

            Name (_UID, "IETM")  // _UID: Unique ID
            Method (_HID, 0, NotSerialized)  // _HID: Hardware ID
            {
                Return (\_SB.IETM.GHID (_UID))
            }

            Name (DOSS, Zero)
            Name (DFFG, Zero)
            Method (_DSM, 4, Serialized)  // _DSM: Device-Specific Method
            {
                If (CondRefOf (HIWC))
                {
                    If (HIWC (Arg0))
                    {
                        If (CondRefOf (HIDW))
                        {
                            Return (HIDW (Arg0, Arg1, Arg2, Arg3))
                        }
                    }
                }

                Return (Buffer (One)
                {
                     0x00                                             // .
                })
            }

            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If (((\DPTF == One) && (\IN34 == One)))
                {
                    Return (0x0F)
                }
                Else
                {
                    Return (Zero)
                }
            }

            Name (PTRP, Zero)
            Name (PSEM, Zero)
            Name (ATRP, Zero)
            Name (ASEM, Zero)
            Name (YTRP, Zero)
            Name (YSEM, Zero)
            Method (_OSC, 4, Serialized)  // _OSC: Operating System Capabilities
            {
                If (CondRefOf (\_SB.PC00.TM09))
                {
                    \_SB.PC00.TM09 ()
                }

                CreateDWordField (Arg3, Zero, STS1)
                CreateDWordField (Arg3, 0x04, CAP1)
                If ((Arg1 != One))
                {
                    STS1 &= 0xFFFFFF00
                    STS1 |= 0x0A
                    Return (Arg3)
                }

                If ((Arg2 != 0x02))
                {
                    STS1 &= 0xFFFFFF00
                    STS1 |= 0x02
                    Return (Arg3)
                }

                If (CondRefOf (\_SB.APSV))
                {
                    If ((PSEM == Zero))
                    {
                        PSEM = One
                        PTRP = \_SB.APSV /* External reference */
                    }
                }

                If (CondRefOf (\_SB.AAC0))
                {
                    If ((ASEM == Zero))
                    {
                        ASEM = One
                        ATRP = \_SB.AAC0 /* External reference */
                    }
                }

                If (CondRefOf (\_SB.ACRT))
                {
                    If ((YSEM == Zero))
                    {
                        YSEM = One
                        YTRP = \_SB.ACRT /* External reference */
                    }
                }

                If ((Arg0 == ToUUID ("b23ba85d-c8b7-3542-88de-8de2ffcfd698") /* Unknown UUID */))
                {
                    DOSS = One
                    If (CondRefOf (\_SB.PC00.SXTP))
                    {
                        \_SB.PC00.SXTP ()
                    }

                    If (~(STS1 & One))
                    {
                        If ((CAP1 & One))
                        {
                            If ((CAP1 & 0x02))
                            {
                                \_SB.AAC0 = 0x6E
                            }
                            Else
                            {
                                \_SB.AAC0 = ATRP /* \_SB_.IETM.ATRP */
                            }

                            If ((CAP1 & 0x04))
                            {
                                \_SB.APSV = 0x6E
                            }
                            Else
                            {
                                \_SB.APSV = PTRP /* \_SB_.IETM.PTRP */
                            }

                            If ((CAP1 & 0x08))
                            {
                                \_SB.ACRT = 0xD2
                            }
                            Else
                            {
                                \_SB.ACRT = YTRP /* \_SB_.IETM.YTRP */
                            }

                            If (CondRefOf (\_TZ.TZ00))
                            {
                                Notify (\_TZ.TZ00, 0x81) // Information Change
                            }
                        }
                        Else
                        {
                            \_SB.ACRT = YTRP /* \_SB_.IETM.YTRP */
                            \_SB.APSV = PTRP /* \_SB_.IETM.PTRP */
                            \_SB.AAC0 = ATRP /* \_SB_.IETM.ATRP */
                        }

                        If (CondRefOf (\_TZ.TZ00))
                        {
                            Notify (\_TZ.TZ00, 0x81) // Information Change
                        }
                    }

                    Return (Arg3)
                }

                Return (Arg3)
            }

            Method (DCFG, 0, NotSerialized)
            {
                Return (\DCFE) /* External reference */
            }

            Name (ODVX, Package (0x10)
            {
                Zero, 
                Zero, 
                Zero, 
                Zero, 
                Zero, 
                Zero, 
                Zero, 
                Zero, 
                Zero, 
                Zero, 
                Zero, 
                Zero, 
                Zero, 
                Zero, 
                Zero, 
                Zero
            })
            Method (ODVP, 0, Serialized)
            {
                ODVX [Zero] = \ODV0 /* External reference */
                ODVX [One] = \ODV1 /* External reference */
                ODVX [0x02] = E743 /* External reference */
                ODVX [0x03] = \ODV3 /* External reference */
                ODVX [0x04] = (E540 & 0xFF)
                ODVX [0x05] = \ODV5 /* External reference */
                ODVX [0x06] = \ODV6 /* External reference */
                ODVX [0x07] = \ODV7 /* External reference */
                If (CondRefOf (\_SB.PC00.LPCB.EC0.EC12))
                {
                    ODVX [0x08] = \_SB.PC00.LPCB.EC0.EC12 ()
                }

                ODVX [0x09] = \ODV9 /* External reference */
                Local0 = \_SB.PC00.LPCB.EC0.GBAP ()
                If ((Local0 == One))
                {
                    If (CondRefOf (\_SB.PC00.LPCB.EC0.EC13))
                    {
                        ODVX [0x0A] = \_SB.PC00.LPCB.EC0.EC13 ()
                    }
                }
                Else
                {
                    ODVX [0x0A] = Zero
                }

                ODVX [0x0B] = \ODVB /* External reference */
                ODVX [0x0C] = \ODVC /* External reference */
                ODVX [0x0D] = \ODVD /* External reference */
                ODVX [0x0E] = \ODVE /* External reference */
                ODVX [0x0F] = \ODVF /* External reference */
                Return (ODVX) /* \_SB_.IETM.ODVX */
            }
        }
    }

    Scope (\_SB.PC00.LPCB.EC0)
    {
        Device (SEN1)
        {
            Name (_UID, "SEN1")  // _UID: Unique ID
            Method (_HID, 0, NotSerialized)  // _HID: Hardware ID
            {
                Return (\_SB.IETM.GHID (_UID))
            }

            Name (_STR, Unicode ("EXTZ-External/Remote 1 Sensor"))  // _STR: Description String
            Name (PTYP, 0x03)
            Name (CTYP, Zero)
            Name (PFLG, Zero)
            Name (S1TH, Zero)
            Name (S1TL, Zero)
            Name (S1HO, 0x7D)
            Name (S1LO, 0x05)
            Name (S1CH, Zero)
            Name (S1CL, Zero)
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If ((\S1DE == One))
                {
                    Return (0x0F)
                }
                Else
                {
                    Return (Zero)
                }
            }

            Method (_TMP, 0, Serialized)  // _TMP: Temperature
            {
                If (\_SB.PC00.LPCB.EC0.ECRG)
                {
                    Return (\_TZ.EXTZ._TMP ())
                }
                Else
                {
                    Return (0x0BB8)
                }
            }

            Name (PATC, 0x02)
            Method (PAT0, 1, Serialized)
            {
                If (\_SB.PC00.LPCB.EC0.ECRG)
                {
                    Acquire (\_SB.PC00.LPCB.EC0.ECMX, 0xFFFF)
                    \_SB.PC00.LPCB.EC0.CRZN = 0x03
                    Local0 = \_SB.IETM.KTOC (Arg0)
                    If ((Local0 < 0x05))
                    {
                        Local0 = 0x05
                    }

                    \_SB.PC00.LPCB.EC0.PLTP = Local0
                    S1TL = Local0
                    Release (\_SB.PC00.LPCB.EC0.ECMX)
                    If (((S1TL <= 0x55) && (S1TL >= 0x19)))
                    {
                        S1CL = One
                    }
                    Else
                    {
                        S1CL = Zero
                    }

                    If (CondRefOf (\_SB.IETM.DXGP))
                    {
                        \_SB.IETM.DXGP (One, S1CH, S1CL)
                    }

                    S1LO = S1TL /* \_SB_.PC00.LPCB.EC0_.SEN1.S1TL */
                }
            }

            Method (PAT1, 1, Serialized)
            {
                If (\_SB.PC00.LPCB.EC0.ECRG)
                {
                    Acquire (\_SB.PC00.LPCB.EC0.ECMX, 0xFFFF)
                    \_SB.PC00.LPCB.EC0.CRZN = 0x03
                    Local0 = \_SB.IETM.KTOC (Arg0)
                    If ((Local0 > 0x7D))
                    {
                        Local0 = 0x7D
                    }

                    \_SB.PC00.LPCB.EC0.PHTP = Local0
                    Release (\_SB.PC00.LPCB.EC0.ECMX)
                    S1TH = Local0
                    If (((S1TH <= 0x55) && (S1TH >= 0x19)))
                    {
                        S1CH = One
                    }
                    Else
                    {
                        S1CH = Zero
                    }

                    If (CondRefOf (\_SB.IETM.DXGP))
                    {
                        \_SB.IETM.DXGP (One, S1CH, S1CL)
                    }

                    S1HO = S1TH /* \_SB_.PC00.LPCB.EC0_.SEN1.S1TH */
                }
            }

            Name (GTSH, 0x14)
            Name (S1AC, 0x3C)
            Name (S1A1, 0x32)
            Name (S1A2, 0x28)
            Name (S1PV, 0x41)
            Name (S1CC, 0x50)
            Name (S1C3, 0x46)
            Name (S1HP, 0x4B)
            Name (SSP1, Zero)
            Method (_PSV, 0, Serialized)  // _PSV: Passive Temperature
            {
                Return (\_SB.IETM.CTOK (S1PV))
            }

            Method (_CRT, 0, Serialized)  // _CRT: Critical Temperature
            {
                Return (\_SB.IETM.CTOK (S1CC))
            }

            Method (_CR3, 0, Serialized)  // _CR3: Warm/Standby Temperature
            {
                Return (\_SB.IETM.CTOK (S1C3))
            }

            Method (_HOT, 0, Serialized)  // _HOT: Hot Temperature
            {
                Return (\_SB.IETM.CTOK (S1HP))
            }
        }
    }

    Scope (\_SB.PC00.LPCB.EC0)
    {
        Device (SEN2)
        {
            Name (_UID, "SEN2")  // _UID: Unique ID
            Method (_HID, 0, NotSerialized)  // _HID: Hardware ID
            {
                Return (\_SB.IETM.GHID (_UID))
            }

            Name (_STR, Unicode ("LOCZ-Local/Internal Sensor"))  // _STR: Description String
            Name (PTYP, 0x03)
            Name (CTYP, Zero)
            Name (PFLG, Zero)
            Name (S2TH, Zero)
            Name (S2TL, Zero)
            Name (S2HO, 0x7D)
            Name (S2LO, 0x05)
            Name (S2CH, Zero)
            Name (S2CL, Zero)
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If ((\S2DE == One))
                {
                    Return (0x0F)
                }
                Else
                {
                    Return (Zero)
                }
            }

            Method (_TMP, 0, Serialized)  // _TMP: Temperature
            {
                If (\_SB.PC00.LPCB.EC0.ECRG)
                {
                    Return (\_TZ.LOCZ._TMP ())
                }
                Else
                {
                    Return (0x0BB8)
                }
            }

            Name (PATC, 0x02)
            Method (PAT0, 1, Serialized)
            {
                If (\_SB.PC00.LPCB.EC0.ECRG)
                {
                    Acquire (\_SB.PC00.LPCB.EC0.ECMX, 0xFFFF)
                    \_SB.PC00.LPCB.EC0.CRZN = 0x04
                    Local0 = \_SB.IETM.KTOC (Arg0)
                    If ((Local0 < 0x05))
                    {
                        Local0 = 0x05
                    }

                    \_SB.PC00.LPCB.EC0.PLTP = Local0
                    S2TL = Local0
                    Release (\_SB.PC00.LPCB.EC0.ECMX)
                    If (((S2TL <= 0x55) && (S2TL >= 0x19)))
                    {
                        S2CL = One
                    }
                    Else
                    {
                        S2CL = Zero
                    }

                    If (CondRefOf (\_SB.IETM.DXGP))
                    {
                        \_SB.IETM.DXGP (0x02, S2CH, S2CL)
                    }

                    S2LO = S2TL /* \_SB_.PC00.LPCB.EC0_.SEN2.S2TL */
                }
            }

            Method (PAT1, 1, Serialized)
            {
                If (\_SB.PC00.LPCB.EC0.ECRG)
                {
                    Acquire (\_SB.PC00.LPCB.EC0.ECMX, 0xFFFF)
                    \_SB.PC00.LPCB.EC0.CRZN = 0x04
                    Local0 = \_SB.IETM.KTOC (Arg0)
                    If ((Local0 > 0x7D))
                    {
                        Local0 = 0x7D
                    }

                    \_SB.PC00.LPCB.EC0.PHTP = Local0
                    Release (\_SB.PC00.LPCB.EC0.ECMX)
                    S2TH = Local0
                    If (((S2TH <= 0x55) && (S2TH >= 0x19)))
                    {
                        S2CH = One
                    }
                    Else
                    {
                        S2CH = Zero
                    }

                    If (CondRefOf (\_SB.IETM.DXGP))
                    {
                        \_SB.IETM.DXGP (0x02, S2CH, S2CL)
                    }

                    S2HO = S2TH /* \_SB_.PC00.LPCB.EC0_.SEN2.S2TH */
                }
            }

            Name (GTSH, 0x14)
            Name (S2AC, 0x3C)
            Name (S2A1, 0x32)
            Name (S2A2, 0x28)
            Name (S2PV, 0x41)
            Name (S2CC, 0x50)
            Name (S2C3, 0x46)
            Name (S2HP, 0x4B)
            Name (SSP2, Zero)
            Method (_PSV, 0, Serialized)  // _PSV: Passive Temperature
            {
                Return (\_SB.IETM.CTOK (S2PV))
            }

            Method (_CRT, 0, Serialized)  // _CRT: Critical Temperature
            {
                Return (\_SB.IETM.CTOK (S2CC))
            }

            Method (_CR3, 0, Serialized)  // _CR3: Warm/Standby Temperature
            {
                Return (\_SB.IETM.CTOK (S2C3))
            }

            Method (_HOT, 0, Serialized)  // _HOT: Hot Temperature
            {
                Return (\_SB.IETM.CTOK (S2HP))
            }
        }
    }

    Scope (\_SB.PC00.LPCB.EC0)
    {
        Device (SEN4)
        {
            Name (_UID, "SEN4")  // _UID: Unique ID
            Method (_HID, 0, NotSerialized)  // _HID: Hardware ID
            {
                Return (\_SB.IETM.GHID (_UID))
            }

            Name (_STR, Unicode ("Gfx temperature"))  // _STR: Description String
            Name (PTYP, 0x03)
            Name (CTYP, Zero)
            Name (PFLG, Zero)
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If ((\S4DE == One))
                {
                    Return (0x0F)
                }
                Else
                {
                    Return (Zero)
                }
            }

            Method (_TMP, 0, Serialized)  // _TMP: Temperature
            {
                If (\_SB.PC00.LPCB.EC0.ECRG)
                {
                    If (CondRefOf (\_SB.ED21))
                    {
                        If (\_SB.ED21 (One))
                        {
                            Return (\_SB.IETM.CTOK (EDA4))
                        }
                    }

                    Return (\_TZ.GFXZ._TMP ())
                }
                Else
                {
                    Return (0x0BB8)
                }
            }

            Name (PATC, 0x02)
            Method (PAT0, 1, Serialized)
            {
                If (\_SB.PC00.LPCB.EC0.ECRG)
                {
                    Acquire (\_SB.PC00.LPCB.EC0.ECMX, 0xFFFF)
                    \_SB.PC00.LPCB.EC0.CRZN = 0x02
                    Local0 = \_SB.IETM.KTOC (Arg0)
                    If ((Local0 < 0x05))
                    {
                        Local0 = 0x05
                    }

                    \_SB.PC00.LPCB.EC0.PLTP = Local0
                    Release (\_SB.PC00.LPCB.EC0.ECMX)
                }
            }

            Method (PAT1, 1, Serialized)
            {
                If (\_SB.PC00.LPCB.EC0.ECRG)
                {
                    Acquire (\_SB.PC00.LPCB.EC0.ECMX, 0xFFFF)
                    \_SB.PC00.LPCB.EC0.CRZN = 0x02
                    Local0 = \_SB.IETM.KTOC (Arg0)
                    If ((Local0 > 0x7D))
                    {
                        Local0 = 0x7D
                    }

                    \_SB.PC00.LPCB.EC0.PHTP = Local0
                    Release (\_SB.PC00.LPCB.EC0.ECMX)
                }
            }

            Name (GTSH, 0x14)
            Name (S4PV, 0x41)
            Method (_PSV, 0, Serialized)  // _PSV: Passive Temperature
            {
                Return (\_SB.IETM.CTOK (S4PV))
            }
        }
    }

    Scope (\_SB.PC00.LPCB.EC0)
    {
        Device (SEN6)
        {
            Name (_UID, "SEN6")  // _UID: Unique ID
            Method (_HID, 0, NotSerialized)  // _HID: Hardware ID
            {
                Return (\_SB.IETM.GHID (_UID))
            }

            Name (_STR, Unicode ("Extra Skin Sensor 2"))  // _STR: Description String
            Name (PTYP, 0x03)
            Name (CTYP, Zero)
            Name (PFLG, Zero)
            Name (S6TH, Zero)
            Name (S6TL, Zero)
            Name (S6HO, 0x7D)
            Name (S6LO, 0x05)
            Name (S6CH, Zero)
            Name (S6CL, Zero)
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If ((\S6PE == One))
                {
                    Return (0x0F)
                }
                Else
                {
                    Return (Zero)
                }
            }

            Method (_TMP, 0, Serialized)  // _TMP: Temperature
            {
                If (\_SB.PC00.LPCB.EC0.ECRG)
                {
                    Return (\_TZ.SK1Z._TMP ())
                }
                Else
                {
                    Return (0x0BB8)
                }
            }

            Name (PATC, 0x02)
            Method (PAT0, 1, Serialized)
            {
                If (\_SB.PC00.LPCB.EC0.ECRG)
                {
                    Acquire (\_SB.PC00.LPCB.EC0.ECMX, 0xFFFF)
                    \_SB.PC00.LPCB.EC0.CRZN = 0x07
                    Local0 = \_SB.IETM.KTOC (Arg0)
                    If ((Local0 < 0x05))
                    {
                        Local0 = 0x05
                    }

                    \_SB.PC00.LPCB.EC0.PLTP = Local0
                    S6TL = Local0
                    Release (\_SB.PC00.LPCB.EC0.ECMX)
                    If ((S6TL < S6LO))
                    {
                        S6CL = 0x02
                    }
                    ElseIf ((S6TL > S6LO))
                    {
                        S6CL = One
                    }
                    Else
                    {
                        S6CL = Zero
                    }

                    If (CondRefOf (\_SB.IETM.DXGP)){}
                    S6LO = S6TL /* \_SB_.PC00.LPCB.EC0_.SEN6.S6TL */
                }
            }

            Method (PAT1, 1, Serialized)
            {
                If (\_SB.PC00.LPCB.EC0.ECRG)
                {
                    Acquire (\_SB.PC00.LPCB.EC0.ECMX, 0xFFFF)
                    \_SB.PC00.LPCB.EC0.CRZN = 0x07
                    Local0 = \_SB.IETM.KTOC (Arg0)
                    If ((Local0 > 0x7D))
                    {
                        Local0 = 0x7D
                    }

                    \_SB.PC00.LPCB.EC0.PHTP = Local0
                    Release (\_SB.PC00.LPCB.EC0.ECMX)
                    S6TH = Local0
                    If ((S6TH < S6HO))
                    {
                        S6CH = 0x02
                    }
                    ElseIf ((S6TH > S6HO))
                    {
                        S6CH = One
                    }
                    Else
                    {
                        S6CH = Zero
                    }

                    If (CondRefOf (\_SB.IETM.DXGP)){}
                    S6HO = S6TH /* \_SB_.PC00.LPCB.EC0_.SEN6.S6TH */
                }
            }

            Name (GTSH, 0x14)
            Method (_PSV, 0, Serialized)  // _PSV: Passive Temperature
            {
                Return (\_SB.IETM.CTOK (\S6PT))
            }
        }
    }

    Scope (\_SB.IETM)
    {
        Name (TRT0, Package (0x03)
        {
            Package (0x08)
            {
                \_SB.PC00.TCPU, , 
                \_SB.PC00.TCPU, , 
                0x24, 
                0x32, 
                Zero, 
                Zero, 
                Zero, 
                Zero
            }, 

            Package (0x08)
            {
                \_SB.PC00.TCPU, , 
                \_SB.PC00.LPCB.EC0.SEN1, , 
                0x14, 
                0x0258, 
                Zero, 
                Zero, 
                Zero, 
                Zero
            }, 

            Package (0x08)
            {
                \_SB.PC00.TCPU, , 
                \_SB.PC00.LPCB.EC0.SEN2, , 
                0x64, 
                0x3C, 
                Zero, 
                Zero, 
                Zero, 
                Zero
            }
        })
        Method (_TRT, 0, NotSerialized)  // _TRT: Thermal Relationship Table
        {
            Return (TRT0) /* \_SB_.IETM.TRT0 */
        }
    }

    Scope (\_SB.IETM)
    {
        Name (PTTL, 0x14)
        Name (PSVT, Package (0x03)
        {
            0x02, 
            Package (0x0C)
            {
                \_SB.PC00.TCPU, , 
                \_SB.PC00.LPCB.EC0.SEN1, , 
                EBD3, , 
                EB89, , 
                EB77, , 
                0x09, 
                0x00010000, 
                "MAX", 
                EBA7, , 
                EB8F, , 
                EB97, , 
                Zero
            }, 

            Package (0x0C)
            {
                \_SB.PC00.TCPU, , 
                \_SB.PC00.LPCB.EC0.SEN2, , 
                EBD4, , 
                EB8B, , 
                EB7B, , 
                0x09, 
                0x00010000, 
                "MAX", 
                EBAB, , 
                EB91, , 
                EB99, , 
                Zero
            }
        })
    }

    Scope (\_SB.IETM)
    {
        Method (KTOC, 1, Serialized)
        {
            If ((Arg0 > 0x0AAC))
            {
                Return (((Arg0 - 0x0AAC) / 0x0A))
            }
            Else
            {
                Return (Zero)
            }
        }

        Method (CTOK, 1, Serialized)
        {
            Return (((Arg0 * 0x0A) + 0x0AAC))
        }

        Method (C10K, 1, Serialized)
        {
            Name (TMP1, Buffer (0x10)
            {
                 0x00                                             // .
            })
            CreateByteField (TMP1, Zero, TMPL)
            CreateByteField (TMP1, One, TMPH)
            Local0 = (Arg0 + 0x0AAC)
            TMPL = (Local0 & 0xFF)
            TMPH = ((Local0 & 0xFF00) >> 0x08)
            ToInteger (TMP1, Local1)
            Return (Local1)
        }

        Method (K10C, 1, Serialized)
        {
            If ((Arg0 > 0x0AAC))
            {
                Return ((Arg0 - 0x0AAC))
            }
            Else
            {
                Return (Zero)
            }
        }
    }

    Scope (\_SB.PC00.TCPU)
    {
        Name (PFLG, Zero)
        Method (_STA, 0, NotSerialized)  // _STA: Status
        {
            If ((\SADE == One))
            {
                Return (0x0F)
            }
            Else
            {
                Return (Zero)
            }
        }

        OperationRegion (CPWR, SystemMemory, ((\_SB.PC00.MC.MHBR << 0x0F) + 0x5000), 0x1000)
        Field (CPWR, ByteAcc, NoLock, Preserve)
        {
            Offset (0x930), 
            PTDP,   15, 
            Offset (0x932), 
            PMIN,   15, 
            Offset (0x934), 
            PMAX,   15, 
            Offset (0x936), 
            TMAX,   7, 
            Offset (0x938), 
            PWRU,   4, 
            Offset (0x939), 
            EGYU,   5, 
            Offset (0x93A), 
            TIMU,   4, 
            Offset (0x958), 
            Offset (0x95C), 
            LPMS,   1, 
            CTNL,   2, 
            Offset (0x978), 
            PCTP,   8, 
            Offset (0x998), 
            RP0C,   8, 
            RP1C,   8, 
            RPNC,   8, 
            Offset (0xF3C), 
            TRAT,   8, 
            Offset (0xF40), 
            PTD1,   15, 
            Offset (0xF42), 
            TRA1,   8, 
            Offset (0xF44), 
            PMX1,   15, 
            Offset (0xF46), 
            PMN1,   15, 
            Offset (0xF48), 
            PTD2,   15, 
            Offset (0xF4A), 
            TRA2,   8, 
            Offset (0xF4C), 
            PMX2,   15, 
            Offset (0xF4E), 
            PMN2,   15, 
            Offset (0xF50), 
            CTCL,   2, 
                ,   29, 
            CLCK,   1, 
            MNTR,   8
        }

        Name (XPCC, Zero)
        Method (PPCC, 0, Serialized)
        {
            CPL0 ()
            Return (NPCC) /* \_SB_.PC00.TCPU.NPCC */
        }

        Name (NPCC, Package (0x03)
        {
            0x02, 
            Package (0x06)
            {
                Zero, 
                0x88B8, 
                0xAFC8, 
                0x6D60, 
                0x7D00, 
                0x03E8
            }, 

            Package (0x06)
            {
                One, 
                0xDBBA, 
                0xDBBA, 
                Zero, 
                Zero, 
                0x03E8
            }
        })
        Method (CPNU, 2, Serialized)
        {
            Name (CNVT, Zero)
            Name (PPUU, Zero)
            Name (RMDR, Zero)
            If ((PWRU == Zero))
            {
                PPUU = One
            }
            Else
            {
                PPUU = (PWRU-- << 0x02)
            }

            Divide (Arg0, PPUU, RMDR, CNVT) /* \_SB_.PC00.TCPU.CPNU.CNVT */
            If ((Arg1 == Zero))
            {
                Return (CNVT) /* \_SB_.PC00.TCPU.CPNU.CNVT */
            }
            Else
            {
                CNVT *= 0x03E8
                RMDR *= 0x03E8
                RMDR /= PPUU
                CNVT += RMDR /* \_SB_.PC00.TCPU.CPNU.RMDR */
                Return (CNVT) /* \_SB_.PC00.TCPU.CPNU.CNVT */
            }
        }

        Method (CPL0, 0, NotSerialized)
        {
            \_SB.PC00.TCPU.NPCC [Zero] = 0x02
            DerefOf (\_SB.PC00.TCPU.NPCC [One]) [Zero] = Zero
            DerefOf (\_SB.PC00.TCPU.NPCC [One]) [0x02] = EBCF /* External reference */
            DerefOf (\_SB.PC00.TCPU.NPCC [One]) [0x02] = EBCB /* External reference */
            DerefOf (\_SB.PC00.TCPU.NPCC [One]) [0x03] = (\_SB.PLW0 * 0x03E8)
            DerefOf (\_SB.PC00.TCPU.NPCC [One]) [0x04] = ((\_SB.PLW0 * 0x03E8
                ) + 0x0FA0)
            DerefOf (\_SB.PC00.TCPU.NPCC [One]) [0x05] = PPSZ /* External reference */
            DerefOf (\_SB.PC00.TCPU.NPCC [0x02]) [Zero] = One
            DerefOf (\_SB.PC00.TCPU.NPCC [0x02]) [One] = EB9F /* External reference */
            DerefOf (\_SB.PC00.TCPU.NPCC [0x02]) [0x02] = EBA3 /* External reference */
            DerefOf (\_SB.PC00.TCPU.NPCC [0x02]) [0x03] = Zero
            DerefOf (\_SB.PC00.TCPU.NPCC [0x02]) [0x04] = Zero
            DerefOf (\_SB.PC00.TCPU.NPCC [0x02]) [0x05] = PPSZ /* External reference */
        }

        Method (CPL1, 0, NotSerialized)
        {
            \_SB.PC00.TCPU.NPCC [Zero] = 0x02
            DerefOf (\_SB.PC00.TCPU.NPCC [One]) [Zero] = Zero
            DerefOf (\_SB.PC00.TCPU.NPCC [One]) [One] = 0x7D
            DerefOf (\_SB.PC00.TCPU.NPCC [One]) [0x02] = CPNU (\_SB.PL11, One)
            DerefOf (\_SB.PC00.TCPU.NPCC [One]) [0x03] = (\_SB.PLW1 * 0x03E8)
            DerefOf (\_SB.PC00.TCPU.NPCC [One]) [0x04] = ((\_SB.PLW1 * 0x03E8
                ) + 0x0FA0)
            DerefOf (\_SB.PC00.TCPU.NPCC [One]) [0x05] = PPSZ /* External reference */
            DerefOf (\_SB.PC00.TCPU.NPCC [0x02]) [Zero] = One
            DerefOf (\_SB.PC00.TCPU.NPCC [0x02]) [One] = CPNU (\_SB.PL21, One)
            DerefOf (\_SB.PC00.TCPU.NPCC [0x02]) [0x02] = CPNU (\_SB.PL21, One)
            DerefOf (\_SB.PC00.TCPU.NPCC [0x02]) [0x03] = Zero
            DerefOf (\_SB.PC00.TCPU.NPCC [0x02]) [0x04] = Zero
            DerefOf (\_SB.PC00.TCPU.NPCC [0x02]) [0x05] = PPSZ /* External reference */
        }

        Method (CPL2, 0, NotSerialized)
        {
            \_SB.PC00.TCPU.NPCC [Zero] = 0x02
            DerefOf (\_SB.PC00.TCPU.NPCC [One]) [Zero] = Zero
            DerefOf (\_SB.PC00.TCPU.NPCC [One]) [One] = 0x7D
            DerefOf (\_SB.PC00.TCPU.NPCC [One]) [0x02] = CPNU (\_SB.PL12, One)
            DerefOf (\_SB.PC00.TCPU.NPCC [One]) [0x03] = (\_SB.PLW2 * 0x03E8)
            DerefOf (\_SB.PC00.TCPU.NPCC [One]) [0x04] = ((\_SB.PLW2 * 0x03E8
                ) + 0x0FA0)
            DerefOf (\_SB.PC00.TCPU.NPCC [One]) [0x05] = PPSZ /* External reference */
            DerefOf (\_SB.PC00.TCPU.NPCC [0x02]) [Zero] = One
            DerefOf (\_SB.PC00.TCPU.NPCC [0x02]) [One] = CPNU (\_SB.PL22, One)
            DerefOf (\_SB.PC00.TCPU.NPCC [0x02]) [0x02] = CPNU (\_SB.PL22, One)
            DerefOf (\_SB.PC00.TCPU.NPCC [0x02]) [0x03] = Zero
            DerefOf (\_SB.PC00.TCPU.NPCC [0x02]) [0x04] = Zero
            DerefOf (\_SB.PC00.TCPU.NPCC [0x02]) [0x05] = PPSZ /* External reference */
        }

        Name (LSTM, Zero)
        Name (_PPC, Zero)  // _PPC: Performance Present Capabilities
        Method (SPPC, 1, Serialized)
        {
            If (CondRefOf (\_SB.CPPC))
            {
                \_SB.CPPC = Arg0
            }

            Switch (ToInteger (\TCNT))
            {
                Case (0x18)
                {
                    Notify (\_SB.PR00, 0x80) // Status Change
                    Notify (\_SB.PR01, 0x80) // Status Change
                    Notify (\_SB.PR02, 0x80) // Status Change
                    Notify (\_SB.PR03, 0x80) // Status Change
                    Notify (\_SB.PR04, 0x80) // Status Change
                    Notify (\_SB.PR05, 0x80) // Status Change
                    Notify (\_SB.PR06, 0x80) // Status Change
                    Notify (\_SB.PR07, 0x80) // Status Change
                    Notify (\_SB.PR08, 0x80) // Status Change
                    Notify (\_SB.PR09, 0x80) // Status Change
                    Notify (\_SB.PR10, 0x80) // Status Change
                    Notify (\_SB.PR11, 0x80) // Status Change
                    Notify (\_SB.PR12, 0x80) // Status Change
                    Notify (\_SB.PR13, 0x80) // Status Change
                    Notify (\_SB.PR14, 0x80) // Status Change
                    Notify (\_SB.PR15, 0x80) // Status Change
                    Notify (\_SB.PR16, 0x80) // Status Change
                    Notify (\_SB.PR17, 0x80) // Status Change
                    Notify (\_SB.PR18, 0x80) // Status Change
                    Notify (\_SB.PR19, 0x80) // Status Change
                    Notify (\_SB.PR20, 0x80) // Status Change
                    Notify (\_SB.PR21, 0x80) // Status Change
                    Notify (\_SB.PR22, 0x80) // Status Change
                    Notify (\_SB.PR23, 0x80) // Status Change
                }
                Case (0x17)
                {
                    Notify (\_SB.PR00, 0x80) // Status Change
                    Notify (\_SB.PR01, 0x80) // Status Change
                    Notify (\_SB.PR02, 0x80) // Status Change
                    Notify (\_SB.PR03, 0x80) // Status Change
                    Notify (\_SB.PR04, 0x80) // Status Change
                    Notify (\_SB.PR05, 0x80) // Status Change
                    Notify (\_SB.PR06, 0x80) // Status Change
                    Notify (\_SB.PR07, 0x80) // Status Change
                    Notify (\_SB.PR08, 0x80) // Status Change
                    Notify (\_SB.PR09, 0x80) // Status Change
                    Notify (\_SB.PR10, 0x80) // Status Change
                    Notify (\_SB.PR11, 0x80) // Status Change
                    Notify (\_SB.PR12, 0x80) // Status Change
                    Notify (\_SB.PR13, 0x80) // Status Change
                    Notify (\_SB.PR14, 0x80) // Status Change
                    Notify (\_SB.PR15, 0x80) // Status Change
                    Notify (\_SB.PR16, 0x80) // Status Change
                    Notify (\_SB.PR17, 0x80) // Status Change
                    Notify (\_SB.PR18, 0x80) // Status Change
                    Notify (\_SB.PR19, 0x80) // Status Change
                    Notify (\_SB.PR20, 0x80) // Status Change
                    Notify (\_SB.PR21, 0x80) // Status Change
                    Notify (\_SB.PR22, 0x80) // Status Change
                }
                Case (0x16)
                {
                    Notify (\_SB.PR00, 0x80) // Status Change
                    Notify (\_SB.PR01, 0x80) // Status Change
                    Notify (\_SB.PR02, 0x80) // Status Change
                    Notify (\_SB.PR03, 0x80) // Status Change
                    Notify (\_SB.PR04, 0x80) // Status Change
                    Notify (\_SB.PR05, 0x80) // Status Change
                    Notify (\_SB.PR06, 0x80) // Status Change
                    Notify (\_SB.PR07, 0x80) // Status Change
                    Notify (\_SB.PR08, 0x80) // Status Change
                    Notify (\_SB.PR09, 0x80) // Status Change
                    Notify (\_SB.PR10, 0x80) // Status Change
                    Notify (\_SB.PR11, 0x80) // Status Change
                    Notify (\_SB.PR12, 0x80) // Status Change
                    Notify (\_SB.PR13, 0x80) // Status Change
                    Notify (\_SB.PR14, 0x80) // Status Change
                    Notify (\_SB.PR15, 0x80) // Status Change
                    Notify (\_SB.PR16, 0x80) // Status Change
                    Notify (\_SB.PR17, 0x80) // Status Change
                    Notify (\_SB.PR18, 0x80) // Status Change
                    Notify (\_SB.PR19, 0x80) // Status Change
                    Notify (\_SB.PR20, 0x80) // Status Change
                    Notify (\_SB.PR21, 0x80) // Status Change
                }
                Case (0x15)
                {
                    Notify (\_SB.PR00, 0x80) // Status Change
                    Notify (\_SB.PR01, 0x80) // Status Change
                    Notify (\_SB.PR02, 0x80) // Status Change
                    Notify (\_SB.PR03, 0x80) // Status Change
                    Notify (\_SB.PR04, 0x80) // Status Change
                    Notify (\_SB.PR05, 0x80) // Status Change
                    Notify (\_SB.PR06, 0x80) // Status Change
                    Notify (\_SB.PR07, 0x80) // Status Change
                    Notify (\_SB.PR08, 0x80) // Status Change
                    Notify (\_SB.PR09, 0x80) // Status Change
                    Notify (\_SB.PR10, 0x80) // Status Change
                    Notify (\_SB.PR11, 0x80) // Status Change
                    Notify (\_SB.PR12, 0x80) // Status Change
                    Notify (\_SB.PR13, 0x80) // Status Change
                    Notify (\_SB.PR14, 0x80) // Status Change
                    Notify (\_SB.PR15, 0x80) // Status Change
                    Notify (\_SB.PR16, 0x80) // Status Change
                    Notify (\_SB.PR17, 0x80) // Status Change
                    Notify (\_SB.PR18, 0x80) // Status Change
                    Notify (\_SB.PR19, 0x80) // Status Change
                    Notify (\_SB.PR20, 0x80) // Status Change
                }
                Case (0x14)
                {
                    Notify (\_SB.PR00, 0x80) // Status Change
                    Notify (\_SB.PR01, 0x80) // Status Change
                    Notify (\_SB.PR02, 0x80) // Status Change
                    Notify (\_SB.PR03, 0x80) // Status Change
                    Notify (\_SB.PR04, 0x80) // Status Change
                    Notify (\_SB.PR05, 0x80) // Status Change
                    Notify (\_SB.PR06, 0x80) // Status Change
                    Notify (\_SB.PR07, 0x80) // Status Change
                    Notify (\_SB.PR08, 0x80) // Status Change
                    Notify (\_SB.PR09, 0x80) // Status Change
                    Notify (\_SB.PR10, 0x80) // Status Change
                    Notify (\_SB.PR11, 0x80) // Status Change
                    Notify (\_SB.PR12, 0x80) // Status Change
                    Notify (\_SB.PR13, 0x80) // Status Change
                    Notify (\_SB.PR14, 0x80) // Status Change
                    Notify (\_SB.PR15, 0x80) // Status Change
                    Notify (\_SB.PR16, 0x80) // Status Change
                    Notify (\_SB.PR17, 0x80) // Status Change
                    Notify (\_SB.PR18, 0x80) // Status Change
                    Notify (\_SB.PR19, 0x80) // Status Change
                }
                Case (0x13)
                {
                    Notify (\_SB.PR00, 0x80) // Status Change
                    Notify (\_SB.PR01, 0x80) // Status Change
                    Notify (\_SB.PR02, 0x80) // Status Change
                    Notify (\_SB.PR03, 0x80) // Status Change
                    Notify (\_SB.PR04, 0x80) // Status Change
                    Notify (\_SB.PR05, 0x80) // Status Change
                    Notify (\_SB.PR06, 0x80) // Status Change
                    Notify (\_SB.PR07, 0x80) // Status Change
                    Notify (\_SB.PR08, 0x80) // Status Change
                    Notify (\_SB.PR09, 0x80) // Status Change
                    Notify (\_SB.PR10, 0x80) // Status Change
                    Notify (\_SB.PR11, 0x80) // Status Change
                    Notify (\_SB.PR12, 0x80) // Status Change
                    Notify (\_SB.PR13, 0x80) // Status Change
                    Notify (\_SB.PR14, 0x80) // Status Change
                    Notify (\_SB.PR15, 0x80) // Status Change
                    Notify (\_SB.PR16, 0x80) // Status Change
                    Notify (\_SB.PR17, 0x80) // Status Change
                    Notify (\_SB.PR18, 0x80) // Status Change
                }
                Case (0x12)
                {
                    Notify (\_SB.PR00, 0x80) // Status Change
                    Notify (\_SB.PR01, 0x80) // Status Change
                    Notify (\_SB.PR02, 0x80) // Status Change
                    Notify (\_SB.PR03, 0x80) // Status Change
                    Notify (\_SB.PR04, 0x80) // Status Change
                    Notify (\_SB.PR05, 0x80) // Status Change
                    Notify (\_SB.PR06, 0x80) // Status Change
                    Notify (\_SB.PR07, 0x80) // Status Change
                    Notify (\_SB.PR08, 0x80) // Status Change
                    Notify (\_SB.PR09, 0x80) // Status Change
                    Notify (\_SB.PR10, 0x80) // Status Change
                    Notify (\_SB.PR11, 0x80) // Status Change
                    Notify (\_SB.PR12, 0x80) // Status Change
                    Notify (\_SB.PR13, 0x80) // Status Change
                    Notify (\_SB.PR14, 0x80) // Status Change
                    Notify (\_SB.PR15, 0x80) // Status Change
                    Notify (\_SB.PR16, 0x80) // Status Change
                    Notify (\_SB.PR17, 0x80) // Status Change
                }
                Case (0x11)
                {
                    Notify (\_SB.PR00, 0x80) // Status Change
                    Notify (\_SB.PR01, 0x80) // Status Change
                    Notify (\_SB.PR02, 0x80) // Status Change
                    Notify (\_SB.PR03, 0x80) // Status Change
                    Notify (\_SB.PR04, 0x80) // Status Change
                    Notify (\_SB.PR05, 0x80) // Status Change
                    Notify (\_SB.PR06, 0x80) // Status Change
                    Notify (\_SB.PR07, 0x80) // Status Change
                    Notify (\_SB.PR08, 0x80) // Status Change
                    Notify (\_SB.PR09, 0x80) // Status Change
                    Notify (\_SB.PR10, 0x80) // Status Change
                    Notify (\_SB.PR11, 0x80) // Status Change
                    Notify (\_SB.PR12, 0x80) // Status Change
                    Notify (\_SB.PR13, 0x80) // Status Change
                    Notify (\_SB.PR14, 0x80) // Status Change
                    Notify (\_SB.PR15, 0x80) // Status Change
                    Notify (\_SB.PR16, 0x80) // Status Change
                }
                Case (0x10)
                {
                    Notify (\_SB.PR00, 0x80) // Status Change
                    Notify (\_SB.PR01, 0x80) // Status Change
                    Notify (\_SB.PR02, 0x80) // Status Change
                    Notify (\_SB.PR03, 0x80) // Status Change
                    Notify (\_SB.PR04, 0x80) // Status Change
                    Notify (\_SB.PR05, 0x80) // Status Change
                    Notify (\_SB.PR06, 0x80) // Status Change
                    Notify (\_SB.PR07, 0x80) // Status Change
                    Notify (\_SB.PR08, 0x80) // Status Change
                    Notify (\_SB.PR09, 0x80) // Status Change
                    Notify (\_SB.PR10, 0x80) // Status Change
                    Notify (\_SB.PR11, 0x80) // Status Change
                    Notify (\_SB.PR12, 0x80) // Status Change
                    Notify (\_SB.PR13, 0x80) // Status Change
                    Notify (\_SB.PR14, 0x80) // Status Change
                    Notify (\_SB.PR15, 0x80) // Status Change
                }
                Case (0x0E)
                {
                    Notify (\_SB.PR00, 0x80) // Status Change
                    Notify (\_SB.PR01, 0x80) // Status Change
                    Notify (\_SB.PR02, 0x80) // Status Change
                    Notify (\_SB.PR03, 0x80) // Status Change
                    Notify (\_SB.PR04, 0x80) // Status Change
                    Notify (\_SB.PR05, 0x80) // Status Change
                    Notify (\_SB.PR06, 0x80) // Status Change
                    Notify (\_SB.PR07, 0x80) // Status Change
                    Notify (\_SB.PR08, 0x80) // Status Change
                    Notify (\_SB.PR09, 0x80) // Status Change
                    Notify (\_SB.PR10, 0x80) // Status Change
                    Notify (\_SB.PR11, 0x80) // Status Change
                    Notify (\_SB.PR12, 0x80) // Status Change
                    Notify (\_SB.PR13, 0x80) // Status Change
                }
                Case (0x0C)
                {
                    Notify (\_SB.PR00, 0x80) // Status Change
                    Notify (\_SB.PR01, 0x80) // Status Change
                    Notify (\_SB.PR02, 0x80) // Status Change
                    Notify (\_SB.PR03, 0x80) // Status Change
                    Notify (\_SB.PR04, 0x80) // Status Change
                    Notify (\_SB.PR05, 0x80) // Status Change
                    Notify (\_SB.PR06, 0x80) // Status Change
                    Notify (\_SB.PR07, 0x80) // Status Change
                    Notify (\_SB.PR08, 0x80) // Status Change
                    Notify (\_SB.PR09, 0x80) // Status Change
                    Notify (\_SB.PR10, 0x80) // Status Change
                    Notify (\_SB.PR11, 0x80) // Status Change
                }
                Case (0x0A)
                {
                    Notify (\_SB.PR00, 0x80) // Status Change
                    Notify (\_SB.PR01, 0x80) // Status Change
                    Notify (\_SB.PR02, 0x80) // Status Change
                    Notify (\_SB.PR03, 0x80) // Status Change
                    Notify (\_SB.PR04, 0x80) // Status Change
                    Notify (\_SB.PR05, 0x80) // Status Change
                    Notify (\_SB.PR06, 0x80) // Status Change
                    Notify (\_SB.PR07, 0x80) // Status Change
                    Notify (\_SB.PR08, 0x80) // Status Change
                    Notify (\_SB.PR09, 0x80) // Status Change
                }
                Case (0x08)
                {
                    Notify (\_SB.PR00, 0x80) // Status Change
                    Notify (\_SB.PR01, 0x80) // Status Change
                    Notify (\_SB.PR02, 0x80) // Status Change
                    Notify (\_SB.PR03, 0x80) // Status Change
                    Notify (\_SB.PR04, 0x80) // Status Change
                    Notify (\_SB.PR05, 0x80) // Status Change
                    Notify (\_SB.PR06, 0x80) // Status Change
                    Notify (\_SB.PR07, 0x80) // Status Change
                }
                Case (0x07)
                {
                    Notify (\_SB.PR00, 0x80) // Status Change
                    Notify (\_SB.PR01, 0x80) // Status Change
                    Notify (\_SB.PR02, 0x80) // Status Change
                    Notify (\_SB.PR03, 0x80) // Status Change
                    Notify (\_SB.PR04, 0x80) // Status Change
                    Notify (\_SB.PR05, 0x80) // Status Change
                    Notify (\_SB.PR06, 0x80) // Status Change
                }
                Case (0x06)
                {
                    Notify (\_SB.PR00, 0x80) // Status Change
                    Notify (\_SB.PR01, 0x80) // Status Change
                    Notify (\_SB.PR02, 0x80) // Status Change
                    Notify (\_SB.PR03, 0x80) // Status Change
                    Notify (\_SB.PR04, 0x80) // Status Change
                    Notify (\_SB.PR05, 0x80) // Status Change
                }
                Case (0x05)
                {
                    Notify (\_SB.PR00, 0x80) // Status Change
                    Notify (\_SB.PR01, 0x80) // Status Change
                    Notify (\_SB.PR02, 0x80) // Status Change
                    Notify (\_SB.PR03, 0x80) // Status Change
                    Notify (\_SB.PR04, 0x80) // Status Change
                }
                Case (0x04)
                {
                    Notify (\_SB.PR00, 0x80) // Status Change
                    Notify (\_SB.PR01, 0x80) // Status Change
                    Notify (\_SB.PR02, 0x80) // Status Change
                    Notify (\_SB.PR03, 0x80) // Status Change
                }
                Case (0x03)
                {
                    Notify (\_SB.PR00, 0x80) // Status Change
                    Notify (\_SB.PR01, 0x80) // Status Change
                    Notify (\_SB.PR02, 0x80) // Status Change
                }
                Case (0x02)
                {
                    Notify (\_SB.PR00, 0x80) // Status Change
                    Notify (\_SB.PR01, 0x80) // Status Change
                }
                Default
                {
                    Notify (\_SB.PR00, 0x80) // Status Change
                }

            }
        }

        Method (SPUR, 1, NotSerialized)
        {
            If ((Arg0 <= \TCNT))
            {
                If ((\_SB.PAGD._STA () == 0x0F))
                {
                    \_SB.PAGD._PUR [One] = Arg0
                    Notify (\_SB.PAGD, 0x80) // Status Change
                }
            }
        }

        Method (PCCC, 0, Serialized)
        {
            PCCX [Zero] = One
            Switch (ToInteger (CPNU (PTDP, Zero)))
            {
                Case (0x39)
                {
                    DerefOf (PCCX [One]) [Zero] = 0xA7F8
                    DerefOf (PCCX [One]) [One] = 0x00017318
                }
                Case (0x2F)
                {
                    DerefOf (PCCX [One]) [Zero] = 0x9858
                    DerefOf (PCCX [One]) [One] = 0x00014C08
                }
                Case (0x25)
                {
                    DerefOf (PCCX [One]) [Zero] = 0x7148
                    DerefOf (PCCX [One]) [One] = 0xD6D8
                }
                Case (0x19)
                {
                    DerefOf (PCCX [One]) [Zero] = 0x3E80
                    DerefOf (PCCX [One]) [One] = 0x7D00
                }
                Case (0x0F)
                {
                    DerefOf (PCCX [One]) [Zero] = 0x36B0
                    DerefOf (PCCX [One]) [One] = 0x7D00
                }
                Case (0x0B)
                {
                    DerefOf (PCCX [One]) [Zero] = 0x36B0
                    DerefOf (PCCX [One]) [One] = 0x61A8
                }
                Default
                {
                    DerefOf (PCCX [One]) [Zero] = 0xFF
                    DerefOf (PCCX [One]) [One] = 0xFF
                }

            }

            Return (PCCX) /* \_SB_.PC00.TCPU.PCCX */
        }

        Name (PCCX, Package (0x02)
        {
            0x80000000, 
            Package (0x02)
            {
                0x80000000, 
                0x80000000
            }
        })
        Name (KEFF, Package (0x1E)
        {
            Package (0x02)
            {
                0x01BC, 
                Zero
            }, 

            Package (0x02)
            {
                0x01CF, 
                0x27
            }, 

            Package (0x02)
            {
                0x01E1, 
                0x4B
            }, 

            Package (0x02)
            {
                0x01F3, 
                0x6C
            }, 

            Package (0x02)
            {
                0x0206, 
                0x8B
            }, 

            Package (0x02)
            {
                0x0218, 
                0xA8
            }, 

            Package (0x02)
            {
                0x022A, 
                0xC3
            }, 

            Package (0x02)
            {
                0x023D, 
                0xDD
            }, 

            Package (0x02)
            {
                0x024F, 
                0xF4
            }, 

            Package (0x02)
            {
                0x0261, 
                0x010B
            }, 

            Package (0x02)
            {
                0x0274, 
                0x011F
            }, 

            Package (0x02)
            {
                0x032C, 
                0x01BD
            }, 

            Package (0x02)
            {
                0x03D7, 
                0x0227
            }, 

            Package (0x02)
            {
                0x048B, 
                0x026D
            }, 

            Package (0x02)
            {
                0x053E, 
                0x02A1
            }, 

            Package (0x02)
            {
                0x05F7, 
                0x02C6
            }, 

            Package (0x02)
            {
                0x06A8, 
                0x02E6
            }, 

            Package (0x02)
            {
                0x075D, 
                0x02FF
            }, 

            Package (0x02)
            {
                0x0818, 
                0x0311
            }, 

            Package (0x02)
            {
                0x08CF, 
                0x0322
            }, 

            Package (0x02)
            {
                0x179C, 
                0x0381
            }, 

            Package (0x02)
            {
                0x2DDC, 
                0x039C
            }, 

            Package (0x02)
            {
                0x44A8, 
                0x039E
            }, 

            Package (0x02)
            {
                0x5C35, 
                0x0397
            }, 

            Package (0x02)
            {
                0x747D, 
                0x038D
            }, 

            Package (0x02)
            {
                0x8D7F, 
                0x0382
            }, 

            Package (0x02)
            {
                0xA768, 
                0x0376
            }, 

            Package (0x02)
            {
                0xC23B, 
                0x0369
            }, 

            Package (0x02)
            {
                0xDE26, 
                0x035A
            }, 

            Package (0x02)
            {
                0xFB7C, 
                0x034A
            }
        })
        Name (CEUP, Package (0x06)
        {
            0x80000000, 
            0x80000000, 
            0x80000000, 
            0x80000000, 
            0x80000000, 
            0x80000000
        })
        Method (_TMP, 0, Serialized)  // _TMP: Temperature
        {
            Return (\_SB.IETM.CTOK (PCTP))
        }

        Method (_DTI, 1, NotSerialized)  // _DTI: Device Temperature Indication
        {
            LSTM = Arg0
            Notify (\_SB.PC00.TCPU, 0x91) // Device-Specific
        }

        Method (_NTT, 0, NotSerialized)  // _NTT: Notification Temperature Threshold
        {
            Return (0x0ADE)
        }

        Name (PTYP, Zero)
        Method (_PSS, 0, NotSerialized)  // _PSS: Performance Supported States
        {
            If (CondRefOf (\_SB.PR00._PSS))
            {
                Return (\_SB.PR00._PSS ())
            }
            Else
            {
                Return (Package (0x02)
                {
                    Package (0x06)
                    {
                        Zero, 
                        Zero, 
                        Zero, 
                        Zero, 
                        Zero, 
                        Zero
                    }, 

                    Package (0x06)
                    {
                        Zero, 
                        Zero, 
                        Zero, 
                        Zero, 
                        Zero, 
                        Zero
                    }
                })
            }
        }

        Method (_TSS, 0, NotSerialized)  // _TSS: Throttling Supported States
        {
            If (CondRefOf (\_SB.PR00._TSS))
            {
                Return (\_SB.PR00._TSS ())
            }
            Else
            {
                Return (Package (0x01)
                {
                    Package (0x05)
                    {
                        One, 
                        Zero, 
                        Zero, 
                        Zero, 
                        Zero
                    }
                })
            }
        }

        Method (_TPC, 0, NotSerialized)  // _TPC: Throttling Present Capabilities
        {
            If (CondRefOf (\_SB.PR00._TPC))
            {
                Return (\_SB.PR00._TPC) /* External reference */
            }
            Else
            {
                Return (Zero)
            }
        }

        Method (_PTC, 0, NotSerialized)  // _PTC: Processor Throttling Control
        {
            If ((CondRefOf (\PF00) && (\PF00 != 0x80000000)))
            {
                If ((\PF00 & 0x04))
                {
                    Return (Package (0x02)
                    {
                        Buffer (0x11)
                        {
                            /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                            /* 0010 */  0x00                                             // .
                        }, 

                        Buffer (0x11)
                        {
                            /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                            /* 0010 */  0x00                                             // .
                        }
                    })
                }
                Else
                {
                    Return (Package (0x02)
                    {
                        Buffer (0x11)
                        {
                            /* 0000 */  0x82, 0x0C, 0x00, 0x01, 0x05, 0x00, 0x00, 0x10,  // ........
                            /* 0008 */  0x18, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                            /* 0010 */  0x00                                             // .
                        }, 

                        Buffer (0x11)
                        {
                            /* 0000 */  0x82, 0x0C, 0x00, 0x01, 0x05, 0x00, 0x00, 0x10,  // ........
                            /* 0008 */  0x18, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                            /* 0010 */  0x00                                             // .
                        }
                    })
                }
            }
            Else
            {
                Return (Package (0x02)
                {
                    Buffer (0x11)
                    {
                        /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x00, 0x00, 0x00, 0x00,  // ........
                        /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                        /* 0010 */  0x00                                             // .
                    }, 

                    Buffer (0x11)
                    {
                        /* 0000 */  0x82, 0x0C, 0x00, 0x7F, 0x00, 0x00, 0x00, 0x00,  // ........
                        /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79,  // .......y
                        /* 0010 */  0x00                                             // .
                    }
                })
            }
        }

        Method (_TSD, 0, NotSerialized)  // _TSD: Throttling State Dependencies
        {
            If (CondRefOf (\_SB.PR00._TSD))
            {
                Return (\_SB.PR00._TSD ())
            }
            Else
            {
                Return (Package (0x01)
                {
                    Package (0x05)
                    {
                        0x05, 
                        Zero, 
                        Zero, 
                        0xFC, 
                        Zero
                    }
                })
            }
        }

        Method (_TDL, 0, NotSerialized)  // _TDL: T-State Depth Limit
        {
            If ((CondRefOf (\_SB.PR00._TSS) && CondRefOf (\_SB.CFGD)))
            {
                If ((\_SB.CFGD & 0x2000))
                {
                    Return ((SizeOf (\_SB.PR00.TSMF) - One))
                }
                Else
                {
                    Return ((SizeOf (\_SB.PR00.TSMC) - One))
                }
            }
            Else
            {
                Return (Zero)
            }
        }

        Method (_PDL, 0, NotSerialized)  // _PDL: P-state Depth Limit
        {
            If (CondRefOf (\_SB.PR00._PSS))
            {
                If ((\_SB.OSCP & 0x0400))
                {
                    Return ((SizeOf (\_SB.PR00.TPSS) - One))
                }
                Else
                {
                    Return ((SizeOf (\_SB.PR00.LPSS) - One))
                }
            }
            Else
            {
                Return (Zero)
            }
        }

        Name (TJMX, 0x6E)
        Method (_AC0, 0, Serialized)  // _ACx: Active Cooling, x=0-9
        {
            Local1 = \_SB.IETM.CTOK (TJMX)
            Local1 -= 0x0A
            If ((LSTM >= Local1))
            {
                Return ((Local1 - 0x14))
            }
            Else
            {
                Return (Local1)
            }
        }

        Method (_AC1, 0, Serialized)  // _ACx: Active Cooling, x=0-9
        {
            Local1 = \_SB.IETM.CTOK (TJMX)
            Local1 -= 0x1E
            If ((LSTM >= Local1))
            {
                Return ((Local1 - 0x14))
            }
            Else
            {
                Return (Local1)
            }
        }

        Method (_AC2, 0, Serialized)  // _ACx: Active Cooling, x=0-9
        {
            Local1 = \_SB.IETM.CTOK (TJMX)
            Local1 -= 0x28
            If ((LSTM >= Local1))
            {
                Return ((Local1 - 0x14))
            }
            Else
            {
                Return (Local1)
            }
        }

        Method (_AC3, 0, Serialized)  // _ACx: Active Cooling, x=0-9
        {
            Local1 = \_SB.IETM.CTOK (TJMX)
            Local1 -= 0x37
            If ((LSTM >= Local1))
            {
                Return ((Local1 - 0x14))
            }
            Else
            {
                Return (Local1)
            }
        }

        Method (_AC4, 0, Serialized)  // _ACx: Active Cooling, x=0-9
        {
            Local1 = \_SB.IETM.CTOK (TJMX)
            Local1 -= 0x46
            If ((LSTM >= Local1))
            {
                Return ((Local1 - 0x14))
            }
            Else
            {
                Return (Local1)
            }
        }

        Method (_PSV, 0, Serialized)  // _PSV: Passive Temperature
        {
            Return (\_SB.IETM.CTOK (TJMX))
        }

        Method (_CRT, 0, Serialized)  // _CRT: Critical Temperature
        {
            Return (\_SB.IETM.CTOK (TJMX))
        }

        Method (_CR3, 0, Serialized)  // _CR3: Warm/Standby Temperature
        {
            Return (\_SB.IETM.CTOK (TJMX))
        }
    }

    Scope (\_SB.IETM)
    {
        Name (DP2P, Package (0x01)
        {
            ToUUID ("9e04115a-ae87-4d1c-9500-0f3e340bfe75") /* Unknown UUID */
        })
        Name (DPSP, Package (0x01)
        {
            ToUUID ("42a441d6-ae6a-462b-a84b-4a8ce79027d3") /* Unknown UUID */
        })
        Name (DASP, Package (0x01)
        {
            ToUUID ("3a95c389-e4b8-4629-a526-c52c88626bae") /* Unknown UUID */
        })
        Name (DA2P, Package (0x01)
        {
            ToUUID ("0e56fab6-bdfc-4e8c-8246-40ecfd4d74ea") /* Unknown UUID */
        })
        Name (DCSP, Package (0x01)
        {
            ToUUID ("97c68ae7-15fa-499c-b8c9-5da81d606e0a") /* Unknown UUID */
        })
        Name (RFIP, Package (0x01)
        {
            ToUUID ("c4ce1849-243a-49f3-b8d5-f97002f38e6a") /* Unknown UUID */
        })
        Name (POBP, Package (0x01)
        {
            ToUUID ("f5a35014-c209-46a4-993a-eb56de7530a1") /* Unknown UUID */
        })
        Name (DAPP, Package (0x01)
        {
            ToUUID ("63be270f-1c11-48fd-a6f7-3af253ff3e2d") /* Unknown UUID */
        })
        Name (DVSP, Package (0x01)
        {
            ToUUID ("6ed722a7-9240-48a5-b479-31eef723d7cf") /* Unknown UUID */
        })
        Name (DPID, Package (0x01)
        {
            ToUUID ("42496e14-bc1b-46e8-a798-ca915464426f") /* Unknown UUID */
        })
    }

    Scope (\_SB.IETM)
    {
        Name (S1ON, Zero)
        Name (S2ON, Zero)
        Name (SSIX, Zero)
        Method (DTDC, 0, NotSerialized)
        {
            \_SB.IETM.ODVP ()
            Notify (\_SB.IETM, 0x88) // Device-Specific
        }

        Method (DTDD, 0, NotSerialized)
        {
            ODV0 = Zero
            \_SB.IETM.ODVP ()
            Notify (\_SB.IETM, 0x88) // Device-Specific
        }

        Method (GTDM, 1, NotSerialized)
        {
            Local0 = Arg0
            Local1 = 0x7F
            Local2 = (Local0 & Local1)
            \ODVD = Local2
            \_SB.IETM.ODVP ()
            Notify (\_SB.IETM, 0x88) // Device-Specific
        }

        Method (OTOL, 1, NotSerialized)
        {
            Local0 = Arg0
            Local1 = 0x80
            Local2 = (Local0 & Local1)
            If ((\EB08 != Zero))
            {
                If ((Local2 != Zero))
                {
                    \ODVC = One
                }
                Else
                {
                    \ODVC = Zero
                }

                \_SB.IETM.ODVP ()
                Notify (\_SB.IETM, 0x88) // Device-Specific
            }
        }

        Method (DXGP, 3, NotSerialized)
        {
            If ((\_SB.IETM.DOSS == One))
            {
                If ((Arg0 == One))
                {
                    If (((Arg1 == Zero) && (Arg2 == One)))
                    {
                        S1ON = One
                    }
                    ElseIf (((Arg1 == One) && (Arg2 == One))){}
                    Else
                    {
                        S1ON = Zero
                    }
                }

                SSIX |= One
                If ((Arg0 == 0x02))
                {
                    If (((Arg1 == Zero) && (Arg2 == One)))
                    {
                        S2ON = One
                    }
                    ElseIf (((Arg1 == One) && (Arg2 == One))){}
                    Else
                    {
                        S2ON = Zero
                    }
                }

                SSIX |= 0x02
                If (((Arg0 == 0x03) && (SSIX != Zero)))
                {
                    If ((SSIX >= One))
                    {
                        If (CondRefOf (\_SB.PC00.LPCB.EC0.SEN1.S1CH))
                        {
                            If (((\_SB.PC00.LPCB.EC0.SEN1.S1CH == Zero) && (\_SB.PC00.LPCB.EC0.SEN1.S1CL == One)))
                            {
                                S1ON = One
                            }
                            ElseIf (((\_SB.PC00.LPCB.EC0.SEN1.S1CH == One) && (\_SB.PC00.LPCB.EC0.SEN1.S1CL == One))){}
                            Else
                            {
                                S1ON = Zero
                            }
                        }
                    }

                    If ((SSIX >= 0x02))
                    {
                        If (CondRefOf (\_SB.PC00.LPCB.EC0.SEN2.S2CH))
                        {
                            If (((\_SB.PC00.LPCB.EC0.SEN2.S2CH == Zero) && (\_SB.PC00.LPCB.EC0.SEN2.S2CL == One)))
                            {
                                S2ON = One
                            }
                            ElseIf (((\_SB.PC00.LPCB.EC0.SEN2.S2CH == One) && (\_SB.PC00.LPCB.EC0.SEN2.S2CL == One))){}
                            Else
                            {
                                S2ON = Zero
                            }
                        }
                    }
                }

                \_SB.PC00.LPCB.EC0.DGPS (SSIX, S1ON, S2ON, One)
            }
            Else
            {
                \_SB.PC00.LPCB.EC0.DGPS (Zero, Zero, Zero, One)
            }
        }
    }

    Scope (\_SB.IETM)
    {
        Method (GDDV, 0, Serialized)
        {
            Switch (((E540 & 0xEF) & 0xFFFFFFFFFFFFFFDF))
            {
                Case (0x0B)
                {
                    Return (Package (0x01)
                    {
                        Buffer (0x09D2)
                        {
                            /* 0000 */  0xE5, 0x1F, 0x94, 0x00, 0x00, 0x00, 0x00, 0x02,  // ........
                            /* 0008 */  0x00, 0x00, 0x00, 0x40, 0x67, 0x64, 0x64, 0x76,  // ...@gddv
                            /* 0010 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 0018 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 0020 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 0028 */  0x00, 0x00, 0x00, 0x00, 0x4F, 0x6C, 0x61, 0x66,  // ....Olaf
                            /* 0030 */  0x31, 0x34, 0x5F, 0x32, 0x34, 0x30, 0x34, 0x30,  // 14_24040
                            /* 0038 */  0x31, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // 1.......
                            /* 0040 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 0048 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 0050 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 0058 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 0060 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 0068 */  0x00, 0x00, 0x00, 0x00, 0x84, 0x3F, 0x2C, 0x14,  // .....?,.
                            /* 0070 */  0xB5, 0x5D, 0xDB, 0x8F, 0x3D, 0x59, 0xDD, 0x15,  // .]..=Y..
                            /* 0078 */  0x21, 0xE9, 0x63, 0x7E, 0x33, 0x60, 0x83, 0x2F,  // !.c~3`./
                            /* 0080 */  0x4E, 0xC1, 0xFA, 0xFA, 0x74, 0x64, 0x1A, 0x4F,  // N...td.O
                            /* 0088 */  0x01, 0x9C, 0x81, 0x84, 0x3E, 0x09, 0x00, 0x00,  // ....>...
                            /* 0090 */  0x52, 0x45, 0x50, 0x4F, 0x5D, 0x00, 0x00, 0x00,  // REPO]...
                            /* 0098 */  0x01, 0xBC, 0xBB, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 00A0 */  0x00, 0x00, 0x72, 0x87, 0xCD, 0xFF, 0x6D, 0x24,  // ..r...m$
                            /* 00A8 */  0x47, 0xDB, 0x3D, 0x24, 0x92, 0xB4, 0x16, 0x6F,  // G.=$...o
                            /* 00B0 */  0x45, 0xD8, 0xC3, 0xF5, 0x66, 0x14, 0x9F, 0x22,  // E...f.."
                            /* 00B8 */  0xD7, 0xF7, 0xDE, 0x67, 0x90, 0x9A, 0xA2, 0x0D,  // ...g....
                            /* 00C0 */  0x39, 0x25, 0xAD, 0xC3, 0x1A, 0xAD, 0x52, 0x0B,  // 9%....R.
                            /* 00C8 */  0x75, 0x38, 0xE1, 0xA4, 0x14, 0x44, 0xF2, 0x5E,  // u8...D.^
                            /* 00D0 */  0xEB, 0x4A, 0x26, 0xD1, 0x3A, 0xDC, 0x92, 0x64,  // .J&.:..d
                            /* 00D8 */  0x0E, 0xD1, 0x63, 0xD9, 0x5A, 0x30, 0x37, 0xCB,  // ..c.Z07.
                            /* 00E0 */  0xD3, 0x63, 0xBC, 0xA4, 0xA3, 0x03, 0x51, 0xE3,  // .c....Q.
                            /* 00E8 */  0xF3, 0xFE, 0xFD, 0xBD, 0x41, 0x17, 0x39, 0xA2,  // ....A.9.
                            /* 00F0 */  0xB3, 0x22, 0x6C, 0xC3, 0xCF, 0x8E, 0xDA, 0x88,  // ."l.....
                            /* 00F8 */  0x35, 0x48, 0xA1, 0x7D, 0x4C, 0x23, 0x1B, 0x4C,  // 5H.}L#.L
                            /* 0100 */  0xEA, 0x81, 0x07, 0xCE, 0x94, 0xF1, 0xF9, 0xAB,  // ........
                            /* 0108 */  0xD0, 0x6D, 0xBC, 0x59, 0x21, 0x59, 0xDE, 0xB5,  // .m.Y!Y..
                            /* 0110 */  0xFD, 0xEE, 0x95, 0x1D, 0x1A, 0xF7, 0xFB, 0x30,  // .......0
                            /* 0118 */  0x36, 0xC4, 0x7C, 0x58, 0xD3, 0xAE, 0xD5, 0xA5,  // 6.|X....
                            /* 0120 */  0x02, 0xCC, 0xCA, 0x4D, 0x2F, 0x8D, 0xB3, 0xF6,  // ...M/...
                            /* 0128 */  0xF1, 0x4F, 0x7C, 0xE3, 0x70, 0xFD, 0x08, 0xC1,  // .O|.p...
                            /* 0130 */  0xCB, 0x33, 0xBF, 0x04, 0x8A, 0x62, 0xCF, 0x81,  // .3...b..
                            /* 0138 */  0xCD, 0x16, 0xB9, 0xAF, 0x9B, 0x8C, 0x74, 0xC5,  // ......t.
                            /* 0140 */  0xC4, 0x8D, 0x08, 0x3B, 0x1C, 0x5D, 0xD5, 0x04,  // ...;.]..
                            /* 0148 */  0x91, 0xF8, 0x1F, 0xB9, 0x26, 0xC8, 0x17, 0x68,  // ....&..h
                            /* 0150 */  0x4C, 0x9E, 0xFC, 0xDD, 0xF2, 0x58, 0xAF, 0xE7,  // L....X..
                            /* 0158 */  0x56, 0x5C, 0xF4, 0x68, 0x88, 0x65, 0x6D, 0xA4,  // V\.h.em.
                            /* 0160 */  0x01, 0xC6, 0x13, 0x69, 0xD8, 0xE2, 0xF7, 0x9B,  // ...i....
                            /* 0168 */  0x08, 0x9C, 0x14, 0x60, 0x6F, 0xDB, 0x6B, 0x1F,  // ...`o.k.
                            /* 0170 */  0xF7, 0x50, 0xB8, 0x49, 0xAB, 0x1B, 0xFC, 0x36,  // .P.I...6
                            /* 0178 */  0xAA, 0x71, 0x86, 0xAE, 0x44, 0x6D, 0x29, 0xB5,  // .q..Dm).
                            /* 0180 */  0x21, 0xC0, 0x23, 0x3D, 0x75, 0x34, 0x46, 0xAA,  // !.#=u4F.
                            /* 0188 */  0x01, 0x4D, 0xCF, 0x36, 0x27, 0xCC, 0xCB, 0x2F,  // .M.6'../
                            /* 0190 */  0xF5, 0x79, 0xA3, 0xF4, 0xA7, 0x79, 0xBE, 0xF3,  // .y...y..
                            /* 0198 */  0x00, 0xDA, 0x99, 0xFB, 0x94, 0x55, 0x82, 0xBA,  // .....U..
                            /* 01A0 */  0x32, 0x18, 0xB5, 0x1F, 0x54, 0xB2, 0x80, 0x37,  // 2...T..7
                            /* 01A8 */  0x0C, 0xCD, 0x7F, 0x27, 0x93, 0x8A, 0xA8, 0xAC,  // ...'....
                            /* 01B0 */  0x7D, 0x7C, 0x02, 0x2D, 0x58, 0xF5, 0xC4, 0x77,  // }|.-X..w
                            /* 01B8 */  0xBA, 0x53, 0x1D, 0x98, 0x89, 0xC1, 0x9A, 0xDE,  // .S......
                            /* 01C0 */  0xDA, 0x9B, 0x41, 0x5A, 0xA0, 0x5F, 0xD1, 0xB3,  // ..AZ._..
                            /* 01C8 */  0xCD, 0x42, 0x03, 0xF3, 0x74, 0xA4, 0x31, 0x96,  // .B..t.1.
                            /* 01D0 */  0xAE, 0xC8, 0x67, 0x79, 0xBF, 0xBF, 0x5B, 0x7D,  // ..gy..[}
                            /* 01D8 */  0x55, 0xF5, 0x39, 0x8A, 0xE1, 0xDB, 0x4E, 0xA1,  // U.9...N.
                            /* 01E0 */  0x78, 0x8D, 0xF2, 0xE8, 0x16, 0x9C, 0x9E, 0x24,  // x......$
                            /* 01E8 */  0x75, 0xCA, 0xA6, 0x9C, 0x3F, 0x6F, 0x6E, 0xCC,  // u...?on.
                            /* 01F0 */  0x15, 0x20, 0xF4, 0x1A, 0xDD, 0x01, 0x72, 0xE9,  // . ....r.
                            /* 01F8 */  0x60, 0xC5, 0x79, 0x92, 0x4B, 0xD4, 0xD6, 0x21,  // `.y.K..!
                            /* 0200 */  0xB3, 0x72, 0xC7, 0x83, 0xE9, 0xED, 0x44, 0xF2,  // .r....D.
                            /* 0208 */  0x1A, 0x7C, 0xB9, 0x83, 0xD0, 0x55, 0x5A, 0xB8,  // .|...UZ.
                            /* 0210 */  0x08, 0x0F, 0x50, 0xED, 0xFE, 0x14, 0xCE, 0x6B,  // ..P....k
                            /* 0218 */  0x3C, 0x69, 0x53, 0x04, 0x7D, 0xEA, 0x32, 0xBE,  // <iS.}.2.
                            /* 0220 */  0xE8, 0xAE, 0xB2, 0xDD, 0x3F, 0x28, 0xC5, 0xA0,  // ....?(..
                            /* 0228 */  0xDE, 0x79, 0xA1, 0x99, 0x10, 0x18, 0x0F, 0x06,  // .y......
                            /* 0230 */  0x16, 0x97, 0x7E, 0xAB, 0xB8, 0x5A, 0x93, 0x94,  // ..~..Z..
                            /* 0238 */  0x4F, 0x64, 0xBD, 0xBF, 0x00, 0x7F, 0x16, 0xFC,  // Od......
                            /* 0240 */  0x8B, 0xA4, 0xF5, 0x8A, 0x1E, 0x01, 0x79, 0x59,  // ......yY
                            /* 0248 */  0x0C, 0x98, 0xE6, 0x5A, 0x37, 0xDD, 0xC0, 0x81,  // ...Z7...
                            /* 0250 */  0x78, 0x42, 0xF7, 0xD8, 0xF0, 0xFB, 0xB5, 0xCF,  // xB......
                            /* 0258 */  0xCE, 0xCD, 0x16, 0xF4, 0x61, 0x33, 0xD5, 0x82,  // ....a3..
                            /* 0260 */  0x9F, 0xA5, 0x6B, 0x7C, 0x45, 0x4E, 0x7B, 0x54,  // ..k|EN{T
                            /* 0268 */  0x7A, 0x91, 0x27, 0x1F, 0x44, 0x04, 0x29, 0x58,  // z.'.D.)X
                            /* 0270 */  0xB7, 0xD3, 0x9C, 0x75, 0x47, 0xA9, 0xA3, 0xA6,  // ...uG...
                            /* 0278 */  0x36, 0xC5, 0xCA, 0x5B, 0xD0, 0x23, 0xDA, 0xCC,  // 6..[.#..
                            /* 0280 */  0x61, 0x9D, 0x28, 0x2B, 0x73, 0x09, 0xBD, 0x53,  // a.(+s..S
                            /* 0288 */  0x36, 0xEC, 0x62, 0x9E, 0x6F, 0xE0, 0x95, 0x95,  // 6.b.o...
                            /* 0290 */  0xDD, 0x6D, 0x14, 0xBF, 0x1D, 0x12, 0x2F, 0x24,  // .m..../$
                            /* 0298 */  0x60, 0xF0, 0x44, 0xC6, 0xEB, 0xFE, 0x9F, 0x8C,  // `.D.....
                            /* 02A0 */  0xAD, 0xEF, 0x3D, 0xAE, 0x6B, 0x38, 0x23, 0xC5,  // ..=.k8#.
                            /* 02A8 */  0x06, 0x60, 0x04, 0x85, 0x1A, 0xA4, 0x82, 0x1F,  // .`......
                            /* 02B0 */  0x4B, 0x33, 0x32, 0x68, 0x91, 0x88, 0xB5, 0xF0,  // K32h....
                            /* 02B8 */  0x61, 0x86, 0x7F, 0x8E, 0xEF, 0xAE, 0xDB, 0xBB,  // a.......
                            /* 02C0 */  0x01, 0x2E, 0x54, 0xAF, 0xB5, 0x62, 0xFD, 0x73,  // ..T..b.s
                            /* 02C8 */  0x7F, 0x83, 0xFD, 0xCA, 0x77, 0xD5, 0x51, 0xB1,  // ....w.Q.
                            /* 02D0 */  0xBE, 0x17, 0x59, 0xE2, 0x4E, 0x6A, 0x73, 0x17,  // ..Y.Njs.
                            /* 02D8 */  0x44, 0xD0, 0xB9, 0x39, 0xD9, 0xE8, 0xB2, 0x15,  // D..9....
                            /* 02E0 */  0x5E, 0xA2, 0x56, 0x84, 0xAE, 0x09, 0xF0, 0xFE,  // ^.V.....
                            /* 02E8 */  0x45, 0x01, 0x10, 0xCB, 0x8D, 0x13, 0x8D, 0x54,  // E......T
                            /* 02F0 */  0x21, 0xEE, 0x64, 0x91, 0x0A, 0xA4, 0x95, 0x5F,  // !.d...._
                            /* 02F8 */  0xC5, 0x8D, 0x78, 0x08, 0x6D, 0x90, 0x1D, 0x9F,  // ..x.m...
                            /* 0300 */  0xBC, 0xDA, 0x71, 0x5F, 0x30, 0x28, 0x31, 0xFA,  // ..q_0(1.
                            /* 0308 */  0x07, 0xC6, 0x3A, 0x48, 0xA1, 0xD4, 0x0B, 0xE6,  // ..:H....
                            /* 0310 */  0x61, 0x57, 0xAF, 0xD1, 0xD9, 0xE5, 0x0A, 0xBE,  // aW......
                            /* 0318 */  0xED, 0x1E, 0x64, 0xEB, 0xC0, 0x47, 0x3F, 0xF7,  // ..d..G?.
                            /* 0320 */  0x02, 0xF7, 0xFD, 0xBE, 0x4D, 0x78, 0x84, 0xCC,  // ....Mx..
                            /* 0328 */  0xA2, 0x67, 0xE3, 0xCC, 0x0A, 0xB0, 0x4E, 0x41,  // .g....NA
                            /* 0330 */  0x42, 0xB3, 0x38, 0x59, 0x5E, 0xC1, 0xFE, 0x50,  // B.8Y^..P
                            /* 0338 */  0x93, 0xE6, 0x25, 0x38, 0xB4, 0x64, 0x4D, 0x6F,  // ..%8.dMo
                            /* 0340 */  0xEF, 0x4E, 0x68, 0x28, 0xA6, 0x2D, 0x59, 0x6A,  // .Nh(.-Yj
                            /* 0348 */  0x45, 0x20, 0x92, 0xAA, 0x6B, 0xE0, 0xF3, 0xE1,  // E ..k...
                            /* 0350 */  0xA9, 0x04, 0xFD, 0xF7, 0x66, 0xD3, 0x6C, 0x94,  // ....f.l.
                            /* 0358 */  0x39, 0xC3, 0x28, 0x68, 0x75, 0x94, 0x6B, 0x8C,  // 9.(hu.k.
                            /* 0360 */  0xFA, 0x6D, 0xC3, 0x81, 0x1B, 0xC4, 0xCA, 0xFD,  // .m......
                            /* 0368 */  0x14, 0xFD, 0x65, 0x14, 0x31, 0x68, 0x5E, 0xEC,  // ..e.1h^.
                            /* 0370 */  0x66, 0x94, 0xCC, 0x00, 0x93, 0xE5, 0x44, 0x61,  // f.....Da
                            /* 0378 */  0x53, 0x21, 0xD2, 0xD5, 0xE5, 0x1F, 0x57, 0xE4,  // S!....W.
                            /* 0380 */  0x39, 0x25, 0xF8, 0xA6, 0xD5, 0x79, 0x12, 0x3E,  // 9%...y.>
                            /* 0388 */  0x9C, 0x4D, 0x92, 0xCC, 0x13, 0x39, 0x34, 0x11,  // .M...94.
                            /* 0390 */  0x88, 0x1D, 0xC4, 0x4D, 0xCA, 0x55, 0x22, 0x2E,  // ...M.U".
                            /* 0398 */  0xC2, 0x48, 0x75, 0x06, 0xCF, 0xCB, 0x2B, 0xE9,  // .Hu...+.
                            /* 03A0 */  0x05, 0x30, 0xF9, 0xF1, 0x6B, 0xE9, 0x93, 0x58,  // .0..k..X
                            /* 03A8 */  0x32, 0xD6, 0x80, 0xFD, 0xA4, 0xC5, 0xD5, 0x6C,  // 2......l
                            /* 03B0 */  0x5F, 0x20, 0x74, 0x43, 0xD4, 0x26, 0xD6, 0xD1,  // _ tC.&..
                            /* 03B8 */  0xD0, 0x23, 0xA5, 0x4F, 0x4D, 0x8A, 0xCD, 0xA2,  // .#.OM...
                            /* 03C0 */  0x36, 0x50, 0xC0, 0xE2, 0x18, 0xD9, 0x9C, 0xB7,  // 6P......
                            /* 03C8 */  0x6D, 0x8C, 0x7A, 0x3A, 0x95, 0xB1, 0xCF, 0x98,  // m.z:....
                            /* 03D0 */  0x87, 0x80, 0x77, 0xD7, 0xA4, 0x10, 0xE4, 0xA4,  // ..w.....
                            /* 03D8 */  0xBE, 0xC7, 0x51, 0xA4, 0x15, 0x30, 0x39, 0x28,  // ..Q..09(
                            /* 03E0 */  0xDE, 0x91, 0x79, 0x10, 0x0D, 0x99, 0x4A, 0xF4,  // ..y...J.
                            /* 03E8 */  0xAE, 0x97, 0x5D, 0xDA, 0xC1, 0x56, 0x9F, 0xC6,  // ..]..V..
                            /* 03F0 */  0x17, 0xA4, 0x5C, 0x9B, 0x27, 0xFB, 0xBD, 0xC5,  // ..\.'...
                            /* 03F8 */  0xF7, 0x38, 0xFF, 0x19, 0x52, 0x3E, 0xE3, 0xDA,  // .8..R>..
                            /* 0400 */  0xF2, 0xC8, 0x02, 0xB7, 0x66, 0x6B, 0xCE, 0xF4,  // ....fk..
                            /* 0408 */  0xFE, 0xE5, 0x13, 0xC0, 0x83, 0x41, 0x05, 0x1B,  // .....A..
                            /* 0410 */  0x71, 0xD7, 0x11, 0x5C, 0x73, 0xAD, 0x69, 0x93,  // q..\s.i.
                            /* 0418 */  0x6D, 0xB9, 0xA6, 0x09, 0x6A, 0x3E, 0x5E, 0x41,  // m...j>^A
                            /* 0420 */  0x83, 0xA8, 0x85, 0x0A, 0xD5, 0x92, 0xD3, 0x69,  // .......i
                            /* 0428 */  0x11, 0x4E, 0x48, 0xF3, 0x70, 0x8D, 0x91, 0xAB,  // .NH.p...
                            /* 0430 */  0x5C, 0x26, 0x15, 0x61, 0xE0, 0x0D, 0x84, 0x7E,  // \&.a...~
                            /* 0438 */  0xD9, 0x17, 0xC4, 0x26, 0x96, 0xD5, 0x8D, 0x75,  // ...&...u
                            /* 0440 */  0x8C, 0x54, 0x65, 0xD5, 0xEE, 0x36, 0x1A, 0x9B,  // .Te..6..
                            /* 0448 */  0x92, 0xFA, 0xAA, 0xAB, 0x69, 0xA5, 0x7E, 0x06,  // ....i.~.
                            /* 0450 */  0x67, 0xA3, 0x53, 0xC3, 0x4D, 0x15, 0x91, 0xBF,  // g.S.M...
                            /* 0458 */  0xF9, 0xD8, 0x41, 0x8A, 0xB3, 0x37, 0x2F, 0x22,  // ..A..7/"
                            /* 0460 */  0xC6, 0x74, 0x3D, 0x0A, 0xE5, 0xF4, 0xDB, 0xF0,  // .t=.....
                            /* 0468 */  0x3F, 0xC2, 0x8F, 0x64, 0xEA, 0xC9, 0x74, 0x61,  // ?..d..ta
                            /* 0470 */  0xD8, 0x51, 0x4F, 0x63, 0x5D, 0x22, 0xA9, 0x44,  // .QOc]".D
                            /* 0478 */  0x05, 0x53, 0xDE, 0x72, 0x62, 0x29, 0x4E, 0xED,  // .S.rb)N.
                            /* 0480 */  0xB8, 0x32, 0xDE, 0xFF, 0x05, 0x78, 0xBD, 0x1A,  // .2...x..
                            /* 0488 */  0xA9, 0x55, 0x33, 0x0A, 0x23, 0xA8, 0x10, 0x50,  // .U3.#..P
                            /* 0490 */  0x85, 0x87, 0xE5, 0x99, 0xFD, 0xCD, 0x9A, 0x2A,  // .......*
                            /* 0498 */  0x05, 0x1E, 0x68, 0xE8, 0x31, 0x99, 0x3D, 0x6A,  // ..h.1.=j
                            /* 04A0 */  0x26, 0xB9, 0xD7, 0x10, 0xE1, 0xDA, 0x17, 0x88,  // &.......
                            /* 04A8 */  0xA1, 0xF5, 0xC6, 0x4C, 0x08, 0xD3, 0x4F, 0x18,  // ...L..O.
                            /* 04B0 */  0x1C, 0x4C, 0x1E, 0x45, 0x6D, 0x1D, 0xFA, 0xAB,  // .L.Em...
                            /* 04B8 */  0xA1, 0xB1, 0xFE, 0x7E, 0xF7, 0x19, 0x6D, 0x95,  // ...~..m.
                            /* 04C0 */  0x74, 0x1E, 0x86, 0x57, 0x36, 0x75, 0x1D, 0x81,  // t..W6u..
                            /* 04C8 */  0xA3, 0x41, 0x14, 0x13, 0xDA, 0x36, 0x83, 0x29,  // .A...6.)
                            /* 04D0 */  0x21, 0xAE, 0x7D, 0x47, 0xDF, 0x5C, 0x8B, 0x97,  // !.}G.\..
                            /* 04D8 */  0xB9, 0xC9, 0xA0, 0xDB, 0xE3, 0xA3, 0x21, 0x24,  // ......!$
                            /* 04E0 */  0x0E, 0x58, 0xAB, 0xCD, 0xFE, 0xD9, 0x61, 0x03,  // .X....a.
                            /* 04E8 */  0xEE, 0x48, 0xDA, 0x97, 0xB6, 0xF7, 0x05, 0x2C,  // .H.....,
                            /* 04F0 */  0x1F, 0x4A, 0x55, 0x94, 0xB9, 0xBF, 0x90, 0x66,  // .JU....f
                            /* 04F8 */  0x07, 0x62, 0xB7, 0xD5, 0x9A, 0xCE, 0x0B, 0x93,  // .b......
                            /* 0500 */  0x90, 0x35, 0x5D, 0xF6, 0xB5, 0xDC, 0x25, 0x54,  // .5]...%T
                            /* 0508 */  0x93, 0x45, 0x01, 0xFE, 0xFA, 0x72, 0x62, 0x93,  // .E...rb.
                            /* 0510 */  0x0B, 0xB7, 0xEF, 0xF9, 0x21, 0xF1, 0x85, 0x0A,  // ....!...
                            /* 0518 */  0xCA, 0xA0, 0xFF, 0xB7, 0x0F, 0xE7, 0x4F, 0x8A,  // ......O.
                            /* 0520 */  0x90, 0x7D, 0xF8, 0xD0, 0xC7, 0x60, 0x68, 0x8B,  // .}...`h.
                            /* 0528 */  0x03, 0xA6, 0x34, 0xDF, 0xF9, 0x24, 0xA9, 0x44,  // ..4..$.D
                            /* 0530 */  0xD7, 0x71, 0xB6, 0x68, 0xC0, 0xDB, 0xFC, 0xE3,  // .q.h....
                            /* 0538 */  0x31, 0x01, 0x43, 0xF7, 0x51, 0x7A, 0x3D, 0x14,  // 1.C.Qz=.
                            /* 0540 */  0xE8, 0x4A, 0xD1, 0x87, 0x7B, 0x5C, 0x5F, 0xC6,  // .J..{\_.
                            /* 0548 */  0x7D, 0x4E, 0x96, 0x23, 0x09, 0x80, 0x61, 0x58,  // }N.#..aX
                            /* 0550 */  0x11, 0xAC, 0xB1, 0x29, 0xF1, 0xCE, 0xA4, 0xF8,  // ...)....
                            /* 0558 */  0xC6, 0x1A, 0xC8, 0x2B, 0xE4, 0x67, 0xC7, 0x69,  // ...+.g.i
                            /* 0560 */  0x63, 0x21, 0xD9, 0x15, 0x49, 0x63, 0xD3, 0xB9,  // c!..Ic..
                            /* 0568 */  0xFB, 0x99, 0x1E, 0x59, 0x37, 0xE7, 0x3B, 0xF3,  // ...Y7.;.
                            /* 0570 */  0x54, 0x46, 0xCB, 0x88, 0xFE, 0x4C, 0xF4, 0x07,  // TF...L..
                            /* 0578 */  0xB6, 0xC1, 0xCF, 0xD2, 0x5A, 0x5C, 0x9B, 0x74,  // ....Z\.t
                            /* 0580 */  0xF6, 0xA0, 0xF7, 0xC5, 0x1C, 0x2F, 0x62, 0x81,  // ...../b.
                            /* 0588 */  0xA3, 0x9B, 0x11, 0x33, 0xA9, 0x12, 0x74, 0x1A,  // ...3..t.
                            /* 0590 */  0x29, 0x3D, 0x7B, 0x6A, 0xC9, 0x93, 0x67, 0xE1,  // )={j..g.
                            /* 0598 */  0x36, 0x4D, 0x60, 0xA2, 0x46, 0x46, 0x0D, 0xB0,  // 6M`.FF..
                            /* 05A0 */  0x51, 0x4C, 0x14, 0x19, 0x7D, 0x15, 0x8D, 0x3B,  // QL..}..;
                            /* 05A8 */  0x7B, 0x7A, 0x3F, 0xEC, 0x60, 0x66, 0x13, 0x80,  // {z?.`f..
                            /* 05B0 */  0xDF, 0x53, 0xAE, 0x24, 0x98, 0x18, 0x4C, 0xDF,  // .S.$..L.
                            /* 05B8 */  0x42, 0xB9, 0x06, 0x3B, 0x29, 0x24, 0xC2, 0x52,  // B..;)$.R
                            /* 05C0 */  0x1F, 0x9F, 0x53, 0x0A, 0x66, 0x0E, 0x88, 0x5F,  // ..S.f.._
                            /* 05C8 */  0x62, 0xF0, 0x90, 0x79, 0x63, 0x71, 0xA5, 0xAD,  // b..ycq..
                            /* 05D0 */  0xD9, 0x52, 0x3B, 0xFA, 0x6B, 0xCA, 0x54, 0xD8,  // .R;.k.T.
                            /* 05D8 */  0x2F, 0xDD, 0xF1, 0x17, 0xC0, 0xF6, 0x5D, 0xD4,  // /.....].
                            /* 05E0 */  0x75, 0x20, 0xD3, 0x72, 0x6C, 0x41, 0x72, 0x13,  // u .rlAr.
                            /* 05E8 */  0xC2, 0x88, 0x9F, 0xF2, 0xEE, 0xC3, 0x2B, 0xE5,  // ......+.
                            /* 05F0 */  0xC4, 0xA1, 0x3A, 0xC9, 0xB8, 0xBA, 0x7E, 0xF3,  // ..:...~.
                            /* 05F8 */  0xA3, 0x45, 0x01, 0x0C, 0xCF, 0x78, 0xD6, 0xCB,  // .E...x..
                            /* 0600 */  0x87, 0x47, 0xEE, 0xF2, 0x00, 0x02, 0x6A, 0xDB,  // .G....j.
                            /* 0608 */  0xCB, 0xDC, 0xD9, 0xB7, 0x2E, 0x62, 0x35, 0xC3,  // .....b5.
                            /* 0610 */  0x09, 0x7F, 0xD8, 0x2B, 0xF7, 0x07, 0x37, 0x7D,  // ...+..7}
                            /* 0618 */  0x95, 0x59, 0xF4, 0x56, 0x74, 0x2F, 0x5F, 0x45,  // .Y.Vt/_E
                            /* 0620 */  0xD5, 0x84, 0x4F, 0xB6, 0x43, 0x69, 0xB9, 0x5C,  // ..O.Ci.\
                            /* 0628 */  0x79, 0x13, 0xAC, 0xB5, 0x62, 0x00, 0xBE, 0x25,  // y...b..%
                            /* 0630 */  0x4B, 0x51, 0x88, 0xE6, 0x0A, 0x43, 0xB9, 0x9D,  // KQ...C..
                            /* 0638 */  0xAE, 0x5C, 0x11, 0x44, 0xBC, 0x16, 0x3C, 0x83,  // .\.D..<.
                            /* 0640 */  0x46, 0x2C, 0x28, 0xF3, 0xF1, 0x47, 0x61, 0x22,  // F,(..Ga"
                            /* 0648 */  0x07, 0x19, 0xF7, 0x43, 0xFF, 0x31, 0xB3, 0xC0,  // ...C.1..
                            /* 0650 */  0x74, 0x3B, 0x09, 0x09, 0xA7, 0xCF, 0x66, 0x63,  // t;....fc
                            /* 0658 */  0xB2, 0xC2, 0x9E, 0xA0, 0x66, 0xDE, 0xA4, 0xC0,  // ....f...
                            /* 0660 */  0x26, 0x9B, 0xEE, 0x4D, 0xF3, 0x31, 0x9A, 0x77,  // &..M.1.w
                            /* 0668 */  0xAE, 0x12, 0xFC, 0x27, 0xBE, 0x2B, 0x72, 0x02,  // ...'.+r.
                            /* 0670 */  0x1C, 0x3D, 0xCE, 0xBC, 0x5F, 0x34, 0x26, 0x4D,  // .=.._4&M
                            /* 0678 */  0x6A, 0xC0, 0xAF, 0xB8, 0x8D, 0x73, 0x0F, 0xAA,  // j....s..
                            /* 0680 */  0xCE, 0x70, 0xB9, 0x2A, 0xA2, 0x72, 0x19, 0x8C,  // .p.*.r..
                            /* 0688 */  0x6F, 0x37, 0x29, 0xD8, 0x54, 0xD6, 0x20, 0xCC,  // o7).T. .
                            /* 0690 */  0x70, 0x74, 0x37, 0x25, 0x2A, 0x50, 0xC9, 0x92,  // pt7%*P..
                            /* 0698 */  0x23, 0x63, 0x16, 0x51, 0xA4, 0x71, 0xEF, 0xD1,  // #c.Q.q..
                            /* 06A0 */  0xED, 0xB4, 0x33, 0x96, 0x2C, 0xE3, 0x4B, 0x56,  // ..3.,.KV
                            /* 06A8 */  0xAC, 0xDE, 0xC2, 0x4B, 0x29, 0x79, 0x5C, 0x43,  // ...K)y\C
                            /* 06B0 */  0x85, 0x36, 0x17, 0x7D, 0xCC, 0x4F, 0x1A, 0x72,  // .6.}.O.r
                            /* 06B8 */  0x3C, 0x57, 0xAF, 0x99, 0x41, 0xEC, 0x67, 0xB6,  // <W..A.g.
                            /* 06C0 */  0xC0, 0x7D, 0xF6, 0xEB, 0x5D, 0x60, 0xD8, 0x13,  // .}..]`..
                            /* 06C8 */  0xB1, 0x05, 0x25, 0xAD, 0x4A, 0xF5, 0xAE, 0x99,  // ..%.J...
                            /* 06D0 */  0xC6, 0x1D, 0x12, 0x52, 0xA3, 0x31, 0x7A, 0xD6,  // ...R.1z.
                            /* 06D8 */  0x80, 0x73, 0x81, 0xC8, 0x4C, 0x95, 0x7D, 0x3F,  // .s..L.}?
                            /* 06E0 */  0x51, 0x40, 0xB1, 0x0E, 0x13, 0x54, 0x4F, 0xDA,  // Q@...TO.
                            /* 06E8 */  0xFF, 0xA9, 0xC5, 0x0E, 0x4B, 0x24, 0xC2, 0x1D,  // ....K$..
                            /* 06F0 */  0x81, 0xE6, 0xE6, 0xED, 0xC3, 0x41, 0x91, 0x3A,  // .....A.:
                            /* 06F8 */  0x09, 0xB6, 0xAC, 0x5D, 0x31, 0x6A, 0xCA, 0x0D,  // ...]1j..
                            /* 0700 */  0x06, 0xAC, 0xC5, 0xDA, 0xFE, 0x5A, 0xB3, 0x82,  // .....Z..
                            /* 0708 */  0x3F, 0x65, 0x3A, 0xE6, 0xAB, 0x6A, 0xA6, 0x1F,  // ?e:..j..
                            /* 0710 */  0x91, 0x7A, 0xC3, 0x3E, 0x6D, 0x9A, 0xC8, 0x27,  // .z.>m..'
                            /* 0718 */  0x31, 0xE0, 0x39, 0x16, 0x88, 0xC9, 0x06, 0x6F,  // 1.9....o
                            /* 0720 */  0xC0, 0xA0, 0x76, 0xDE, 0xBE, 0x88, 0x1A, 0x46,  // ..v....F
                            /* 0728 */  0xAC, 0x75, 0x5D, 0xF7, 0x34, 0x93, 0xF7, 0x2A,  // .u].4..*
                            /* 0730 */  0x71, 0x18, 0x4F, 0x7E, 0x8D, 0xA7, 0x7B, 0xC7,  // q.O~..{.
                            /* 0738 */  0x98, 0x00, 0x7B, 0xCB, 0x1C, 0x2D, 0x28, 0x8A,  // ..{..-(.
                            /* 0740 */  0xC8, 0x86, 0x87, 0x72, 0x28, 0x19, 0xDB, 0xC7,  // ...r(...
                            /* 0748 */  0x25, 0x5D, 0xE4, 0x3D, 0x27, 0x4E, 0x7C, 0x8C,  // %].='N|.
                            /* 0750 */  0xB3, 0x19, 0x6C, 0x04, 0xCC, 0x5D, 0xF6, 0x34,  // ..l..].4
                            /* 0758 */  0x77, 0x9C, 0xF8, 0x3B, 0xD7, 0x4A, 0xE6, 0x09,  // w..;.J..
                            /* 0760 */  0x29, 0xAD, 0x0C, 0x0C, 0x39, 0x81, 0xDD, 0xA4,  // )...9...
                            /* 0768 */  0x10, 0x8F, 0x6A, 0x71, 0xB8, 0x3E, 0xC1, 0xBA,  // ..jq.>..
                            /* 0770 */  0x99, 0x0B, 0x6B, 0x70, 0x71, 0xCE, 0x69, 0xBE,  // ..kpq.i.
                            /* 0778 */  0x0C, 0xF4, 0x0D, 0xF3, 0x77, 0xF9, 0x0E, 0xA6,  // ....w...
                            /* 0780 */  0x03, 0x65, 0x5A, 0x99, 0x47, 0x15, 0xFD, 0xFA,  // .eZ.G...
                            /* 0788 */  0x11, 0x9A, 0x0E, 0x87, 0xA5, 0x11, 0xE0, 0x54,  // .......T
                            /* 0790 */  0xC7, 0x2B, 0x38, 0x6A, 0x93, 0xA5, 0x50, 0xA7,  // .+8j..P.
                            /* 0798 */  0x19, 0x57, 0x3D, 0x62, 0x55, 0xBE, 0x32, 0x1E,  // .W=bU.2.
                            /* 07A0 */  0x9D, 0xA6, 0x01, 0xBB, 0x98, 0xC7, 0xC0, 0x01,  // ........
                            /* 07A8 */  0xBA, 0x52, 0x25, 0xD7, 0x5B, 0xF2, 0x06, 0x91,  // .R%.[...
                            /* 07B0 */  0x28, 0xE7, 0x82, 0x60, 0xC8, 0x4A, 0xEC, 0x13,  // (..`.J..
                            /* 07B8 */  0x06, 0x49, 0xF0, 0x5A, 0x1F, 0x73, 0x5B, 0x12,  // .I.Z.s[.
                            /* 07C0 */  0xFA, 0x02, 0x2A, 0x16, 0x07, 0x84, 0x36, 0x9A,  // ..*...6.
                            /* 07C8 */  0x65, 0x9B, 0xEC, 0xE5, 0xE4, 0xCB, 0x5F, 0xE2,  // e....._.
                            /* 07D0 */  0x45, 0xB2, 0x46, 0xCA, 0xD2, 0x98, 0xBE, 0x1D,  // E.F.....
                            /* 07D8 */  0x09, 0x4C, 0xD1, 0xCE, 0x5D, 0x06, 0xFE, 0x6F,  // .L..]..o
                            /* 07E0 */  0x8C, 0x7E, 0x2B, 0x8A, 0xB4, 0xE7, 0x56, 0x59,  // .~+...VY
                            /* 07E8 */  0x42, 0x0D, 0x24, 0xF8, 0xBC, 0x17, 0xF8, 0xE1,  // B.$.....
                            /* 07F0 */  0x0B, 0xF3, 0x1F, 0xB1, 0x44, 0x2F, 0x6E, 0x1F,  // ....D/n.
                            /* 07F8 */  0x65, 0x28, 0x61, 0x9E, 0x1A, 0x3F, 0x61, 0xA6,  // e(a..?a.
                            /* 0800 */  0x52, 0x9E, 0x81, 0xD4, 0xEB, 0x9B, 0xB3, 0x87,  // R.......
                            /* 0808 */  0xB4, 0x69, 0xEA, 0xD7, 0xE3, 0x94, 0x13, 0x3B,  // .i.....;
                            /* 0810 */  0xD3, 0xE0, 0x0D, 0x39, 0x3A, 0xC6, 0x02, 0xFA,  // ...9:...
                            /* 0818 */  0x22, 0x73, 0xE3, 0xAD, 0xA5, 0x42, 0x91, 0xF0,  // "s...B..
                            /* 0820 */  0xA3, 0x15, 0x29, 0x86, 0x54, 0xFC, 0x8E, 0x16,  // ..).T...
                            /* 0828 */  0x2E, 0xA5, 0x4F, 0xE1, 0x8D, 0x56, 0x59, 0xCE,  // ..O..VY.
                            /* 0830 */  0x7D, 0x19, 0x6D, 0x67, 0x43, 0xE1, 0x96, 0xB2,  // }.mgC...
                            /* 0838 */  0x36, 0x12, 0xD8, 0xD6, 0xAA, 0xFA, 0xFD, 0x5F,  // 6......_
                            /* 0840 */  0x78, 0xE3, 0xED, 0x74, 0x14, 0x21, 0x80, 0xC1,  // x..t.!..
                            /* 0848 */  0xDF, 0x25, 0x04, 0xF5, 0xF7, 0xF6, 0x7E, 0x74,  // .%....~t
                            /* 0850 */  0xE9, 0x9F, 0x9D, 0x85, 0x1A, 0xD9, 0x78, 0x09,  // ......x.
                            /* 0858 */  0xC0, 0x8F, 0x4C, 0x41, 0x7D, 0xD4, 0x0B, 0x7D,  // ..LA}..}
                            /* 0860 */  0x1F, 0x3A, 0x0E, 0x5D, 0x98, 0xB4, 0x70, 0x03,  // .:.]..p.
                            /* 0868 */  0x9B, 0xCB, 0x04, 0x15, 0xC5, 0x4A, 0xDC, 0x7E,  // .....J.~
                            /* 0870 */  0x75, 0x4E, 0xB8, 0x64, 0xF6, 0xA2, 0x55, 0x4B,  // uN.d..UK
                            /* 0878 */  0xAF, 0x6D, 0xC0, 0xFD, 0x36, 0x96, 0x05, 0xD7,  // .m..6...
                            /* 0880 */  0xBD, 0x85, 0x9B, 0xBB, 0x71, 0x41, 0x02, 0x76,  // ....qA.v
                            /* 0888 */  0x62, 0x86, 0x05, 0x71, 0x2D, 0xCA, 0x74, 0x03,  // b..q-.t.
                            /* 0890 */  0xB2, 0xB3, 0x5C, 0xCB, 0x8D, 0x0D, 0xE7, 0x6D,  // ..\....m
                            /* 0898 */  0x8D, 0x5E, 0xB7, 0x29, 0xF6, 0x2A, 0x5D, 0xE8,  // .^.).*].
                            /* 08A0 */  0x58, 0xFD, 0xB6, 0x8E, 0xD6, 0xB2, 0x49, 0x64,  // X.....Id
                            /* 08A8 */  0xC6, 0x43, 0x8A, 0xF4, 0x3E, 0xFF, 0x5F, 0x4B,  // .C..>._K
                            /* 08B0 */  0x21, 0xB8, 0x2C, 0x74, 0xCC, 0x7E, 0x44, 0xF7,  // !.,t.~D.
                            /* 08B8 */  0x13, 0x4D, 0x93, 0xB1, 0x1E, 0xF7, 0x76, 0x67,  // .M....vg
                            /* 08C0 */  0xC7, 0xB6, 0x1B, 0x91, 0xAB, 0x23, 0x25, 0xC0,  // .....#%.
                            /* 08C8 */  0x3B, 0xB6, 0xBB, 0x4A, 0x2D, 0xD8, 0xDF, 0x14,  // ;..J-...
                            /* 08D0 */  0x34, 0x2C, 0xCB, 0xEA, 0x04, 0x0F, 0x3B, 0x74,  // 4,....;t
                            /* 08D8 */  0x0B, 0x70, 0x47, 0xEE, 0xAF, 0xF2, 0x10, 0x20,  // .pG.... 
                            /* 08E0 */  0xFC, 0x39, 0xA7, 0x98, 0xCD, 0x89, 0x34, 0xEC,  // .9....4.
                            /* 08E8 */  0x20, 0xDE, 0x94, 0x7C, 0x74, 0xE9, 0xCD, 0xE5,  //  ..|t...
                            /* 08F0 */  0x96, 0x68, 0xCC, 0x86, 0x7D, 0x6F, 0x30, 0x33,  // .h..}o03
                            /* 08F8 */  0x66, 0x1D, 0xA5, 0x27, 0x41, 0x1B, 0xCF, 0xBC,  // f..'A...
                            /* 0900 */  0xA3, 0xFE, 0xBD, 0x06, 0x0B, 0xAF, 0xB4, 0x45,  // .......E
                            /* 0908 */  0xA5, 0x88, 0x80, 0xA2, 0x3C, 0x23, 0xD6, 0xC2,  // ....<#..
                            /* 0910 */  0xE6, 0x12, 0xC3, 0x15, 0x06, 0x9F, 0xAE, 0x93,  // ........
                            /* 0918 */  0x5B, 0x22, 0xC8, 0xF6, 0x57, 0x9F, 0xD5, 0x54,  // ["..W..T
                            /* 0920 */  0xD6, 0x66, 0x1F, 0xD2, 0xDB, 0x59, 0x70, 0xF7,  // .f...Yp.
                            /* 0928 */  0xC3, 0x41, 0xE6, 0xA4, 0xAD, 0xFE, 0x74, 0x2D,  // .A....t-
                            /* 0930 */  0x1A, 0xFD, 0xBE, 0xB6, 0x8A, 0x88, 0x53, 0x4B,  // ......SK
                            /* 0938 */  0x0E, 0x57, 0xED, 0x5B, 0x27, 0xE2, 0x1A, 0x86,  // .W.['...
                            /* 0940 */  0x0F, 0x55, 0x6B, 0x10, 0x41, 0x1B, 0xF3, 0xEC,  // .Uk.A...
                            /* 0948 */  0x9D, 0x3D, 0x44, 0xE4, 0x03, 0x7C, 0x03, 0x74,  // .=D..|.t
                            /* 0950 */  0x4F, 0x91, 0x06, 0xB6, 0x3D, 0xD3, 0x0C, 0x50,  // O...=..P
                            /* 0958 */  0x5D, 0xD9, 0xAD, 0xF0, 0x8B, 0xFA, 0x40, 0x4D,  // ].....@M
                            /* 0960 */  0x68, 0x6F, 0x37, 0xDC, 0x31, 0x4B, 0x1B, 0x1B,  // ho7.1K..
                            /* 0968 */  0xD3, 0x87, 0x06, 0xE4, 0xFA, 0x37, 0xE8, 0x49,  // .....7.I
                            /* 0970 */  0x0D, 0x3C, 0x4A, 0x84, 0x57, 0xC4, 0xE2, 0x3E,  // .<J.W..>
                            /* 0978 */  0x56, 0xE0, 0xA4, 0xEC, 0x87, 0x34, 0x59, 0x97,  // V....4Y.
                            /* 0980 */  0x74, 0xA0, 0xCF, 0x0E, 0x91, 0x9F, 0x8E, 0xE2,  // t.......
                            /* 0988 */  0x38, 0x82, 0xF3, 0xDC, 0x4D, 0xF8, 0xA6, 0x81,  // 8...M...
                            /* 0990 */  0x02, 0x6F, 0x68, 0xE3, 0x62, 0x06, 0x0D, 0xDB,  // .oh.b...
                            /* 0998 */  0x77, 0xF7, 0xD8, 0xBC, 0xCB, 0x02, 0x38, 0x8A,  // w.....8.
                            /* 09A0 */  0xAC, 0x82, 0x62, 0x00, 0x9F, 0x97, 0x3A, 0x30,  // ..b...:0
                            /* 09A8 */  0x8A, 0xCE, 0xCE, 0xCD, 0x23, 0x38, 0xFE, 0x18,  // ....#8..
                            /* 09B0 */  0x72, 0x70, 0xFF, 0x00, 0xC8, 0x22, 0x21, 0x49,  // rp..."!I
                            /* 09B8 */  0x63, 0x3E, 0x01, 0x37, 0x10, 0x7E, 0xE2, 0x9B,  // c>.7.~..
                            /* 09C0 */  0x9D, 0xE9, 0x9B, 0x2C, 0xE0, 0x31, 0xB5, 0x41,  // ...,.1.A
                            /* 09C8 */  0xFA, 0x2A, 0xAE, 0xE6, 0xAB, 0x7A, 0xA7, 0x2D,  // .*...z.-
                            /* 09D0 */  0x1E, 0xF6                                       // ..
                        }
                    })
                }
                Case (0x0A)
                {
                    Return (Package (0x01)
                    {
                        Buffer (0x09D3)
                        {
                            /* 0000 */  0xE5, 0x1F, 0x94, 0x00, 0x00, 0x00, 0x00, 0x02,  // ........
                            /* 0008 */  0x00, 0x00, 0x00, 0x40, 0x67, 0x64, 0x64, 0x76,  // ...@gddv
                            /* 0010 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 0018 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 0020 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 0028 */  0x00, 0x00, 0x00, 0x00, 0x4F, 0x6C, 0x61, 0x66,  // ....Olaf
                            /* 0030 */  0x31, 0x36, 0x5F, 0x32, 0x34, 0x30, 0x34, 0x30,  // 16_24040
                            /* 0038 */  0x31, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // 1.......
                            /* 0040 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 0048 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 0050 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 0058 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 0060 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 0068 */  0x00, 0x00, 0x00, 0x00, 0xE8, 0xAC, 0x69, 0x24,  // ......i$
                            /* 0070 */  0x70, 0xE6, 0x5A, 0x1F, 0xD4, 0x9E, 0x95, 0x16,  // p.Z.....
                            /* 0078 */  0x62, 0x82, 0xA2, 0x5E, 0x1C, 0x2E, 0xAD, 0x7C,  // b..^...|
                            /* 0080 */  0x1F, 0xDC, 0x35, 0xC9, 0x0C, 0xE8, 0x23, 0x41,  // ..5...#A
                            /* 0088 */  0x5B, 0xA1, 0x52, 0xF8, 0x3F, 0x09, 0x00, 0x00,  // [.R.?...
                            /* 0090 */  0x52, 0x45, 0x50, 0x4F, 0x5D, 0x00, 0x00, 0x00,  // REPO]...
                            /* 0098 */  0x01, 0xBC, 0xBB, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 00A0 */  0x00, 0x00, 0x72, 0x87, 0xCD, 0xFF, 0x6D, 0x24,  // ..r...m$
                            /* 00A8 */  0x47, 0xDB, 0x3D, 0x24, 0x92, 0xB4, 0x16, 0x6F,  // G.=$...o
                            /* 00B0 */  0x45, 0xD8, 0xC3, 0xF5, 0x66, 0x14, 0x9F, 0x22,  // E...f.."
                            /* 00B8 */  0xD7, 0xF7, 0xDE, 0x67, 0x90, 0x9A, 0xA2, 0x0D,  // ...g....
                            /* 00C0 */  0x39, 0x25, 0xAD, 0xC3, 0x1A, 0xAD, 0x52, 0x0B,  // 9%....R.
                            /* 00C8 */  0x75, 0x38, 0xE1, 0xA4, 0x14, 0x42, 0xFA, 0xC7,  // u8...B..
                            /* 00D0 */  0xB8, 0xF3, 0xA4, 0x80, 0x0B, 0x25, 0xDA, 0x3F,  // .....%.?
                            /* 00D8 */  0xEF, 0x6D, 0xED, 0xB0, 0x0A, 0x39, 0xED, 0x21,  // .m...9.!
                            /* 00E0 */  0xDD, 0xC4, 0xC2, 0x8B, 0x86, 0x88, 0xC4, 0x0F,  // ........
                            /* 00E8 */  0x98, 0xEA, 0x64, 0xCD, 0xD9, 0xE8, 0x15, 0x43,  // ..d....C
                            /* 00F0 */  0x5E, 0x90, 0xC7, 0x2F, 0x59, 0x12, 0x22, 0xAB,  // ^../Y.".
                            /* 00F8 */  0xCA, 0x68, 0x05, 0x3C, 0x25, 0x57, 0x7A, 0x83,  // .h.<%Wz.
                            /* 0100 */  0xA3, 0xBE, 0xC5, 0x2C, 0xB3, 0x61, 0x0D, 0x46,  // ...,.a.F
                            /* 0108 */  0x27, 0x48, 0xDA, 0x89, 0x97, 0x72, 0x47, 0x01,  // 'H...rG.
                            /* 0110 */  0xF9, 0x0D, 0x3D, 0x6F, 0x31, 0x74, 0x70, 0xE6,  // ..=o1tp.
                            /* 0118 */  0x4B, 0x85, 0x03, 0xE4, 0xFD, 0x2B, 0x64, 0x20,  // K....+d 
                            /* 0120 */  0x8F, 0x61, 0xA4, 0xBE, 0x5D, 0xD8, 0x3E, 0xDF,  // .a..].>.
                            /* 0128 */  0x6B, 0x4F, 0x0A, 0xBB, 0xD4, 0xD3, 0xF0, 0x06,  // kO......
                            /* 0130 */  0xE5, 0xDD, 0xAC, 0x4A, 0x66, 0xB3, 0x9D, 0x53,  // ...Jf..S
                            /* 0138 */  0xF6, 0x90, 0x95, 0x3A, 0x4D, 0x29, 0x40, 0x37,  // ...:M)@7
                            /* 0140 */  0x27, 0x10, 0x48, 0x10, 0xE4, 0x07, 0x2C, 0xED,  // '.H...,.
                            /* 0148 */  0x88, 0x03, 0x15, 0x4C, 0xC0, 0xF4, 0xF2, 0x94,  // ...L....
                            /* 0150 */  0x4A, 0xC1, 0x38, 0x0E, 0xCB, 0xED, 0x80, 0x25,  // J.8....%
                            /* 0158 */  0xCA, 0x94, 0xFA, 0x58, 0xC8, 0x1A, 0xF7, 0xE0,  // ...X....
                            /* 0160 */  0x61, 0x52, 0xCC, 0x12, 0xC6, 0x50, 0x12, 0xC8,  // aR...P..
                            /* 0168 */  0xDC, 0xB1, 0x3A, 0x39, 0xEF, 0xC2, 0xD2, 0x76,  // ..:9...v
                            /* 0170 */  0xF0, 0xDF, 0x26, 0x2A, 0xAB, 0xC0, 0x35, 0xBD,  // ..&*..5.
                            /* 0178 */  0xB8, 0x50, 0x64, 0x70, 0x2F, 0x7A, 0x27, 0x00,  // .Pdp/z'.
                            /* 0180 */  0xB4, 0x0C, 0x9E, 0xDB, 0xE3, 0x03, 0xB0, 0x65,  // .......e
                            /* 0188 */  0x49, 0x03, 0x18, 0x7A, 0x8A, 0xE3, 0x44, 0xC9,  // I..z..D.
                            /* 0190 */  0xE7, 0x81, 0x15, 0xF6, 0xFF, 0x8B, 0x62, 0xF4,  // ......b.
                            /* 0198 */  0x68, 0x89, 0x39, 0xF1, 0xB1, 0x0C, 0x4A, 0x12,  // h.9...J.
                            /* 01A0 */  0xBC, 0x5B, 0x04, 0x5C, 0xFD, 0xB8, 0x9C, 0xDB,  // .[.\....
                            /* 01A8 */  0x2A, 0x2C, 0x7C, 0xB4, 0x3D, 0x59, 0x4F, 0xB5,  // *,|.=YO.
                            /* 01B0 */  0x03, 0x4D, 0x9A, 0x78, 0x89, 0xA6, 0x2A, 0x07,  // .M.x..*.
                            /* 01B8 */  0x53, 0x53, 0xEF, 0x36, 0x41, 0x62, 0xE3, 0x7F,  // SS.6Ab..
                            /* 01C0 */  0xBB, 0x4A, 0xAC, 0x8A, 0xBE, 0x01, 0x1B, 0x51,  // .J.....Q
                            /* 01C8 */  0x77, 0xEF, 0x03, 0xA5, 0xF7, 0xAB, 0x8A, 0xFC,  // w.......
                            /* 01D0 */  0x4C, 0xA8, 0xCE, 0x69, 0x3E, 0x38, 0xD8, 0xCE,  // L..i>8..
                            /* 01D8 */  0xFC, 0x40, 0x18, 0x55, 0xA8, 0x3A, 0x18, 0x81,  // .@.U.:..
                            /* 01E0 */  0x71, 0x2E, 0xA3, 0x34, 0xB6, 0x12, 0xED, 0xCC,  // q..4....
                            /* 01E8 */  0x2B, 0xF2, 0x76, 0x9A, 0xB4, 0x4A, 0x09, 0xE6,  // +.v..J..
                            /* 01F0 */  0xE1, 0xF4, 0x75, 0xAC, 0x74, 0xA7, 0xF0, 0x49,  // ..u.t..I
                            /* 01F8 */  0xF1, 0xD0, 0x17, 0x56, 0x3F, 0xE5, 0x4E, 0x24,  // ...V?.N$
                            /* 0200 */  0x57, 0xE8, 0x54, 0xAC, 0x9B, 0xFC, 0xDD, 0xD0,  // W.T.....
                            /* 0208 */  0x69, 0x14, 0x85, 0x31, 0x08, 0x85, 0x68, 0x27,  // i..1..h'
                            /* 0210 */  0x95, 0x7C, 0x31, 0x5C, 0xE9, 0xD7, 0xCE, 0x87,  // .|1\....
                            /* 0218 */  0xF8, 0x44, 0x2F, 0x4D, 0x7B, 0xA6, 0xCF, 0x49,  // .D/M{..I
                            /* 0220 */  0xDF, 0xB2, 0xFF, 0xFE, 0x83, 0x66, 0x42, 0x75,  // .....fBu
                            /* 0228 */  0x41, 0x51, 0xD0, 0x7D, 0xB9, 0x18, 0xE5, 0x21,  // AQ.}...!
                            /* 0230 */  0x38, 0x02, 0xCA, 0xD8, 0xB3, 0x07, 0xF3, 0xDD,  // 8.......
                            /* 0238 */  0x45, 0x17, 0x49, 0x79, 0x13, 0x1E, 0x21, 0x95,  // E.Iy..!.
                            /* 0240 */  0x37, 0xD8, 0xC6, 0x60, 0xF8, 0x31, 0x70, 0xA9,  // 7..`.1p.
                            /* 0248 */  0x8D, 0x04, 0x72, 0xC6, 0xB5, 0x02, 0x3A, 0x1F,  // ..r...:.
                            /* 0250 */  0xAB, 0x1C, 0x2B, 0xE8, 0xCD, 0x79, 0xF3, 0xEB,  // ..+..y..
                            /* 0258 */  0x51, 0x74, 0x7B, 0x1A, 0x96, 0x1A, 0xF5, 0xA7,  // Qt{.....
                            /* 0260 */  0xF1, 0x1A, 0x4F, 0xBF, 0x95, 0x74, 0x9E, 0x69,  // ..O..t.i
                            /* 0268 */  0x3E, 0x9C, 0xC1, 0x45, 0x1A, 0x4F, 0x0E, 0x79,  // >..E.O.y
                            /* 0270 */  0x25, 0x78, 0xFB, 0xD3, 0xBA, 0xAF, 0xEF, 0x07,  // %x......
                            /* 0278 */  0x08, 0xE3, 0xE5, 0x83, 0x45, 0x95, 0xE0, 0xB1,  // ....E...
                            /* 0280 */  0xAE, 0x53, 0x01, 0x30, 0x2F, 0x50, 0xDA, 0x36,  // .S.0/P.6
                            /* 0288 */  0x65, 0x55, 0xD7, 0xE3, 0x92, 0x16, 0x36, 0x05,  // eU....6.
                            /* 0290 */  0x91, 0x51, 0x67, 0x60, 0x31, 0x3C, 0x15, 0x97,  // .Qg`1<..
                            /* 0298 */  0xD5, 0x3F, 0x26, 0x61, 0xDB, 0x6E, 0x09, 0xBC,  // .?&a.n..
                            /* 02A0 */  0x7F, 0x46, 0xA0, 0x23, 0xC6, 0x04, 0x79, 0x38,  // .F.#..y8
                            /* 02A8 */  0xA6, 0x6A, 0xFD, 0xED, 0x19, 0x8F, 0x90, 0xA3,  // .j......
                            /* 02B0 */  0x6E, 0xBA, 0x5B, 0x33, 0x6C, 0x29, 0xC4, 0x6E,  // n.[3l).n
                            /* 02B8 */  0x9F, 0x5B, 0x2C, 0x93, 0xF7, 0x9D, 0x84, 0xAE,  // .[,.....
                            /* 02C0 */  0x18, 0x29, 0xCB, 0x2C, 0x47, 0x92, 0x26, 0xE8,  // .).,G.&.
                            /* 02C8 */  0xBA, 0x7C, 0x78, 0xD7, 0xE9, 0xC7, 0x80, 0xC7,  // .|x.....
                            /* 02D0 */  0x10, 0xFB, 0x3E, 0xF6, 0xE6, 0x77, 0x97, 0xA5,  // ..>..w..
                            /* 02D8 */  0xB4, 0xFA, 0x2C, 0xA3, 0x77, 0x39, 0x86, 0xEF,  // ..,.w9..
                            /* 02E0 */  0xFA, 0x47, 0x7D, 0x14, 0x7C, 0xE6, 0xEB, 0x4A,  // .G}.|..J
                            /* 02E8 */  0x67, 0x32, 0x08, 0x8A, 0x7D, 0x29, 0x68, 0x92,  // g2..})h.
                            /* 02F0 */  0x26, 0x58, 0x30, 0x18, 0xDE, 0xD9, 0xCC, 0xE2,  // &X0.....
                            /* 02F8 */  0x2A, 0x64, 0xE6, 0x0A, 0x08, 0xBA, 0xEB, 0x13,  // *d......
                            /* 0300 */  0xDB, 0x7A, 0x68, 0xC1, 0xC7, 0x5E, 0x62, 0x45,  // .zh..^bE
                            /* 0308 */  0x61, 0x00, 0x8C, 0x99, 0xF6, 0x16, 0x29, 0x7B,  // a.....){
                            /* 0310 */  0x1D, 0x7B, 0x8D, 0x43, 0x1E, 0x8C, 0xD1, 0xC6,  // .{.C....
                            /* 0318 */  0xC8, 0x4E, 0x3B, 0x29, 0xED, 0x67, 0xF9, 0x06,  // .N;).g..
                            /* 0320 */  0x99, 0x4A, 0x2A, 0x65, 0xD6, 0xF8, 0x17, 0xC4,  // .J*e....
                            /* 0328 */  0x14, 0x70, 0xD0, 0x68, 0xF6, 0x48, 0x0D, 0x41,  // .p.h.H.A
                            /* 0330 */  0xED, 0x6C, 0x5A, 0xAE, 0x8F, 0xE6, 0xFA, 0x8A,  // .lZ.....
                            /* 0338 */  0xE3, 0x27, 0xFA, 0x39, 0xC4, 0x7D, 0x74, 0x40,  // .'.9.}t@
                            /* 0340 */  0x86, 0x0C, 0x47, 0xE9, 0xF7, 0x29, 0x45, 0x1A,  // ..G..)E.
                            /* 0348 */  0x9D, 0xDF, 0xD4, 0xFA, 0x7F, 0x47, 0x81, 0xE0,  // .....G..
                            /* 0350 */  0x5A, 0xDA, 0x5C, 0x5B, 0xAA, 0x7B, 0xB3, 0x5A,  // Z.\[.{.Z
                            /* 0358 */  0x55, 0x89, 0x1F, 0x4A, 0x9D, 0x56, 0x0C, 0x59,  // U..J.V.Y
                            /* 0360 */  0x33, 0x74, 0x31, 0x1E, 0xA9, 0x7A, 0xC2, 0x51,  // 3t1..z.Q
                            /* 0368 */  0x27, 0xAB, 0x48, 0xC9, 0x09, 0x8B, 0x0A, 0x74,  // '.H....t
                            /* 0370 */  0xD4, 0x06, 0x37, 0xE0, 0x86, 0x3F, 0x97, 0xCA,  // ..7..?..
                            /* 0378 */  0xA1, 0x30, 0xD0, 0xDC, 0xDA, 0x95, 0xDA, 0x7C,  // .0.....|
                            /* 0380 */  0xC9, 0xA8, 0xBA, 0x21, 0xC6, 0x2A, 0x9A, 0x87,  // ...!.*..
                            /* 0388 */  0xB3, 0x15, 0xAD, 0x27, 0xAF, 0x59, 0x7C, 0x30,  // ...'.Y|0
                            /* 0390 */  0x8D, 0xF9, 0x6D, 0x63, 0x52, 0x3C, 0xF6, 0xB4,  // ..mcR<..
                            /* 0398 */  0xD5, 0x0B, 0xDB, 0xB8, 0xBF, 0x03, 0xA2, 0x68,  // .......h
                            /* 03A0 */  0xBF, 0x81, 0x66, 0x10, 0x0D, 0xB6, 0xA6, 0x7B,  // ..f....{
                            /* 03A8 */  0xD1, 0x64, 0xE6, 0x36, 0xC9, 0xDA, 0xBB, 0x54,  // .d.6...T
                            /* 03B0 */  0xA3, 0x43, 0xC3, 0xCD, 0x22, 0x43, 0x37, 0x1B,  // .C.."C7.
                            /* 03B8 */  0x2C, 0xD4, 0xAA, 0x4F, 0xD1, 0xCD, 0x07, 0xA4,  // ,..O....
                            /* 03C0 */  0xE0, 0x80, 0x35, 0x20, 0x57, 0xC8, 0x9A, 0xF0,  // ..5 W...
                            /* 03C8 */  0xC2, 0xF8, 0x8E, 0xEF, 0x6B, 0x05, 0x96, 0x34,  // ....k..4
                            /* 03D0 */  0x63, 0x5E, 0x55, 0x7C, 0x4A, 0x91, 0x18, 0x3F,  // c^U|J..?
                            /* 03D8 */  0x60, 0x0B, 0xB6, 0x48, 0x9F, 0x29, 0x5D, 0xAA,  // `..H.)].
                            /* 03E0 */  0x4F, 0x94, 0x7C, 0xA6, 0x0C, 0x18, 0x88, 0xC2,  // O.|.....
                            /* 03E8 */  0x45, 0x24, 0x90, 0x20, 0xC1, 0x24, 0x3C, 0x1C,  // E$. .$<.
                            /* 03F0 */  0x8F, 0x0F, 0x04, 0x19, 0x72, 0x9E, 0x81, 0x66,  // ....r..f
                            /* 03F8 */  0x24, 0xCE, 0x8D, 0x04, 0x0E, 0xD0, 0xE1, 0x03,  // $.......
                            /* 0400 */  0xF7, 0x22, 0xC4, 0xE5, 0xD6, 0x94, 0xA9, 0x28,  // .".....(
                            /* 0408 */  0x89, 0x68, 0xFA, 0xCA, 0xEF, 0x1C, 0x39, 0x87,  // .h....9.
                            /* 0410 */  0x71, 0xB8, 0x00, 0x08, 0xAB, 0x03, 0x66, 0x8F,  // q.....f.
                            /* 0418 */  0x11, 0xDA, 0xCA, 0xB2, 0x10, 0xFD, 0xEB, 0xCA,  // ........
                            /* 0420 */  0x00, 0x36, 0x9B, 0x5C, 0x47, 0x4C, 0x9E, 0x63,  // .6.\GL.c
                            /* 0428 */  0x1D, 0x19, 0xD8, 0xFA, 0xA1, 0x54, 0xF4, 0x05,  // .....T..
                            /* 0430 */  0x8D, 0xCA, 0x58, 0xDE, 0x9F, 0xF9, 0x3D, 0x11,  // ..X...=.
                            /* 0438 */  0xD0, 0xDA, 0x29, 0x7F, 0x61, 0x3C, 0xB1, 0xAD,  // ..).a<..
                            /* 0440 */  0x12, 0x3D, 0x25, 0x7A, 0xD7, 0xA8, 0x43, 0x8D,  // .=%z..C.
                            /* 0448 */  0xED, 0xD5, 0x6F, 0x45, 0x73, 0x25, 0x6F, 0x45,  // ..oEs%oE
                            /* 0450 */  0xD0, 0x18, 0x1E, 0xC2, 0x95, 0x02, 0xB0, 0x3F,  // .......?
                            /* 0458 */  0x4B, 0x06, 0x65, 0xB6, 0x9D, 0x8F, 0x73, 0x05,  // K.e...s.
                            /* 0460 */  0x7B, 0x38, 0x3B, 0x9B, 0x5F, 0x76, 0xE2, 0x01,  // {8;._v..
                            /* 0468 */  0x62, 0x13, 0xF9, 0xD8, 0xD1, 0x19, 0xF8, 0xAF,  // b.......
                            /* 0470 */  0xF0, 0x68, 0x44, 0x94, 0x10, 0x55, 0x07, 0x91,  // .hD..U..
                            /* 0478 */  0x83, 0x11, 0x47, 0x26, 0x15, 0x9B, 0x97, 0xA2,  // ..G&....
                            /* 0480 */  0x24, 0x51, 0x94, 0x9B, 0x87, 0x1C, 0x2D, 0xF2,  // $Q....-.
                            /* 0488 */  0x7A, 0xB5, 0x75, 0x35, 0x1E, 0x13, 0x8A, 0xD7,  // z.u5....
                            /* 0490 */  0xF4, 0x9E, 0x91, 0x43, 0x96, 0x27, 0xE9, 0x9C,  // ...C.'..
                            /* 0498 */  0xC9, 0x8A, 0x9A, 0x11, 0x57, 0x43, 0xF5, 0xE2,  // ....WC..
                            /* 04A0 */  0xB2, 0x4D, 0x8C, 0x77, 0x61, 0xBB, 0xFD, 0x65,  // .M.wa..e
                            /* 04A8 */  0x4D, 0xF0, 0x7E, 0x5E, 0xD5, 0x71, 0x23, 0xFA,  // M.~^.q#.
                            /* 04B0 */  0x8D, 0x31, 0xAB, 0x2F, 0x89, 0xD8, 0xA6, 0x95,  // .1./....
                            /* 04B8 */  0x3B, 0xD3, 0xDD, 0xF3, 0xB8, 0x8E, 0x9C, 0x54,  // ;......T
                            /* 04C0 */  0x30, 0xB1, 0x12, 0x78, 0xA4, 0xAB, 0xD6, 0x9E,  // 0..x....
                            /* 04C8 */  0xA8, 0xD5, 0x7F, 0xE1, 0x5E, 0x3F, 0x77, 0xDC,  // ....^?w.
                            /* 04D0 */  0x7B, 0x96, 0x39, 0x48, 0xE9, 0x4C, 0x30, 0x9D,  // {.9H.L0.
                            /* 04D8 */  0xBE, 0x62, 0x81, 0x9A, 0xC2, 0xC5, 0x47, 0x57,  // .b....GW
                            /* 04E0 */  0x24, 0x92, 0x35, 0xA0, 0xA4, 0xAD, 0x3E, 0xCD,  // $.5...>.
                            /* 04E8 */  0xA5, 0x85, 0xEF, 0x15, 0x96, 0x4D, 0x04, 0xBE,  // .....M..
                            /* 04F0 */  0x7C, 0xBE, 0xCC, 0x90, 0xBC, 0x2E, 0xEB, 0xAD,  // |.......
                            /* 04F8 */  0xFE, 0xDE, 0x29, 0x26, 0x5E, 0xB4, 0xA1, 0x28,  // ..)&^..(
                            /* 0500 */  0xA5, 0x9A, 0x4C, 0x88, 0xF2, 0xC7, 0x32, 0x2B,  // ..L...2+
                            /* 0508 */  0x3E, 0x11, 0xF6, 0x30, 0x2A, 0x21, 0x47, 0x4C,  // >..0*!GL
                            /* 0510 */  0x5A, 0x07, 0x7B, 0x47, 0x1A, 0xC5, 0x53, 0xB3,  // Z.{G..S.
                            /* 0518 */  0xAE, 0xDD, 0xD6, 0xE7, 0xA7, 0xEA, 0x47, 0xF2,  // ......G.
                            /* 0520 */  0xC0, 0xD4, 0x02, 0x31, 0x4E, 0x43, 0xB5, 0xCE,  // ...1NC..
                            /* 0528 */  0xE5, 0x5D, 0x63, 0x3A, 0x5D, 0x8A, 0x76, 0xF1,  // .]c:].v.
                            /* 0530 */  0x0F, 0x9E, 0xAB, 0x7D, 0x83, 0xD4, 0x8D, 0x06,  // ...}....
                            /* 0538 */  0x5F, 0xF4, 0x1B, 0xB3, 0x20, 0x82, 0x62, 0x33,  // _... .b3
                            /* 0540 */  0x03, 0x51, 0xDA, 0xB5, 0x94, 0x0D, 0x2F, 0xA4,  // .Q..../.
                            /* 0548 */  0x4F, 0x86, 0xC5, 0x8A, 0x62, 0xD0, 0xCD, 0x6A,  // O...b..j
                            /* 0550 */  0x9B, 0x39, 0x27, 0xBA, 0xCE, 0x4E, 0x72, 0xD5,  // .9'..Nr.
                            /* 0558 */  0x60, 0xE9, 0x8E, 0x2D, 0xB5, 0xBA, 0x94, 0x42,  // `..-...B
                            /* 0560 */  0x44, 0x1C, 0xDE, 0x33, 0x41, 0x7B, 0x71, 0xC2,  // D..3A{q.
                            /* 0568 */  0x98, 0xE6, 0xAA, 0xB0, 0x80, 0xC5, 0xB2, 0x28,  // .......(
                            /* 0570 */  0x2D, 0x7B, 0x05, 0x71, 0xA7, 0x6F, 0x6C, 0x01,  // -{.q.ol.
                            /* 0578 */  0xE4, 0xC7, 0xB2, 0x64, 0xC8, 0x2C, 0xE7, 0x37,  // ...d.,.7
                            /* 0580 */  0xD4, 0x88, 0xB9, 0x14, 0xD5, 0xC1, 0x0A, 0x48,  // .......H
                            /* 0588 */  0xCA, 0xAC, 0x2E, 0xEC, 0x4D, 0xFA, 0x98, 0x00,  // ....M...
                            /* 0590 */  0x82, 0xD4, 0x10, 0x30, 0xD0, 0x6E, 0x12, 0x22,  // ...0.n."
                            /* 0598 */  0x9D, 0x1C, 0x5A, 0xB2, 0x61, 0xB2, 0x38, 0x6C,  // ..Z.a.8l
                            /* 05A0 */  0x2D, 0xE9, 0x2E, 0x57, 0xE0, 0x09, 0x80, 0xC5,  // -..W....
                            /* 05A8 */  0x8E, 0xFD, 0x03, 0x00, 0xBF, 0x27, 0x92, 0xA5,  // .....'..
                            /* 05B0 */  0x59, 0xFA, 0xA6, 0x85, 0xCF, 0xAC, 0xDE, 0x24,  // Y......$
                            /* 05B8 */  0x81, 0x0A, 0x58, 0xAB, 0xCD, 0x1E, 0xD4, 0xF8,  // ..X.....
                            /* 05C0 */  0xFD, 0xED, 0xEE, 0xDE, 0x1D, 0x70, 0xB4, 0x14,  // .....p..
                            /* 05C8 */  0x2B, 0x2B, 0xAF, 0x59, 0x4C, 0x4C, 0x35, 0x9B,  // ++.YLL5.
                            /* 05D0 */  0x63, 0xEC, 0xE7, 0xF2, 0x0E, 0xAB, 0xE2, 0x48,  // c......H
                            /* 05D8 */  0x21, 0x93, 0x0C, 0x05, 0x88, 0xBD, 0x2B, 0x13,  // !.....+.
                            /* 05E0 */  0x0C, 0x3F, 0xE1, 0xBC, 0x66, 0xE6, 0x77, 0xB2,  // .?..f.w.
                            /* 05E8 */  0x7A, 0xCE, 0xEF, 0xDA, 0xBC, 0x21, 0x71, 0x17,  // z....!q.
                            /* 05F0 */  0x1D, 0x94, 0x3F, 0xAC, 0x9B, 0x9D, 0xF5, 0x61,  // ..?....a
                            /* 05F8 */  0x2C, 0xED, 0xFF, 0x09, 0xDF, 0xB5, 0x56, 0x94,  // ,.....V.
                            /* 0600 */  0x29, 0xE6, 0xDE, 0xB7, 0xE7, 0x65, 0x8D, 0x4E,  // )....e.N
                            /* 0608 */  0x51, 0xFC, 0x27, 0x21, 0x34, 0x56, 0x0C, 0x06,  // Q.'!4V..
                            /* 0610 */  0x6D, 0x79, 0x22, 0x8B, 0xB6, 0x26, 0x57, 0x1F,  // my"..&W.
                            /* 0618 */  0x1E, 0xA4, 0x2E, 0xC7, 0x04, 0x93, 0xEE, 0x59,  // .......Y
                            /* 0620 */  0x33, 0xF0, 0xCE, 0xCF, 0xBC, 0x50, 0x58, 0xE8,  // 3....PX.
                            /* 0628 */  0xF4, 0x32, 0x8A, 0x4A, 0xD3, 0xA8, 0x9E, 0x51,  // .2.J...Q
                            /* 0630 */  0x1D, 0xDA, 0x5F, 0x3D, 0x20, 0xB4, 0xE4, 0xEF,  // .._= ...
                            /* 0638 */  0x03, 0xDD, 0xBD, 0x7B, 0x17, 0xC7, 0x6B, 0x6F,  // ...{..ko
                            /* 0640 */  0x2B, 0x0B, 0xC3, 0x44, 0xEB, 0xF8, 0xBC, 0x9A,  // +..D....
                            /* 0648 */  0x52, 0xEE, 0x81, 0x4C, 0x91, 0xF1, 0xD0, 0xF8,  // R..L....
                            /* 0650 */  0x79, 0xDC, 0xE1, 0x68, 0x16, 0x3B, 0x23, 0x1C,  // y..h.;#.
                            /* 0658 */  0xC2, 0x1A, 0x91, 0x0F, 0x91, 0x72, 0x6A, 0xF4,  // .....rj.
                            /* 0660 */  0x43, 0xBF, 0x44, 0x9C, 0xB8, 0x88, 0x2D, 0x75,  // C.D...-u
                            /* 0668 */  0xBA, 0xC8, 0x4F, 0x6D, 0x2A, 0xB9, 0x8E, 0x5C,  // ..Om*..\
                            /* 0670 */  0xAC, 0xE4, 0xE3, 0x9F, 0x5C, 0xEE, 0x70, 0xB0,  // ....\.p.
                            /* 0678 */  0xC5, 0x9A, 0xC2, 0xF0, 0x1F, 0x56, 0x15, 0x87,  // .....V..
                            /* 0680 */  0xF8, 0x04, 0xCA, 0x8E, 0xCA, 0x6A, 0x68, 0xB6,  // .....jh.
                            /* 0688 */  0xAB, 0x2B, 0xC1, 0xF6, 0x47, 0x04, 0x48, 0xF8,  // .+..G.H.
                            /* 0690 */  0x40, 0xC3, 0xF0, 0x3F, 0x24, 0x71, 0xF0, 0x38,  // @..?$q.8
                            /* 0698 */  0x23, 0xE5, 0xA9, 0x67, 0x8C, 0x14, 0xDC, 0x3C,  // #..g...<
                            /* 06A0 */  0x9C, 0xDE, 0x22, 0x49, 0xBD, 0x15, 0x64, 0xFE,  // .."I..d.
                            /* 06A8 */  0x83, 0xF5, 0x39, 0x10, 0xC5, 0xF4, 0x2E, 0xEC,  // ..9.....
                            /* 06B0 */  0xBB, 0x34, 0xCB, 0xAC, 0x9D, 0xD7, 0x3D, 0x7E,  // .4....=~
                            /* 06B8 */  0xBD, 0x29, 0x0B, 0xC0, 0xF1, 0x30, 0x2B, 0x7B,  // .)...0+{
                            /* 06C0 */  0x0B, 0x7B, 0x50, 0x53, 0x68, 0xE2, 0x89, 0x4B,  // .{PSh..K
                            /* 06C8 */  0x6B, 0xCD, 0x36, 0x1A, 0x70, 0x5F, 0x5A, 0x9D,  // k.6.p_Z.
                            /* 06D0 */  0x75, 0x0A, 0x24, 0xAD, 0xFD, 0x4A, 0x34, 0xBD,  // u.$..J4.
                            /* 06D8 */  0x94, 0xBB, 0x02, 0x9F, 0xBF, 0xFB, 0xAF, 0x5E,  // .......^
                            /* 06E0 */  0x49, 0x60, 0x52, 0xF8, 0xD5, 0xFC, 0xB9, 0xF5,  // I`R.....
                            /* 06E8 */  0x19, 0x94, 0x32, 0x72, 0x40, 0x74, 0x53, 0x2F,  // ..2r@tS/
                            /* 06F0 */  0x34, 0xE2, 0x96, 0xCF, 0x51, 0x6A, 0x83, 0xD3,  // 4...Qj..
                            /* 06F8 */  0x1E, 0x14, 0x74, 0x74, 0x3F, 0x09, 0xB1, 0x43,  // ..tt?..C
                            /* 0700 */  0x13, 0x16, 0x6B, 0x27, 0x55, 0xC9, 0xB8, 0xF0,  // ..k'U...
                            /* 0708 */  0x39, 0x4D, 0xF1, 0x21, 0xB2, 0x59, 0x2F, 0x3B,  // 9M.!.Y/;
                            /* 0710 */  0xB8, 0x86, 0x92, 0x7C, 0x68, 0xFA, 0x56, 0x36,  // ...|h.V6
                            /* 0718 */  0x36, 0x6B, 0x93, 0x46, 0x72, 0x2F, 0x3B, 0xCC,  // 6k.Fr/;.
                            /* 0720 */  0xC9, 0xFF, 0xFC, 0x70, 0xD0, 0x1E, 0x44, 0x00,  // ...p..D.
                            /* 0728 */  0xDC, 0xE9, 0xFF, 0x74, 0x76, 0x14, 0x4E, 0x2D,  // ...tv.N-
                            /* 0730 */  0x6B, 0x08, 0x51, 0xB4, 0x7B, 0xCF, 0x0C, 0xBD,  // k.Q.{...
                            /* 0738 */  0x91, 0xAA, 0x6F, 0xF7, 0x25, 0x87, 0xC0, 0x59,  // ..o.%..Y
                            /* 0740 */  0x0E, 0xE5, 0x06, 0x77, 0xA6, 0x4F, 0xEF, 0x73,  // ...w.O.s
                            /* 0748 */  0x91, 0x69, 0x70, 0xA5, 0x0F, 0xEB, 0xFB, 0xD7,  // .ip.....
                            /* 0750 */  0x64, 0x79, 0x1C, 0x13, 0x04, 0x9A, 0xCE, 0x7A,  // dy.....z
                            /* 0758 */  0x80, 0x19, 0x83, 0xE1, 0xDA, 0x44, 0x7E, 0xA5,  // .....D~.
                            /* 0760 */  0x64, 0x8B, 0x2F, 0xDE, 0xC1, 0x88, 0x49, 0x45,  // d./...IE
                            /* 0768 */  0x6A, 0x2E, 0x04, 0x21, 0x19, 0x10, 0xDD, 0x0E,  // j..!....
                            /* 0770 */  0x7E, 0x05, 0x15, 0x8A, 0xD9, 0x70, 0x4D, 0x8A,  // ~....pM.
                            /* 0778 */  0x4C, 0xFB, 0xCA, 0x49, 0x17, 0xA3, 0xF8, 0x1C,  // L..I....
                            /* 0780 */  0x12, 0x08, 0x58, 0x7C, 0x58, 0xC2, 0xFA, 0x03,  // ..X|X...
                            /* 0788 */  0x34, 0x4D, 0x48, 0x5A, 0x6D, 0x63, 0xC2, 0x8B,  // 4MHZmc..
                            /* 0790 */  0x68, 0xDE, 0xB7, 0xF2, 0x3A, 0x75, 0x6D, 0x9C,  // h...:um.
                            /* 0798 */  0x26, 0x21, 0x6D, 0xE2, 0x3B, 0x0A, 0xE5, 0x70,  // &!m.;..p
                            /* 07A0 */  0x7C, 0x3B, 0xDD, 0x13, 0xD8, 0x22, 0xAD, 0x87,  // |;..."..
                            /* 07A8 */  0x26, 0x52, 0x20, 0xFD, 0xD8, 0x3E, 0x81, 0xA5,  // &R ..>..
                            /* 07B0 */  0x38, 0x30, 0x61, 0xB2, 0xF4, 0xE2, 0x0E, 0x44,  // 80a....D
                            /* 07B8 */  0xCD, 0x83, 0xEE, 0x9C, 0x9C, 0x7C, 0x0F, 0x2C,  // .....|.,
                            /* 07C0 */  0x7E, 0xAD, 0xD8, 0xF9, 0x46, 0xF4, 0xEF, 0x20,  // ~...F.. 
                            /* 07C8 */  0xCE, 0x3D, 0xD2, 0xBB, 0x04, 0x35, 0xAC, 0xE3,  // .=...5..
                            /* 07D0 */  0x10, 0x2D, 0x48, 0x5F, 0x54, 0x6A, 0x86, 0x3D,  // .-H_Tj.=
                            /* 07D8 */  0x2D, 0xDF, 0x79, 0xA7, 0x70, 0x53, 0x9E, 0x70,  // -.y.pS.p
                            /* 07E0 */  0x2F, 0x37, 0x6B, 0x46, 0x11, 0x08, 0x44, 0x47,  // /7kF..DG
                            /* 07E8 */  0x64, 0xD1, 0x45, 0x6B, 0x65, 0x64, 0x20, 0xC2,  // d.Eked .
                            /* 07F0 */  0x75, 0xCE, 0xE8, 0x93, 0x95, 0x1C, 0x78, 0x13,  // u.....x.
                            /* 07F8 */  0x6A, 0xA1, 0xF4, 0x5F, 0x35, 0x5A, 0xE8, 0xB2,  // j.._5Z..
                            /* 0800 */  0x86, 0xB2, 0x6E, 0xD3, 0xFF, 0x43, 0x75, 0x59,  // ..n..CuY
                            /* 0808 */  0x3C, 0xB0, 0x71, 0x2D, 0x54, 0xDE, 0x4E, 0x0F,  // <.q-T.N.
                            /* 0810 */  0x2F, 0xD5, 0x5F, 0x68, 0x47, 0xA7, 0xFF, 0xE6,  // /._hG...
                            /* 0818 */  0x3B, 0x9B, 0x11, 0x7F, 0xCE, 0x48, 0x8E, 0x8E,  // ;....H..
                            /* 0820 */  0xD3, 0x0D, 0x03, 0x3F, 0x07, 0x4B, 0xB9, 0x3B,  // ...?.K.;
                            /* 0828 */  0x10, 0x62, 0x93, 0xFF, 0x3F, 0xB6, 0x5E, 0xDA,  // .b..?.^.
                            /* 0830 */  0x9D, 0x31, 0x8E, 0xAA, 0x7E, 0x6B, 0xC9, 0x55,  // .1..~k.U
                            /* 0838 */  0x9C, 0x7A, 0xB5, 0x08, 0xF8, 0xB8, 0x96, 0x9A,  // .z......
                            /* 0840 */  0x23, 0x1A, 0x32, 0xDF, 0x2C, 0x1F, 0xDD, 0x34,  // #.2.,..4
                            /* 0848 */  0x17, 0xB8, 0x55, 0xA1, 0x88, 0x3A, 0xF6, 0xA7,  // ..U..:..
                            /* 0850 */  0xFB, 0xAF, 0x0D, 0x4D, 0xE8, 0x7B, 0x18, 0x0A,  // ...M.{..
                            /* 0858 */  0xC5, 0x16, 0x8A, 0x41, 0xBF, 0x9C, 0x74, 0x80,  // ...A..t.
                            /* 0860 */  0xD3, 0x8E, 0x97, 0xCB, 0x70, 0xFD, 0x6E, 0xF8,  // ....p.n.
                            /* 0868 */  0xB3, 0x7D, 0x9D, 0x45, 0x14, 0xEE, 0x48, 0xDC,  // .}.E..H.
                            /* 0870 */  0x75, 0xC7, 0x9C, 0xF2, 0x2F, 0x3D, 0x52, 0x18,  // u.../=R.
                            /* 0878 */  0xB3, 0xC2, 0x9C, 0x85, 0x9C, 0x52, 0x87, 0x1D,  // .....R..
                            /* 0880 */  0xC5, 0xD4, 0x12, 0x29, 0x0F, 0x1F, 0xF3, 0x0F,  // ...)....
                            /* 0888 */  0x6F, 0xB2, 0xAC, 0x78, 0x8E, 0xBB, 0x08, 0xD9,  // o..x....
                            /* 0890 */  0x51, 0xF2, 0x5B, 0x81, 0xB0, 0xB1, 0x5F, 0x45,  // Q.[..._E
                            /* 0898 */  0x28, 0xB1, 0xE9, 0xFC, 0xA2, 0x95, 0xD9, 0x36,  // (......6
                            /* 08A0 */  0xAB, 0x6A, 0x04, 0xFE, 0x28, 0x80, 0xEC, 0xFD,  // .j..(...
                            /* 08A8 */  0xDC, 0x51, 0x12, 0x52, 0x9E, 0x95, 0xDC, 0xA6,  // .Q.R....
                            /* 08B0 */  0x2D, 0x5F, 0x66, 0xF1, 0x2F, 0x23, 0x26, 0x0B,  // -_f./#&.
                            /* 08B8 */  0x24, 0x73, 0xFA, 0x7A, 0xA4, 0x13, 0x05, 0xCC,  // $s.z....
                            /* 08C0 */  0xAE, 0xE1, 0x07, 0xF3, 0x21, 0x50, 0x62, 0x37,  // ....!Pb7
                            /* 08C8 */  0x15, 0xE7, 0xE9, 0x28, 0xC2, 0x93, 0x6E, 0x2D,  // ...(..n-
                            /* 08D0 */  0x6F, 0x67, 0x60, 0xDB, 0x5D, 0x74, 0x36, 0x38,  // og`.]t68
                            /* 08D8 */  0x11, 0x84, 0x5B, 0x6C, 0x1F, 0x0F, 0x66, 0x87,  // ..[l..f.
                            /* 08E0 */  0xA0, 0xF7, 0x82, 0xC9, 0x75, 0x57, 0x8F, 0x52,  // ....uW.R
                            /* 08E8 */  0xDB, 0xEB, 0x93, 0x8F, 0xE6, 0xE7, 0xB9, 0x0A,  // ........
                            /* 08F0 */  0xEF, 0x8F, 0x14, 0x4B, 0x3E, 0x67, 0x1E, 0xD8,  // ...K>g..
                            /* 08F8 */  0xB7, 0x63, 0xA1, 0x84, 0x6F, 0x08, 0x01, 0x55,  // .c..o..U
                            /* 0900 */  0xD2, 0x49, 0x89, 0x0E, 0xDA, 0x95, 0x92, 0x23,  // .I.....#
                            /* 0908 */  0x63, 0xCE, 0xC1, 0x7E, 0x0B, 0x2B, 0x4A, 0x66,  // c..~.+Jf
                            /* 0910 */  0x9F, 0x50, 0x06, 0x96, 0x47, 0x2A, 0x19, 0xF7,  // .P..G*..
                            /* 0918 */  0xAC, 0x97, 0xE1, 0x1A, 0x77, 0x0E, 0x1F, 0xD0,  // ....w...
                            /* 0920 */  0x2D, 0xC2, 0x4D, 0x22, 0x73, 0x95, 0xD5, 0x71,  // -.M"s..q
                            /* 0928 */  0xC4, 0x67, 0xF0, 0xC7, 0x18, 0x58, 0x24, 0x1D,  // .g...X$.
                            /* 0930 */  0x5E, 0x6D, 0x68, 0xAA, 0x0F, 0x1E, 0x9A, 0x6C,  // ^mh....l
                            /* 0938 */  0xC3, 0xC6, 0xE7, 0xE7, 0xBD, 0x6F, 0x23, 0x35,  // .....o#5
                            /* 0940 */  0xD5, 0xA7, 0x7B, 0xA3, 0x43, 0xBF, 0xF2, 0x1C,  // ..{.C...
                            /* 0948 */  0x63, 0xDA, 0x87, 0x4D, 0x90, 0x5D, 0x1F, 0x3C,  // c..M.].<
                            /* 0950 */  0x4D, 0xF4, 0xAB, 0x3E, 0x1C, 0xE2, 0x89, 0xA8,  // M..>....
                            /* 0958 */  0xBB, 0xB9, 0xE7, 0x3B, 0xE0, 0x8E, 0x9B, 0x52,  // ...;...R
                            /* 0960 */  0x10, 0x51, 0xAF, 0x6F, 0x91, 0x50, 0xCF, 0x56,  // .Q.o.P.V
                            /* 0968 */  0xF2, 0xEB, 0xE2, 0x73, 0x41, 0xC6, 0x15, 0xC3,  // ...sA...
                            /* 0970 */  0x17, 0xB9, 0x04, 0x69, 0xAE, 0xB2, 0x4E, 0xAF,  // ...i..N.
                            /* 0978 */  0x80, 0x40, 0xF4, 0x08, 0x47, 0x3E, 0x47, 0xEC,  // .@..G>G.
                            /* 0980 */  0xE5, 0x35, 0xEB, 0x81, 0xA6, 0xCA, 0x08, 0xC1,  // .5......
                            /* 0988 */  0x70, 0x43, 0xAF, 0x2D, 0x2D, 0x4A, 0x03, 0x71,  // pC.--J.q
                            /* 0990 */  0x0C, 0xC4, 0x94, 0xE5, 0x05, 0x76, 0x0B, 0x5F,  // .....v._
                            /* 0998 */  0x36, 0xBD, 0xE9, 0x3D, 0x65, 0x06, 0x30, 0x13,  // 6..=e.0.
                            /* 09A0 */  0x0C, 0x32, 0xC6, 0x84, 0x32, 0xA6, 0xFB, 0xFC,  // .2..2...
                            /* 09A8 */  0x7D, 0x38, 0x6B, 0x63, 0x81, 0xE3, 0x71, 0xBD,  // }8kc..q.
                            /* 09B0 */  0x41, 0x0A, 0x50, 0x65, 0xF4, 0xCA, 0x7D, 0xD7,  // A.Pe..}.
                            /* 09B8 */  0xE2, 0xC5, 0x3F, 0x58, 0xA0, 0x03, 0x75, 0x8C,  // ..?X..u.
                            /* 09C0 */  0xBE, 0x89, 0xF5, 0x33, 0x1E, 0x91, 0xAD, 0xC2,  // ...3....
                            /* 09C8 */  0x6A, 0x47, 0xF7, 0xBC, 0xB3, 0x0A, 0x05, 0xC3,  // jG......
                            /* 09D0 */  0x03, 0xA3, 0x00                                 // ...
                        }
                    })
                }
                Default
                {
                    Return (Package (0x01)
                    {
                        Buffer (0x09D2)
                        {
                            /* 0000 */  0xE5, 0x1F, 0x94, 0x00, 0x00, 0x00, 0x00, 0x02,  // ........
                            /* 0008 */  0x00, 0x00, 0x00, 0x40, 0x67, 0x64, 0x64, 0x76,  // ...@gddv
                            /* 0010 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 0018 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 0020 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 0028 */  0x00, 0x00, 0x00, 0x00, 0x4F, 0x6C, 0x61, 0x66,  // ....Olaf
                            /* 0030 */  0x31, 0x34, 0x5F, 0x32, 0x34, 0x30, 0x34, 0x30,  // 14_24040
                            /* 0038 */  0x31, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // 1.......
                            /* 0040 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 0048 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 0050 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 0058 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 0060 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 0068 */  0x00, 0x00, 0x00, 0x00, 0x84, 0x3F, 0x2C, 0x14,  // .....?,.
                            /* 0070 */  0xB5, 0x5D, 0xDB, 0x8F, 0x3D, 0x59, 0xDD, 0x15,  // .]..=Y..
                            /* 0078 */  0x21, 0xE9, 0x63, 0x7E, 0x33, 0x60, 0x83, 0x2F,  // !.c~3`./
                            /* 0080 */  0x4E, 0xC1, 0xFA, 0xFA, 0x74, 0x64, 0x1A, 0x4F,  // N...td.O
                            /* 0088 */  0x01, 0x9C, 0x81, 0x84, 0x3E, 0x09, 0x00, 0x00,  // ....>...
                            /* 0090 */  0x52, 0x45, 0x50, 0x4F, 0x5D, 0x00, 0x00, 0x00,  // REPO]...
                            /* 0098 */  0x01, 0xBC, 0xBB, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 00A0 */  0x00, 0x00, 0x72, 0x87, 0xCD, 0xFF, 0x6D, 0x24,  // ..r...m$
                            /* 00A8 */  0x47, 0xDB, 0x3D, 0x24, 0x92, 0xB4, 0x16, 0x6F,  // G.=$...o
                            /* 00B0 */  0x45, 0xD8, 0xC3, 0xF5, 0x66, 0x14, 0x9F, 0x22,  // E...f.."
                            /* 00B8 */  0xD7, 0xF7, 0xDE, 0x67, 0x90, 0x9A, 0xA2, 0x0D,  // ...g....
                            /* 00C0 */  0x39, 0x25, 0xAD, 0xC3, 0x1A, 0xAD, 0x52, 0x0B,  // 9%....R.
                            /* 00C8 */  0x75, 0x38, 0xE1, 0xA4, 0x14, 0x44, 0xF2, 0x5E,  // u8...D.^
                            /* 00D0 */  0xEB, 0x4A, 0x26, 0xD1, 0x3A, 0xDC, 0x92, 0x64,  // .J&.:..d
                            /* 00D8 */  0x0E, 0xD1, 0x63, 0xD9, 0x5A, 0x30, 0x37, 0xCB,  // ..c.Z07.
                            /* 00E0 */  0xD3, 0x63, 0xBC, 0xA4, 0xA3, 0x03, 0x51, 0xE3,  // .c....Q.
                            /* 00E8 */  0xF3, 0xFE, 0xFD, 0xBD, 0x41, 0x17, 0x39, 0xA2,  // ....A.9.
                            /* 00F0 */  0xB3, 0x22, 0x6C, 0xC3, 0xCF, 0x8E, 0xDA, 0x88,  // ."l.....
                            /* 00F8 */  0x35, 0x48, 0xA1, 0x7D, 0x4C, 0x23, 0x1B, 0x4C,  // 5H.}L#.L
                            /* 0100 */  0xEA, 0x81, 0x07, 0xCE, 0x94, 0xF1, 0xF9, 0xAB,  // ........
                            /* 0108 */  0xD0, 0x6D, 0xBC, 0x59, 0x21, 0x59, 0xDE, 0xB5,  // .m.Y!Y..
                            /* 0110 */  0xFD, 0xEE, 0x95, 0x1D, 0x1A, 0xF7, 0xFB, 0x30,  // .......0
                            /* 0118 */  0x36, 0xC4, 0x7C, 0x58, 0xD3, 0xAE, 0xD5, 0xA5,  // 6.|X....
                            /* 0120 */  0x02, 0xCC, 0xCA, 0x4D, 0x2F, 0x8D, 0xB3, 0xF6,  // ...M/...
                            /* 0128 */  0xF1, 0x4F, 0x7C, 0xE3, 0x70, 0xFD, 0x08, 0xC1,  // .O|.p...
                            /* 0130 */  0xCB, 0x33, 0xBF, 0x04, 0x8A, 0x62, 0xCF, 0x81,  // .3...b..
                            /* 0138 */  0xCD, 0x16, 0xB9, 0xAF, 0x9B, 0x8C, 0x74, 0xC5,  // ......t.
                            /* 0140 */  0xC4, 0x8D, 0x08, 0x3B, 0x1C, 0x5D, 0xD5, 0x04,  // ...;.]..
                            /* 0148 */  0x91, 0xF8, 0x1F, 0xB9, 0x26, 0xC8, 0x17, 0x68,  // ....&..h
                            /* 0150 */  0x4C, 0x9E, 0xFC, 0xDD, 0xF2, 0x58, 0xAF, 0xE7,  // L....X..
                            /* 0158 */  0x56, 0x5C, 0xF4, 0x68, 0x88, 0x65, 0x6D, 0xA4,  // V\.h.em.
                            /* 0160 */  0x01, 0xC6, 0x13, 0x69, 0xD8, 0xE2, 0xF7, 0x9B,  // ...i....
                            /* 0168 */  0x08, 0x9C, 0x14, 0x60, 0x6F, 0xDB, 0x6B, 0x1F,  // ...`o.k.
                            /* 0170 */  0xF7, 0x50, 0xB8, 0x49, 0xAB, 0x1B, 0xFC, 0x36,  // .P.I...6
                            /* 0178 */  0xAA, 0x71, 0x86, 0xAE, 0x44, 0x6D, 0x29, 0xB5,  // .q..Dm).
                            /* 0180 */  0x21, 0xC0, 0x23, 0x3D, 0x75, 0x34, 0x46, 0xAA,  // !.#=u4F.
                            /* 0188 */  0x01, 0x4D, 0xCF, 0x36, 0x27, 0xCC, 0xCB, 0x2F,  // .M.6'../
                            /* 0190 */  0xF5, 0x79, 0xA3, 0xF4, 0xA7, 0x79, 0xBE, 0xF3,  // .y...y..
                            /* 0198 */  0x00, 0xDA, 0x99, 0xFB, 0x94, 0x55, 0x82, 0xBA,  // .....U..
                            /* 01A0 */  0x32, 0x18, 0xB5, 0x1F, 0x54, 0xB2, 0x80, 0x37,  // 2...T..7
                            /* 01A8 */  0x0C, 0xCD, 0x7F, 0x27, 0x93, 0x8A, 0xA8, 0xAC,  // ...'....
                            /* 01B0 */  0x7D, 0x7C, 0x02, 0x2D, 0x58, 0xF5, 0xC4, 0x77,  // }|.-X..w
                            /* 01B8 */  0xBA, 0x53, 0x1D, 0x98, 0x89, 0xC1, 0x9A, 0xDE,  // .S......
                            /* 01C0 */  0xDA, 0x9B, 0x41, 0x5A, 0xA0, 0x5F, 0xD1, 0xB3,  // ..AZ._..
                            /* 01C8 */  0xCD, 0x42, 0x03, 0xF3, 0x74, 0xA4, 0x31, 0x96,  // .B..t.1.
                            /* 01D0 */  0xAE, 0xC8, 0x67, 0x79, 0xBF, 0xBF, 0x5B, 0x7D,  // ..gy..[}
                            /* 01D8 */  0x55, 0xF5, 0x39, 0x8A, 0xE1, 0xDB, 0x4E, 0xA1,  // U.9...N.
                            /* 01E0 */  0x78, 0x8D, 0xF2, 0xE8, 0x16, 0x9C, 0x9E, 0x24,  // x......$
                            /* 01E8 */  0x75, 0xCA, 0xA6, 0x9C, 0x3F, 0x6F, 0x6E, 0xCC,  // u...?on.
                            /* 01F0 */  0x15, 0x20, 0xF4, 0x1A, 0xDD, 0x01, 0x72, 0xE9,  // . ....r.
                            /* 01F8 */  0x60, 0xC5, 0x79, 0x92, 0x4B, 0xD4, 0xD6, 0x21,  // `.y.K..!
                            /* 0200 */  0xB3, 0x72, 0xC7, 0x83, 0xE9, 0xED, 0x44, 0xF2,  // .r....D.
                            /* 0208 */  0x1A, 0x7C, 0xB9, 0x83, 0xD0, 0x55, 0x5A, 0xB8,  // .|...UZ.
                            /* 0210 */  0x08, 0x0F, 0x50, 0xED, 0xFE, 0x14, 0xCE, 0x6B,  // ..P....k
                            /* 0218 */  0x3C, 0x69, 0x53, 0x04, 0x7D, 0xEA, 0x32, 0xBE,  // <iS.}.2.
                            /* 0220 */  0xE8, 0xAE, 0xB2, 0xDD, 0x3F, 0x28, 0xC5, 0xA0,  // ....?(..
                            /* 0228 */  0xDE, 0x79, 0xA1, 0x99, 0x10, 0x18, 0x0F, 0x06,  // .y......
                            /* 0230 */  0x16, 0x97, 0x7E, 0xAB, 0xB8, 0x5A, 0x93, 0x94,  // ..~..Z..
                            /* 0238 */  0x4F, 0x64, 0xBD, 0xBF, 0x00, 0x7F, 0x16, 0xFC,  // Od......
                            /* 0240 */  0x8B, 0xA4, 0xF5, 0x8A, 0x1E, 0x01, 0x79, 0x59,  // ......yY
                            /* 0248 */  0x0C, 0x98, 0xE6, 0x5A, 0x37, 0xDD, 0xC0, 0x81,  // ...Z7...
                            /* 0250 */  0x78, 0x42, 0xF7, 0xD8, 0xF0, 0xFB, 0xB5, 0xCF,  // xB......
                            /* 0258 */  0xCE, 0xCD, 0x16, 0xF4, 0x61, 0x33, 0xD5, 0x82,  // ....a3..
                            /* 0260 */  0x9F, 0xA5, 0x6B, 0x7C, 0x45, 0x4E, 0x7B, 0x54,  // ..k|EN{T
                            /* 0268 */  0x7A, 0x91, 0x27, 0x1F, 0x44, 0x04, 0x29, 0x58,  // z.'.D.)X
                            /* 0270 */  0xB7, 0xD3, 0x9C, 0x75, 0x47, 0xA9, 0xA3, 0xA6,  // ...uG...
                            /* 0278 */  0x36, 0xC5, 0xCA, 0x5B, 0xD0, 0x23, 0xDA, 0xCC,  // 6..[.#..
                            /* 0280 */  0x61, 0x9D, 0x28, 0x2B, 0x73, 0x09, 0xBD, 0x53,  // a.(+s..S
                            /* 0288 */  0x36, 0xEC, 0x62, 0x9E, 0x6F, 0xE0, 0x95, 0x95,  // 6.b.o...
                            /* 0290 */  0xDD, 0x6D, 0x14, 0xBF, 0x1D, 0x12, 0x2F, 0x24,  // .m..../$
                            /* 0298 */  0x60, 0xF0, 0x44, 0xC6, 0xEB, 0xFE, 0x9F, 0x8C,  // `.D.....
                            /* 02A0 */  0xAD, 0xEF, 0x3D, 0xAE, 0x6B, 0x38, 0x23, 0xC5,  // ..=.k8#.
                            /* 02A8 */  0x06, 0x60, 0x04, 0x85, 0x1A, 0xA4, 0x82, 0x1F,  // .`......
                            /* 02B0 */  0x4B, 0x33, 0x32, 0x68, 0x91, 0x88, 0xB5, 0xF0,  // K32h....
                            /* 02B8 */  0x61, 0x86, 0x7F, 0x8E, 0xEF, 0xAE, 0xDB, 0xBB,  // a.......
                            /* 02C0 */  0x01, 0x2E, 0x54, 0xAF, 0xB5, 0x62, 0xFD, 0x73,  // ..T..b.s
                            /* 02C8 */  0x7F, 0x83, 0xFD, 0xCA, 0x77, 0xD5, 0x51, 0xB1,  // ....w.Q.
                            /* 02D0 */  0xBE, 0x17, 0x59, 0xE2, 0x4E, 0x6A, 0x73, 0x17,  // ..Y.Njs.
                            /* 02D8 */  0x44, 0xD0, 0xB9, 0x39, 0xD9, 0xE8, 0xB2, 0x15,  // D..9....
                            /* 02E0 */  0x5E, 0xA2, 0x56, 0x84, 0xAE, 0x09, 0xF0, 0xFE,  // ^.V.....
                            /* 02E8 */  0x45, 0x01, 0x10, 0xCB, 0x8D, 0x13, 0x8D, 0x54,  // E......T
                            /* 02F0 */  0x21, 0xEE, 0x64, 0x91, 0x0A, 0xA4, 0x95, 0x5F,  // !.d...._
                            /* 02F8 */  0xC5, 0x8D, 0x78, 0x08, 0x6D, 0x90, 0x1D, 0x9F,  // ..x.m...
                            /* 0300 */  0xBC, 0xDA, 0x71, 0x5F, 0x30, 0x28, 0x31, 0xFA,  // ..q_0(1.
                            /* 0308 */  0x07, 0xC6, 0x3A, 0x48, 0xA1, 0xD4, 0x0B, 0xE6,  // ..:H....
                            /* 0310 */  0x61, 0x57, 0xAF, 0xD1, 0xD9, 0xE5, 0x0A, 0xBE,  // aW......
                            /* 0318 */  0xED, 0x1E, 0x64, 0xEB, 0xC0, 0x47, 0x3F, 0xF7,  // ..d..G?.
                            /* 0320 */  0x02, 0xF7, 0xFD, 0xBE, 0x4D, 0x78, 0x84, 0xCC,  // ....Mx..
                            /* 0328 */  0xA2, 0x67, 0xE3, 0xCC, 0x0A, 0xB0, 0x4E, 0x41,  // .g....NA
                            /* 0330 */  0x42, 0xB3, 0x38, 0x59, 0x5E, 0xC1, 0xFE, 0x50,  // B.8Y^..P
                            /* 0338 */  0x93, 0xE6, 0x25, 0x38, 0xB4, 0x64, 0x4D, 0x6F,  // ..%8.dMo
                            /* 0340 */  0xEF, 0x4E, 0x68, 0x28, 0xA6, 0x2D, 0x59, 0x6A,  // .Nh(.-Yj
                            /* 0348 */  0x45, 0x20, 0x92, 0xAA, 0x6B, 0xE0, 0xF3, 0xE1,  // E ..k...
                            /* 0350 */  0xA9, 0x04, 0xFD, 0xF7, 0x66, 0xD3, 0x6C, 0x94,  // ....f.l.
                            /* 0358 */  0x39, 0xC3, 0x28, 0x68, 0x75, 0x94, 0x6B, 0x8C,  // 9.(hu.k.
                            /* 0360 */  0xFA, 0x6D, 0xC3, 0x81, 0x1B, 0xC4, 0xCA, 0xFD,  // .m......
                            /* 0368 */  0x14, 0xFD, 0x65, 0x14, 0x31, 0x68, 0x5E, 0xEC,  // ..e.1h^.
                            /* 0370 */  0x66, 0x94, 0xCC, 0x00, 0x93, 0xE5, 0x44, 0x61,  // f.....Da
                            /* 0378 */  0x53, 0x21, 0xD2, 0xD5, 0xE5, 0x1F, 0x57, 0xE4,  // S!....W.
                            /* 0380 */  0x39, 0x25, 0xF8, 0xA6, 0xD5, 0x79, 0x12, 0x3E,  // 9%...y.>
                            /* 0388 */  0x9C, 0x4D, 0x92, 0xCC, 0x13, 0x39, 0x34, 0x11,  // .M...94.
                            /* 0390 */  0x88, 0x1D, 0xC4, 0x4D, 0xCA, 0x55, 0x22, 0x2E,  // ...M.U".
                            /* 0398 */  0xC2, 0x48, 0x75, 0x06, 0xCF, 0xCB, 0x2B, 0xE9,  // .Hu...+.
                            /* 03A0 */  0x05, 0x30, 0xF9, 0xF1, 0x6B, 0xE9, 0x93, 0x58,  // .0..k..X
                            /* 03A8 */  0x32, 0xD6, 0x80, 0xFD, 0xA4, 0xC5, 0xD5, 0x6C,  // 2......l
                            /* 03B0 */  0x5F, 0x20, 0x74, 0x43, 0xD4, 0x26, 0xD6, 0xD1,  // _ tC.&..
                            /* 03B8 */  0xD0, 0x23, 0xA5, 0x4F, 0x4D, 0x8A, 0xCD, 0xA2,  // .#.OM...
                            /* 03C0 */  0x36, 0x50, 0xC0, 0xE2, 0x18, 0xD9, 0x9C, 0xB7,  // 6P......
                            /* 03C8 */  0x6D, 0x8C, 0x7A, 0x3A, 0x95, 0xB1, 0xCF, 0x98,  // m.z:....
                            /* 03D0 */  0x87, 0x80, 0x77, 0xD7, 0xA4, 0x10, 0xE4, 0xA4,  // ..w.....
                            /* 03D8 */  0xBE, 0xC7, 0x51, 0xA4, 0x15, 0x30, 0x39, 0x28,  // ..Q..09(
                            /* 03E0 */  0xDE, 0x91, 0x79, 0x10, 0x0D, 0x99, 0x4A, 0xF4,  // ..y...J.
                            /* 03E8 */  0xAE, 0x97, 0x5D, 0xDA, 0xC1, 0x56, 0x9F, 0xC6,  // ..]..V..
                            /* 03F0 */  0x17, 0xA4, 0x5C, 0x9B, 0x27, 0xFB, 0xBD, 0xC5,  // ..\.'...
                            /* 03F8 */  0xF7, 0x38, 0xFF, 0x19, 0x52, 0x3E, 0xE3, 0xDA,  // .8..R>..
                            /* 0400 */  0xF2, 0xC8, 0x02, 0xB7, 0x66, 0x6B, 0xCE, 0xF4,  // ....fk..
                            /* 0408 */  0xFE, 0xE5, 0x13, 0xC0, 0x83, 0x41, 0x05, 0x1B,  // .....A..
                            /* 0410 */  0x71, 0xD7, 0x11, 0x5C, 0x73, 0xAD, 0x69, 0x93,  // q..\s.i.
                            /* 0418 */  0x6D, 0xB9, 0xA6, 0x09, 0x6A, 0x3E, 0x5E, 0x41,  // m...j>^A
                            /* 0420 */  0x83, 0xA8, 0x85, 0x0A, 0xD5, 0x92, 0xD3, 0x69,  // .......i
                            /* 0428 */  0x11, 0x4E, 0x48, 0xF3, 0x70, 0x8D, 0x91, 0xAB,  // .NH.p...
                            /* 0430 */  0x5C, 0x26, 0x15, 0x61, 0xE0, 0x0D, 0x84, 0x7E,  // \&.a...~
                            /* 0438 */  0xD9, 0x17, 0xC4, 0x26, 0x96, 0xD5, 0x8D, 0x75,  // ...&...u
                            /* 0440 */  0x8C, 0x54, 0x65, 0xD5, 0xEE, 0x36, 0x1A, 0x9B,  // .Te..6..
                            /* 0448 */  0x92, 0xFA, 0xAA, 0xAB, 0x69, 0xA5, 0x7E, 0x06,  // ....i.~.
                            /* 0450 */  0x67, 0xA3, 0x53, 0xC3, 0x4D, 0x15, 0x91, 0xBF,  // g.S.M...
                            /* 0458 */  0xF9, 0xD8, 0x41, 0x8A, 0xB3, 0x37, 0x2F, 0x22,  // ..A..7/"
                            /* 0460 */  0xC6, 0x74, 0x3D, 0x0A, 0xE5, 0xF4, 0xDB, 0xF0,  // .t=.....
                            /* 0468 */  0x3F, 0xC2, 0x8F, 0x64, 0xEA, 0xC9, 0x74, 0x61,  // ?..d..ta
                            /* 0470 */  0xD8, 0x51, 0x4F, 0x63, 0x5D, 0x22, 0xA9, 0x44,  // .QOc]".D
                            /* 0478 */  0x05, 0x53, 0xDE, 0x72, 0x62, 0x29, 0x4E, 0xED,  // .S.rb)N.
                            /* 0480 */  0xB8, 0x32, 0xDE, 0xFF, 0x05, 0x78, 0xBD, 0x1A,  // .2...x..
                            /* 0488 */  0xA9, 0x55, 0x33, 0x0A, 0x23, 0xA8, 0x10, 0x50,  // .U3.#..P
                            /* 0490 */  0x85, 0x87, 0xE5, 0x99, 0xFD, 0xCD, 0x9A, 0x2A,  // .......*
                            /* 0498 */  0x05, 0x1E, 0x68, 0xE8, 0x31, 0x99, 0x3D, 0x6A,  // ..h.1.=j
                            /* 04A0 */  0x26, 0xB9, 0xD7, 0x10, 0xE1, 0xDA, 0x17, 0x88,  // &.......
                            /* 04A8 */  0xA1, 0xF5, 0xC6, 0x4C, 0x08, 0xD3, 0x4F, 0x18,  // ...L..O.
                            /* 04B0 */  0x1C, 0x4C, 0x1E, 0x45, 0x6D, 0x1D, 0xFA, 0xAB,  // .L.Em...
                            /* 04B8 */  0xA1, 0xB1, 0xFE, 0x7E, 0xF7, 0x19, 0x6D, 0x95,  // ...~..m.
                            /* 04C0 */  0x74, 0x1E, 0x86, 0x57, 0x36, 0x75, 0x1D, 0x81,  // t..W6u..
                            /* 04C8 */  0xA3, 0x41, 0x14, 0x13, 0xDA, 0x36, 0x83, 0x29,  // .A...6.)
                            /* 04D0 */  0x21, 0xAE, 0x7D, 0x47, 0xDF, 0x5C, 0x8B, 0x97,  // !.}G.\..
                            /* 04D8 */  0xB9, 0xC9, 0xA0, 0xDB, 0xE3, 0xA3, 0x21, 0x24,  // ......!$
                            /* 04E0 */  0x0E, 0x58, 0xAB, 0xCD, 0xFE, 0xD9, 0x61, 0x03,  // .X....a.
                            /* 04E8 */  0xEE, 0x48, 0xDA, 0x97, 0xB6, 0xF7, 0x05, 0x2C,  // .H.....,
                            /* 04F0 */  0x1F, 0x4A, 0x55, 0x94, 0xB9, 0xBF, 0x90, 0x66,  // .JU....f
                            /* 04F8 */  0x07, 0x62, 0xB7, 0xD5, 0x9A, 0xCE, 0x0B, 0x93,  // .b......
                            /* 0500 */  0x90, 0x35, 0x5D, 0xF6, 0xB5, 0xDC, 0x25, 0x54,  // .5]...%T
                            /* 0508 */  0x93, 0x45, 0x01, 0xFE, 0xFA, 0x72, 0x62, 0x93,  // .E...rb.
                            /* 0510 */  0x0B, 0xB7, 0xEF, 0xF9, 0x21, 0xF1, 0x85, 0x0A,  // ....!...
                            /* 0518 */  0xCA, 0xA0, 0xFF, 0xB7, 0x0F, 0xE7, 0x4F, 0x8A,  // ......O.
                            /* 0520 */  0x90, 0x7D, 0xF8, 0xD0, 0xC7, 0x60, 0x68, 0x8B,  // .}...`h.
                            /* 0528 */  0x03, 0xA6, 0x34, 0xDF, 0xF9, 0x24, 0xA9, 0x44,  // ..4..$.D
                            /* 0530 */  0xD7, 0x71, 0xB6, 0x68, 0xC0, 0xDB, 0xFC, 0xE3,  // .q.h....
                            /* 0538 */  0x31, 0x01, 0x43, 0xF7, 0x51, 0x7A, 0x3D, 0x14,  // 1.C.Qz=.
                            /* 0540 */  0xE8, 0x4A, 0xD1, 0x87, 0x7B, 0x5C, 0x5F, 0xC6,  // .J..{\_.
                            /* 0548 */  0x7D, 0x4E, 0x96, 0x23, 0x09, 0x80, 0x61, 0x58,  // }N.#..aX
                            /* 0550 */  0x11, 0xAC, 0xB1, 0x29, 0xF1, 0xCE, 0xA4, 0xF8,  // ...)....
                            /* 0558 */  0xC6, 0x1A, 0xC8, 0x2B, 0xE4, 0x67, 0xC7, 0x69,  // ...+.g.i
                            /* 0560 */  0x63, 0x21, 0xD9, 0x15, 0x49, 0x63, 0xD3, 0xB9,  // c!..Ic..
                            /* 0568 */  0xFB, 0x99, 0x1E, 0x59, 0x37, 0xE7, 0x3B, 0xF3,  // ...Y7.;.
                            /* 0570 */  0x54, 0x46, 0xCB, 0x88, 0xFE, 0x4C, 0xF4, 0x07,  // TF...L..
                            /* 0578 */  0xB6, 0xC1, 0xCF, 0xD2, 0x5A, 0x5C, 0x9B, 0x74,  // ....Z\.t
                            /* 0580 */  0xF6, 0xA0, 0xF7, 0xC5, 0x1C, 0x2F, 0x62, 0x81,  // ...../b.
                            /* 0588 */  0xA3, 0x9B, 0x11, 0x33, 0xA9, 0x12, 0x74, 0x1A,  // ...3..t.
                            /* 0590 */  0x29, 0x3D, 0x7B, 0x6A, 0xC9, 0x93, 0x67, 0xE1,  // )={j..g.
                            /* 0598 */  0x36, 0x4D, 0x60, 0xA2, 0x46, 0x46, 0x0D, 0xB0,  // 6M`.FF..
                            /* 05A0 */  0x51, 0x4C, 0x14, 0x19, 0x7D, 0x15, 0x8D, 0x3B,  // QL..}..;
                            /* 05A8 */  0x7B, 0x7A, 0x3F, 0xEC, 0x60, 0x66, 0x13, 0x80,  // {z?.`f..
                            /* 05B0 */  0xDF, 0x53, 0xAE, 0x24, 0x98, 0x18, 0x4C, 0xDF,  // .S.$..L.
                            /* 05B8 */  0x42, 0xB9, 0x06, 0x3B, 0x29, 0x24, 0xC2, 0x52,  // B..;)$.R
                            /* 05C0 */  0x1F, 0x9F, 0x53, 0x0A, 0x66, 0x0E, 0x88, 0x5F,  // ..S.f.._
                            /* 05C8 */  0x62, 0xF0, 0x90, 0x79, 0x63, 0x71, 0xA5, 0xAD,  // b..ycq..
                            /* 05D0 */  0xD9, 0x52, 0x3B, 0xFA, 0x6B, 0xCA, 0x54, 0xD8,  // .R;.k.T.
                            /* 05D8 */  0x2F, 0xDD, 0xF1, 0x17, 0xC0, 0xF6, 0x5D, 0xD4,  // /.....].
                            /* 05E0 */  0x75, 0x20, 0xD3, 0x72, 0x6C, 0x41, 0x72, 0x13,  // u .rlAr.
                            /* 05E8 */  0xC2, 0x88, 0x9F, 0xF2, 0xEE, 0xC3, 0x2B, 0xE5,  // ......+.
                            /* 05F0 */  0xC4, 0xA1, 0x3A, 0xC9, 0xB8, 0xBA, 0x7E, 0xF3,  // ..:...~.
                            /* 05F8 */  0xA3, 0x45, 0x01, 0x0C, 0xCF, 0x78, 0xD6, 0xCB,  // .E...x..
                            /* 0600 */  0x87, 0x47, 0xEE, 0xF2, 0x00, 0x02, 0x6A, 0xDB,  // .G....j.
                            /* 0608 */  0xCB, 0xDC, 0xD9, 0xB7, 0x2E, 0x62, 0x35, 0xC3,  // .....b5.
                            /* 0610 */  0x09, 0x7F, 0xD8, 0x2B, 0xF7, 0x07, 0x37, 0x7D,  // ...+..7}
                            /* 0618 */  0x95, 0x59, 0xF4, 0x56, 0x74, 0x2F, 0x5F, 0x45,  // .Y.Vt/_E
                            /* 0620 */  0xD5, 0x84, 0x4F, 0xB6, 0x43, 0x69, 0xB9, 0x5C,  // ..O.Ci.\
                            /* 0628 */  0x79, 0x13, 0xAC, 0xB5, 0x62, 0x00, 0xBE, 0x25,  // y...b..%
                            /* 0630 */  0x4B, 0x51, 0x88, 0xE6, 0x0A, 0x43, 0xB9, 0x9D,  // KQ...C..
                            /* 0638 */  0xAE, 0x5C, 0x11, 0x44, 0xBC, 0x16, 0x3C, 0x83,  // .\.D..<.
                            /* 0640 */  0x46, 0x2C, 0x28, 0xF3, 0xF1, 0x47, 0x61, 0x22,  // F,(..Ga"
                            /* 0648 */  0x07, 0x19, 0xF7, 0x43, 0xFF, 0x31, 0xB3, 0xC0,  // ...C.1..
                            /* 0650 */  0x74, 0x3B, 0x09, 0x09, 0xA7, 0xCF, 0x66, 0x63,  // t;....fc
                            /* 0658 */  0xB2, 0xC2, 0x9E, 0xA0, 0x66, 0xDE, 0xA4, 0xC0,  // ....f...
                            /* 0660 */  0x26, 0x9B, 0xEE, 0x4D, 0xF3, 0x31, 0x9A, 0x77,  // &..M.1.w
                            /* 0668 */  0xAE, 0x12, 0xFC, 0x27, 0xBE, 0x2B, 0x72, 0x02,  // ...'.+r.
                            /* 0670 */  0x1C, 0x3D, 0xCE, 0xBC, 0x5F, 0x34, 0x26, 0x4D,  // .=.._4&M
                            /* 0678 */  0x6A, 0xC0, 0xAF, 0xB8, 0x8D, 0x73, 0x0F, 0xAA,  // j....s..
                            /* 0680 */  0xCE, 0x70, 0xB9, 0x2A, 0xA2, 0x72, 0x19, 0x8C,  // .p.*.r..
                            /* 0688 */  0x6F, 0x37, 0x29, 0xD8, 0x54, 0xD6, 0x20, 0xCC,  // o7).T. .
                            /* 0690 */  0x70, 0x74, 0x37, 0x25, 0x2A, 0x50, 0xC9, 0x92,  // pt7%*P..
                            /* 0698 */  0x23, 0x63, 0x16, 0x51, 0xA4, 0x71, 0xEF, 0xD1,  // #c.Q.q..
                            /* 06A0 */  0xED, 0xB4, 0x33, 0x96, 0x2C, 0xE3, 0x4B, 0x56,  // ..3.,.KV
                            /* 06A8 */  0xAC, 0xDE, 0xC2, 0x4B, 0x29, 0x79, 0x5C, 0x43,  // ...K)y\C
                            /* 06B0 */  0x85, 0x36, 0x17, 0x7D, 0xCC, 0x4F, 0x1A, 0x72,  // .6.}.O.r
                            /* 06B8 */  0x3C, 0x57, 0xAF, 0x99, 0x41, 0xEC, 0x67, 0xB6,  // <W..A.g.
                            /* 06C0 */  0xC0, 0x7D, 0xF6, 0xEB, 0x5D, 0x60, 0xD8, 0x13,  // .}..]`..
                            /* 06C8 */  0xB1, 0x05, 0x25, 0xAD, 0x4A, 0xF5, 0xAE, 0x99,  // ..%.J...
                            /* 06D0 */  0xC6, 0x1D, 0x12, 0x52, 0xA3, 0x31, 0x7A, 0xD6,  // ...R.1z.
                            /* 06D8 */  0x80, 0x73, 0x81, 0xC8, 0x4C, 0x95, 0x7D, 0x3F,  // .s..L.}?
                            /* 06E0 */  0x51, 0x40, 0xB1, 0x0E, 0x13, 0x54, 0x4F, 0xDA,  // Q@...TO.
                            /* 06E8 */  0xFF, 0xA9, 0xC5, 0x0E, 0x4B, 0x24, 0xC2, 0x1D,  // ....K$..
                            /* 06F0 */  0x81, 0xE6, 0xE6, 0xED, 0xC3, 0x41, 0x91, 0x3A,  // .....A.:
                            /* 06F8 */  0x09, 0xB6, 0xAC, 0x5D, 0x31, 0x6A, 0xCA, 0x0D,  // ...]1j..
                            /* 0700 */  0x06, 0xAC, 0xC5, 0xDA, 0xFE, 0x5A, 0xB3, 0x82,  // .....Z..
                            /* 0708 */  0x3F, 0x65, 0x3A, 0xE6, 0xAB, 0x6A, 0xA6, 0x1F,  // ?e:..j..
                            /* 0710 */  0x91, 0x7A, 0xC3, 0x3E, 0x6D, 0x9A, 0xC8, 0x27,  // .z.>m..'
                            /* 0718 */  0x31, 0xE0, 0x39, 0x16, 0x88, 0xC9, 0x06, 0x6F,  // 1.9....o
                            /* 0720 */  0xC0, 0xA0, 0x76, 0xDE, 0xBE, 0x88, 0x1A, 0x46,  // ..v....F
                            /* 0728 */  0xAC, 0x75, 0x5D, 0xF7, 0x34, 0x93, 0xF7, 0x2A,  // .u].4..*
                            /* 0730 */  0x71, 0x18, 0x4F, 0x7E, 0x8D, 0xA7, 0x7B, 0xC7,  // q.O~..{.
                            /* 0738 */  0x98, 0x00, 0x7B, 0xCB, 0x1C, 0x2D, 0x28, 0x8A,  // ..{..-(.
                            /* 0740 */  0xC8, 0x86, 0x87, 0x72, 0x28, 0x19, 0xDB, 0xC7,  // ...r(...
                            /* 0748 */  0x25, 0x5D, 0xE4, 0x3D, 0x27, 0x4E, 0x7C, 0x8C,  // %].='N|.
                            /* 0750 */  0xB3, 0x19, 0x6C, 0x04, 0xCC, 0x5D, 0xF6, 0x34,  // ..l..].4
                            /* 0758 */  0x77, 0x9C, 0xF8, 0x3B, 0xD7, 0x4A, 0xE6, 0x09,  // w..;.J..
                            /* 0760 */  0x29, 0xAD, 0x0C, 0x0C, 0x39, 0x81, 0xDD, 0xA4,  // )...9...
                            /* 0768 */  0x10, 0x8F, 0x6A, 0x71, 0xB8, 0x3E, 0xC1, 0xBA,  // ..jq.>..
                            /* 0770 */  0x99, 0x0B, 0x6B, 0x70, 0x71, 0xCE, 0x69, 0xBE,  // ..kpq.i.
                            /* 0778 */  0x0C, 0xF4, 0x0D, 0xF3, 0x77, 0xF9, 0x0E, 0xA6,  // ....w...
                            /* 0780 */  0x03, 0x65, 0x5A, 0x99, 0x47, 0x15, 0xFD, 0xFA,  // .eZ.G...
                            /* 0788 */  0x11, 0x9A, 0x0E, 0x87, 0xA5, 0x11, 0xE0, 0x54,  // .......T
                            /* 0790 */  0xC7, 0x2B, 0x38, 0x6A, 0x93, 0xA5, 0x50, 0xA7,  // .+8j..P.
                            /* 0798 */  0x19, 0x57, 0x3D, 0x62, 0x55, 0xBE, 0x32, 0x1E,  // .W=bU.2.
                            /* 07A0 */  0x9D, 0xA6, 0x01, 0xBB, 0x98, 0xC7, 0xC0, 0x01,  // ........
                            /* 07A8 */  0xBA, 0x52, 0x25, 0xD7, 0x5B, 0xF2, 0x06, 0x91,  // .R%.[...
                            /* 07B0 */  0x28, 0xE7, 0x82, 0x60, 0xC8, 0x4A, 0xEC, 0x13,  // (..`.J..
                            /* 07B8 */  0x06, 0x49, 0xF0, 0x5A, 0x1F, 0x73, 0x5B, 0x12,  // .I.Z.s[.
                            /* 07C0 */  0xFA, 0x02, 0x2A, 0x16, 0x07, 0x84, 0x36, 0x9A,  // ..*...6.
                            /* 07C8 */  0x65, 0x9B, 0xEC, 0xE5, 0xE4, 0xCB, 0x5F, 0xE2,  // e....._.
                            /* 07D0 */  0x45, 0xB2, 0x46, 0xCA, 0xD2, 0x98, 0xBE, 0x1D,  // E.F.....
                            /* 07D8 */  0x09, 0x4C, 0xD1, 0xCE, 0x5D, 0x06, 0xFE, 0x6F,  // .L..]..o
                            /* 07E0 */  0x8C, 0x7E, 0x2B, 0x8A, 0xB4, 0xE7, 0x56, 0x59,  // .~+...VY
                            /* 07E8 */  0x42, 0x0D, 0x24, 0xF8, 0xBC, 0x17, 0xF8, 0xE1,  // B.$.....
                            /* 07F0 */  0x0B, 0xF3, 0x1F, 0xB1, 0x44, 0x2F, 0x6E, 0x1F,  // ....D/n.
                            /* 07F8 */  0x65, 0x28, 0x61, 0x9E, 0x1A, 0x3F, 0x61, 0xA6,  // e(a..?a.
                            /* 0800 */  0x52, 0x9E, 0x81, 0xD4, 0xEB, 0x9B, 0xB3, 0x87,  // R.......
                            /* 0808 */  0xB4, 0x69, 0xEA, 0xD7, 0xE3, 0x94, 0x13, 0x3B,  // .i.....;
                            /* 0810 */  0xD3, 0xE0, 0x0D, 0x39, 0x3A, 0xC6, 0x02, 0xFA,  // ...9:...
                            /* 0818 */  0x22, 0x73, 0xE3, 0xAD, 0xA5, 0x42, 0x91, 0xF0,  // "s...B..
                            /* 0820 */  0xA3, 0x15, 0x29, 0x86, 0x54, 0xFC, 0x8E, 0x16,  // ..).T...
                            /* 0828 */  0x2E, 0xA5, 0x4F, 0xE1, 0x8D, 0x56, 0x59, 0xCE,  // ..O..VY.
                            /* 0830 */  0x7D, 0x19, 0x6D, 0x67, 0x43, 0xE1, 0x96, 0xB2,  // }.mgC...
                            /* 0838 */  0x36, 0x12, 0xD8, 0xD6, 0xAA, 0xFA, 0xFD, 0x5F,  // 6......_
                            /* 0840 */  0x78, 0xE3, 0xED, 0x74, 0x14, 0x21, 0x80, 0xC1,  // x..t.!..
                            /* 0848 */  0xDF, 0x25, 0x04, 0xF5, 0xF7, 0xF6, 0x7E, 0x74,  // .%....~t
                            /* 0850 */  0xE9, 0x9F, 0x9D, 0x85, 0x1A, 0xD9, 0x78, 0x09,  // ......x.
                            /* 0858 */  0xC0, 0x8F, 0x4C, 0x41, 0x7D, 0xD4, 0x0B, 0x7D,  // ..LA}..}
                            /* 0860 */  0x1F, 0x3A, 0x0E, 0x5D, 0x98, 0xB4, 0x70, 0x03,  // .:.]..p.
                            /* 0868 */  0x9B, 0xCB, 0x04, 0x15, 0xC5, 0x4A, 0xDC, 0x7E,  // .....J.~
                            /* 0870 */  0x75, 0x4E, 0xB8, 0x64, 0xF6, 0xA2, 0x55, 0x4B,  // uN.d..UK
                            /* 0878 */  0xAF, 0x6D, 0xC0, 0xFD, 0x36, 0x96, 0x05, 0xD7,  // .m..6...
                            /* 0880 */  0xBD, 0x85, 0x9B, 0xBB, 0x71, 0x41, 0x02, 0x76,  // ....qA.v
                            /* 0888 */  0x62, 0x86, 0x05, 0x71, 0x2D, 0xCA, 0x74, 0x03,  // b..q-.t.
                            /* 0890 */  0xB2, 0xB3, 0x5C, 0xCB, 0x8D, 0x0D, 0xE7, 0x6D,  // ..\....m
                            /* 0898 */  0x8D, 0x5E, 0xB7, 0x29, 0xF6, 0x2A, 0x5D, 0xE8,  // .^.).*].
                            /* 08A0 */  0x58, 0xFD, 0xB6, 0x8E, 0xD6, 0xB2, 0x49, 0x64,  // X.....Id
                            /* 08A8 */  0xC6, 0x43, 0x8A, 0xF4, 0x3E, 0xFF, 0x5F, 0x4B,  // .C..>._K
                            /* 08B0 */  0x21, 0xB8, 0x2C, 0x74, 0xCC, 0x7E, 0x44, 0xF7,  // !.,t.~D.
                            /* 08B8 */  0x13, 0x4D, 0x93, 0xB1, 0x1E, 0xF7, 0x76, 0x67,  // .M....vg
                            /* 08C0 */  0xC7, 0xB6, 0x1B, 0x91, 0xAB, 0x23, 0x25, 0xC0,  // .....#%.
                            /* 08C8 */  0x3B, 0xB6, 0xBB, 0x4A, 0x2D, 0xD8, 0xDF, 0x14,  // ;..J-...
                            /* 08D0 */  0x34, 0x2C, 0xCB, 0xEA, 0x04, 0x0F, 0x3B, 0x74,  // 4,....;t
                            /* 08D8 */  0x0B, 0x70, 0x47, 0xEE, 0xAF, 0xF2, 0x10, 0x20,  // .pG.... 
                            /* 08E0 */  0xFC, 0x39, 0xA7, 0x98, 0xCD, 0x89, 0x34, 0xEC,  // .9....4.
                            /* 08E8 */  0x20, 0xDE, 0x94, 0x7C, 0x74, 0xE9, 0xCD, 0xE5,  //  ..|t...
                            /* 08F0 */  0x96, 0x68, 0xCC, 0x86, 0x7D, 0x6F, 0x30, 0x33,  // .h..}o03
                            /* 08F8 */  0x66, 0x1D, 0xA5, 0x27, 0x41, 0x1B, 0xCF, 0xBC,  // f..'A...
                            /* 0900 */  0xA3, 0xFE, 0xBD, 0x06, 0x0B, 0xAF, 0xB4, 0x45,  // .......E
                            /* 0908 */  0xA5, 0x88, 0x80, 0xA2, 0x3C, 0x23, 0xD6, 0xC2,  // ....<#..
                            /* 0910 */  0xE6, 0x12, 0xC3, 0x15, 0x06, 0x9F, 0xAE, 0x93,  // ........
                            /* 0918 */  0x5B, 0x22, 0xC8, 0xF6, 0x57, 0x9F, 0xD5, 0x54,  // ["..W..T
                            /* 0920 */  0xD6, 0x66, 0x1F, 0xD2, 0xDB, 0x59, 0x70, 0xF7,  // .f...Yp.
                            /* 0928 */  0xC3, 0x41, 0xE6, 0xA4, 0xAD, 0xFE, 0x74, 0x2D,  // .A....t-
                            /* 0930 */  0x1A, 0xFD, 0xBE, 0xB6, 0x8A, 0x88, 0x53, 0x4B,  // ......SK
                            /* 0938 */  0x0E, 0x57, 0xED, 0x5B, 0x27, 0xE2, 0x1A, 0x86,  // .W.['...
                            /* 0940 */  0x0F, 0x55, 0x6B, 0x10, 0x41, 0x1B, 0xF3, 0xEC,  // .Uk.A...
                            /* 0948 */  0x9D, 0x3D, 0x44, 0xE4, 0x03, 0x7C, 0x03, 0x74,  // .=D..|.t
                            /* 0950 */  0x4F, 0x91, 0x06, 0xB6, 0x3D, 0xD3, 0x0C, 0x50,  // O...=..P
                            /* 0958 */  0x5D, 0xD9, 0xAD, 0xF0, 0x8B, 0xFA, 0x40, 0x4D,  // ].....@M
                            /* 0960 */  0x68, 0x6F, 0x37, 0xDC, 0x31, 0x4B, 0x1B, 0x1B,  // ho7.1K..
                            /* 0968 */  0xD3, 0x87, 0x06, 0xE4, 0xFA, 0x37, 0xE8, 0x49,  // .....7.I
                            /* 0970 */  0x0D, 0x3C, 0x4A, 0x84, 0x57, 0xC4, 0xE2, 0x3E,  // .<J.W..>
                            /* 0978 */  0x56, 0xE0, 0xA4, 0xEC, 0x87, 0x34, 0x59, 0x97,  // V....4Y.
                            /* 0980 */  0x74, 0xA0, 0xCF, 0x0E, 0x91, 0x9F, 0x8E, 0xE2,  // t.......
                            /* 0988 */  0x38, 0x82, 0xF3, 0xDC, 0x4D, 0xF8, 0xA6, 0x81,  // 8...M...
                            /* 0990 */  0x02, 0x6F, 0x68, 0xE3, 0x62, 0x06, 0x0D, 0xDB,  // .oh.b...
                            /* 0998 */  0x77, 0xF7, 0xD8, 0xBC, 0xCB, 0x02, 0x38, 0x8A,  // w.....8.
                            /* 09A0 */  0xAC, 0x82, 0x62, 0x00, 0x9F, 0x97, 0x3A, 0x30,  // ..b...:0
                            /* 09A8 */  0x8A, 0xCE, 0xCE, 0xCD, 0x23, 0x38, 0xFE, 0x18,  // ....#8..
                            /* 09B0 */  0x72, 0x70, 0xFF, 0x00, 0xC8, 0x22, 0x21, 0x49,  // rp..."!I
                            /* 09B8 */  0x63, 0x3E, 0x01, 0x37, 0x10, 0x7E, 0xE2, 0x9B,  // c>.7.~..
                            /* 09C0 */  0x9D, 0xE9, 0x9B, 0x2C, 0xE0, 0x31, 0xB5, 0x41,  // ...,.1.A
                            /* 09C8 */  0xFA, 0x2A, 0xAE, 0xE6, 0xAB, 0x7A, 0xA7, 0x2D,  // .*...z.-
                            /* 09D0 */  0x1E, 0xF6                                       // ..
                        }
                    })
                }

            }
        }
    }

    Scope (\_SB.IETM)
    {
        Name (LPNV, Zero)
        Method (IMOK, 1, NotSerialized)
        {
            If (CondRefOf (\_SB.PC00.TM09))
            {
                \_SB.PC00.TM09 ()
            }

            If ((Arg0 == LPNV))
            {
                If ((\E7EC != One))
                {
                    DBRQ = Zero
                    Return (Arg0)
                }
                ElseIf ((\DBRQ == One))
                {
                    DBRQ = Zero
                }
                Else
                {
                    Return (Arg0)
                }
            }

            ToBuffer (Arg0, Local0)
            CreateField (Local0, 0x03, One, VCON)
            If ((ToInteger (VCON) == Zero))
            {
                PNVO (Arg0, LPNV)
            }
            Else
            {
                PNVN (Arg0, LPNV)
            }

            LPNV = Arg0
            Return (Arg0)
        }

        Method (PNVO, 2, Serialized)
        {
            ToBuffer (Arg0, Local0)
            ToBuffer (Arg1, Local1)
            ToBuffer (Zero, Local2)
            CreateField (Local0, Zero, 0x03, FANS)
            CreateField (Local0, 0x04, 0x06, NVGT)
            CreateField (Local0, 0x0A, 0x07, MAXG)
            CreateField (Local0, 0x11, 0x07, MING)
            CreateField (Local0, 0x18, One, NGM2)
            CreateField (Local0, 0x19, 0x03, PSPS)
            CreateField (Local0, 0x1C, 0x03, FTWO)
            CreateField (Local0, 0x1F, One, SFTY)
            CreateField (Local1, Zero, 0x03, LFAN)
            CreateField (Local1, 0x04, 0x06, LNVG)
            CreateField (Local1, 0x0A, 0x07, LMAX)
            CreateField (Local1, 0x11, 0x07, LMIN)
            CreateField (Local1, 0x18, One, LNGM)
            CreateField (Local1, 0x19, 0x03, LPSP)
            CreateField (Local1, 0x1C, 0x03, LFTW)
            CreateField (Local1, 0x1F, One, LSFT)
            CreateField (Local2, Zero, 0x04, F001)
            CreateField (Local2, 0x04, 0x04, F002)
            \EB51 = Arg0
            \EBC9 = ToInteger (PSPS)
            If (CondRefOf (\_SB.PC00.TM08))
            {
                \_SB.PC00.TM08 (\EBC9)
            }

            If ((PSPS != LPSP))
            {
                Switch (\EBC9)
                {
                    Case (One)
                    {
                        HGDM = 0x04
                    }
                    Case (0x02)
                    {
                        HGDM = One
                    }
                    Case (0x03)
                    {
                        HGDM = 0x05
                    }
                    Case (0x04)
                    {
                        HGDM = 0x03
                    }
                    Case (0x05)
                    {
                        HGDM = 0x02
                    }
                    Default
                    {
                    }

                }
            }

            If ((\ODVE != Zero))
            {
                If ((PSPS != LPSP))
                {
                    If ((\EBC9 == 0x04))
                    {
                        \_SB.WMIV.GVWE (0x22, 0x03)
                    }
                    Else
                    {
                        \_SB.WMIV.GVWE (0x22, \ODVE)
                    }
                }
            }

            \ODVB = ToInteger (SFTY)
            \_SB.IETM.ODVP ()
            Notify (\_SB.IETM, 0x88) // Device-Specific
            If (((ToInteger (FANS) != ToInteger (LFAN)) || (
                ToInteger (FTWO) != ToInteger (LFTW))))
            {
                Acquire (\_SB.PC00.LPCB.EC0.ECMX, 0xFFFF)
                F001 = ToInteger (FANS)
                F002 = ToInteger (FTWO)
                \_SB.PC00.LPCB.EC0.AFAN = DerefOf (Local2 [Zero])
                Release (\_SB.PC00.LPCB.EC0.ECMX)
            }

            If ((ToInteger (NVGT) != ToInteger (LNVG)))
            {
                If ((ToInteger (NVGT) != Zero)){}
            }

            If (((ToInteger (PSPS) == One) || (ToInteger (PSPS) == 0x02)))
            {
                \HPMF = One
            }
            Else
            {
                \HPMF = Zero
            }

            Local3 = (\E7E6 & 0x0F)
            If ((Local3 != ToInteger (MAXG)))
            {
                Local4 = One
            }
            Else
            {
                Local4 = Zero
            }

            If ((((\E7EC == One) && (\HPMF == One)) && (\NPLH == \NPLL)))
            {
                If (((\E7E6 & 0x0F) != One))
                {
                    \_SB.PC00.E9A3 (0xD1)
                }

                \EC8F = Zero
                If (CondRefOf (\_SB.PC00.E9B2))
                {
                    \_SB.PC00.E9B2 (Zero)
                }
                ElseIf (CondRefOf (\_SB.PC00.E980))
                {
                    \_SB.PC00.E980 (Zero, Zero)
                }

                If ((ToInteger (MAXG) != Zero))
                {
                    \NPLH = ToInteger (MAXG)
                    \NPLL = ToInteger (MING)
                    \APLH = ToInteger (MAXG)
                    \APLL = ToInteger (MING)
                    If (CondRefOf (\_SB.PC00.LPCB.EC0.DPTP))
                    {
                        \_SB.PC00.LPCB.EC0.DPTP (Arg0)
                    }
                }
            }
            ElseIf ((((ToInteger (MAXG) != ToInteger (LMAX)) || 
                (ToInteger (NGM2) != ToInteger (LNGM))) || (Local4 == One)))
            {
                \EC8F = ToInteger (NGM2)
                If (CondRefOf (\_SB.PC00.E9B2))
                {
                    \_SB.PC00.E9B2 (ToInteger (NGM2))
                }
                ElseIf (CondRefOf (\_SB.PC00.E980))
                {
                    If ((ToInteger (NGM2) != Zero))
                    {
                        \_SB.PC00.E980 (EC90, Zero)
                    }
                    Else
                    {
                        \_SB.PC00.E980 (Zero, Zero)
                    }
                }

                If ((ToInteger (MAXG) != Zero))
                {
                    \NPLH = ToInteger (MAXG)
                    \NPLL = ToInteger (MING)
                    \APLH = ToInteger (MAXG)
                    \APLL = ToInteger (MING)
                    If (CondRefOf (\_SB.PC00.LPCB.EC0.DPTP))
                    {
                        \_SB.PC00.LPCB.EC0.DPTP (Arg0)
                    }
                }
            }
        }

        Method (PNVN, 2, Serialized)
        {
            ToBuffer (Arg0, Local0)
            ToBuffer (Arg1, Local1)
            ToBuffer (Zero, Local2)
            CreateField (Local0, Zero, 0x03, PSPS)
            CreateField (Local0, 0x03, One, VCON)
            CreateField (Local0, 0x04, 0x07, MAXG)
            CreateField (Local0, 0x0B, 0x07, MING)
            CreateField (Local0, 0x12, One, NGM2)
            CreateField (Local0, 0x13, 0x03, FANS)
            CreateField (Local0, 0x16, One, SFTY)
            CreateField (Local1, Zero, 0x03, LPSP)
            CreateField (Local1, 0x03, One, LVCO)
            CreateField (Local1, 0x04, 0x07, LMAX)
            CreateField (Local1, 0x0B, 0x07, LMIN)
            CreateField (Local1, 0x12, One, LNGM)
            CreateField (Local1, 0x13, 0x03, LFAN)
            CreateField (Local1, 0x16, One, LSFT)
            CreateField (Local2, Zero, 0x04, F001)
            CreateField (Local2, 0x04, 0x04, F002)
            \EB51 = Arg0
            \EBC9 = ToInteger (PSPS)
            If (CondRefOf (\_SB.PC00.TM08))
            {
                \_SB.PC00.TM08 (\EBC9)
            }

            If ((PSPS != LPSP))
            {
                Switch (\EBC9)
                {
                    Case (One)
                    {
                        HGDM = 0x04
                    }
                    Case (0x02)
                    {
                        HGDM = One
                    }
                    Case (0x03)
                    {
                        HGDM = 0x05
                    }
                    Case (0x04)
                    {
                        HGDM = 0x03
                    }
                    Case (0x05)
                    {
                        HGDM = 0x02
                    }
                    Default
                    {
                    }

                }
            }

            If ((\ODVE != Zero))
            {
                If ((PSPS != LPSP))
                {
                    If ((\EBC9 == 0x04))
                    {
                        \_SB.WMIV.GVWE (0x22, 0x03)
                    }
                    Else
                    {
                        \_SB.WMIV.GVWE (0x22, \ODVE)
                    }
                }
            }

            \ODVB = ToInteger (SFTY)
            \_SB.IETM.ODVP ()
            Notify (\_SB.IETM, 0x88) // Device-Specific
            If ((ToInteger (FANS) != ToInteger (LFAN)))
            {
                Acquire (\_SB.PC00.LPCB.EC0.ECMX, 0xFFFF)
                F001 = ToInteger (FANS)
                \_SB.PC00.LPCB.EC0.AFAN = DerefOf (Local2 [Zero])
                Release (\_SB.PC00.LPCB.EC0.ECMX)
            }

            If (((ToInteger (PSPS) == One) || (ToInteger (PSPS) == 0x02)))
            {
                \HPMF = One
            }
            Else
            {
                \HPMF = Zero
            }

            Local3 = (\E7E6 & 0x0F)
            If ((Local3 != ToInteger (MAXG)))
            {
                Local4 = One
            }
            Else
            {
                Local4 = Zero
            }

            If ((((ToInteger (MAXG) != ToInteger (LMAX)) || 
                (ToInteger (NGM2) != ToInteger (LNGM))) || (Local4 == One)))
            {
                If ((\E7EC == One))
                {
                    \EC8F = Zero
                    If (CondRefOf (\_SB.PC00.E9B2))
                    {
                        \_SB.PC00.E9B2 (Zero)
                    }
                    ElseIf (CondRefOf (\_SB.PC00.E980))
                    {
                        \_SB.PC00.E980 (Zero, Zero)
                    }
                }
                Else
                {
                    \EC8F = ToInteger (NGM2)
                    If (CondRefOf (\_SB.PC00.E9B2))
                    {
                        \_SB.PC00.E9B2 (ToInteger (NGM2))
                    }
                    ElseIf (CondRefOf (\_SB.PC00.E980))
                    {
                        If ((ToInteger (NGM2) != Zero))
                        {
                            \_SB.PC00.E980 (EC90, Zero)
                        }
                        Else
                        {
                            \_SB.PC00.E980 (Zero, Zero)
                        }
                    }
                }

                If ((ToInteger (MAXG) != Zero))
                {
                    \NPLH = ToInteger (MAXG)
                    \NPLL = ToInteger (MING)
                    \APLH = ToInteger (MAXG)
                    \APLL = ToInteger (MING)
                    If (CondRefOf (\_SB.PC00.LPCB.EC0.DPTP))
                    {
                        \_SB.PC00.LPCB.EC0.DPTP (Arg0)
                    }
                }
            }
        }
    }
}

