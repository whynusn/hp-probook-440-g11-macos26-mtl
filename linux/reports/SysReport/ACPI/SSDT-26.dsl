/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20260408 (64-bit version)
 * Copyright (c) 2000 - 2026 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of /home/wangyu/src/hp-xegfx/reports/SysReport/ACPI/SSDT-26.aml
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x00005313 (21267)
 *     Revision         0x02
 *     Checksum         0xC8
 *     OEM ID           "HP"
 *     OEM Table ID     "HPINNBWL"
 *     OEM Revision     0x00001000 (4096)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20200717 (538969879)
 */
DefinitionBlock ("", "SSDT", 2, "HP", "HPINNBWL", 0x00001000)
{
    External (_SB_.GGOV, MethodObj)    // 1 Arguments
    External (_SB_.PC00, DeviceObj)
    External (_SB_.PC00.CNVW, DeviceObj)
    External (_SB_.PC00.RP10.PXSX, DeviceObj)
    External (_SB_.PC00.RP10.PXSX.RWST, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP10.PXSX.WIST, MethodObj)    // 0 Arguments
    External (_SB_.PC00.XHCI.RHUB.HS10, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS10.CRFP, UnknownObj)
    External (_SB_.SGOV, MethodObj)    // 2 Arguments
    External (_SB_.SLPB, DeviceObj)
    External (ADBG, MethodObj)    // 1 Arguments
    External (BAOD, FieldUnitObj)
    External (BRMT, IntObj)
    External (BS24, FieldUnitObj)
    External (BSBR, FieldUnitObj)
    External (BSE2, FieldUnitObj)
    External (BSE3, FieldUnitObj)
    External (BSIP, FieldUnitObj)
    External (BSL2, FieldUnitObj)
    External (BSLE, FieldUnitObj)
    External (BSLR, FieldUnitObj)
    External (BSRE, FieldUnitObj)
    External (CBTC, IntObj)
    External (CBTI, IntObj)
    External (CNMT, UnknownObj)
    External (CRFP, UnknownObj)
    External (DAG1, FieldUnitObj)
    External (DAG2, FieldUnitObj)
    External (DAG3, FieldUnitObj)
    External (DAG4, FieldUnitObj)
    External (DAG5, FieldUnitObj)
    External (DAG6, FieldUnitObj)
    External (DAG7, FieldUnitObj)
    External (DAG8, FieldUnitObj)
    External (DAG9, FieldUnitObj)
    External (DAGA, FieldUnitObj)
    External (DAGB, FieldUnitObj)
    External (DAGC, FieldUnitObj)
    External (DAGD, FieldUnitObj)
    External (DAGE, FieldUnitObj)
    External (DAGF, FieldUnitObj)
    External (DAGG, FieldUnitObj)
    External (DAGH, FieldUnitObj)
    External (DAGI, FieldUnitObj)
    External (DAGJ, FieldUnitObj)
    External (DAGK, FieldUnitObj)
    External (DAGL, FieldUnitObj)
    External (DAGM, FieldUnitObj)
    External (DAGN, FieldUnitObj)
    External (DOM1, FieldUnitObj)
    External (DOM2, FieldUnitObj)
    External (DOM3, FieldUnitObj)
    External (DS21, FieldUnitObj)
    External (DS22, FieldUnitObj)
    External (DS23, FieldUnitObj)
    External (DS24, FieldUnitObj)
    External (DS25, FieldUnitObj)
    External (DS26, FieldUnitObj)
    External (DS27, FieldUnitObj)
    External (DS28, FieldUnitObj)
    External (DS29, FieldUnitObj)
    External (DS2A, FieldUnitObj)
    External (DS2B, FieldUnitObj)
    External (DS2C, FieldUnitObj)
    External (DS2D, FieldUnitObj)
    External (DS2E, FieldUnitObj)
    External (DS2F, FieldUnitObj)
    External (DS2G, FieldUnitObj)
    External (DS2H, FieldUnitObj)
    External (DS2I, FieldUnitObj)
    External (DS2J, FieldUnitObj)
    External (DS2K, FieldUnitObj)
    External (DS2L, FieldUnitObj)
    External (DS2M, FieldUnitObj)
    External (DS31, FieldUnitObj)
    External (DS32, FieldUnitObj)
    External (DS33, FieldUnitObj)
    External (DS34, FieldUnitObj)
    External (DS35, FieldUnitObj)
    External (DS36, FieldUnitObj)
    External (DS37, FieldUnitObj)
    External (DS38, FieldUnitObj)
    External (DS39, FieldUnitObj)
    External (DS3A, FieldUnitObj)
    External (DS3B, FieldUnitObj)
    External (DS3C, FieldUnitObj)
    External (DS3D, FieldUnitObj)
    External (DS3E, FieldUnitObj)
    External (DS3F, FieldUnitObj)
    External (DS3G, FieldUnitObj)
    External (DS3H, FieldUnitObj)
    External (DS3I, FieldUnitObj)
    External (DS3J, FieldUnitObj)
    External (DS3K, FieldUnitObj)
    External (DS3L, FieldUnitObj)
    External (DS3M, FieldUnitObj)
    External (DS41, FieldUnitObj)
    External (DS42, FieldUnitObj)
    External (DS43, FieldUnitObj)
    External (DS44, FieldUnitObj)
    External (DS45, FieldUnitObj)
    External (DS46, FieldUnitObj)
    External (DS47, FieldUnitObj)
    External (DS48, FieldUnitObj)
    External (DS49, FieldUnitObj)
    External (DS4A, FieldUnitObj)
    External (DS4B, FieldUnitObj)
    External (DS4C, FieldUnitObj)
    External (DS4D, FieldUnitObj)
    External (DS4E, FieldUnitObj)
    External (DS4F, FieldUnitObj)
    External (DS4G, FieldUnitObj)
    External (DS4H, FieldUnitObj)
    External (DS4I, FieldUnitObj)
    External (DS4J, FieldUnitObj)
    External (DS4K, FieldUnitObj)
    External (DS4L, FieldUnitObj)
    External (DS4M, FieldUnitObj)
    External (DWNS, FieldUnitObj)
    External (DWRS, FieldUnitObj)
    External (GA20, FieldUnitObj)
    External (GA21, FieldUnitObj)
    External (GA22, FieldUnitObj)
    External (GA23, FieldUnitObj)
    External (GA24, FieldUnitObj)
    External (GA50, FieldUnitObj)
    External (GA51, FieldUnitObj)
    External (GA52, FieldUnitObj)
    External (GA53, FieldUnitObj)
    External (GA54, FieldUnitObj)
    External (GA60, FieldUnitObj)
    External (GA61, FieldUnitObj)
    External (GA62, FieldUnitObj)
    External (GA63, FieldUnitObj)
    External (GA64, FieldUnitObj)
    External (GB20, FieldUnitObj)
    External (GB21, FieldUnitObj)
    External (GB22, FieldUnitObj)
    External (GB23, FieldUnitObj)
    External (GB24, FieldUnitObj)
    External (GB50, FieldUnitObj)
    External (GB51, FieldUnitObj)
    External (GB52, FieldUnitObj)
    External (GB53, FieldUnitObj)
    External (GB54, FieldUnitObj)
    External (GB60, FieldUnitObj)
    External (GB61, FieldUnitObj)
    External (GB62, FieldUnitObj)
    External (GB63, FieldUnitObj)
    External (GB64, FieldUnitObj)
    External (GC20, FieldUnitObj)
    External (GC21, FieldUnitObj)
    External (GC22, FieldUnitObj)
    External (GC23, FieldUnitObj)
    External (GC24, FieldUnitObj)
    External (GC50, FieldUnitObj)
    External (GC51, FieldUnitObj)
    External (GC52, FieldUnitObj)
    External (GC53, FieldUnitObj)
    External (GC54, FieldUnitObj)
    External (GC60, FieldUnitObj)
    External (GC61, FieldUnitObj)
    External (GC62, FieldUnitObj)
    External (GC63, FieldUnitObj)
    External (GC64, FieldUnitObj)
    External (HBTR, IntObj)
    External (HDBO, UnknownObj)
    External (ITAM, FieldUnitObj)
    External (ITDA, FieldUnitObj)
    External (IWDU, FieldUnitObj)
    External (IWTS, FieldUnitObj)
    External (LIM1, FieldUnitObj)
    External (LIM2, FieldUnitObj)
    External (LIM3, FieldUnitObj)
    External (NF2A, FieldUnitObj)
    External (NF2B, FieldUnitObj)
    External (NF2M, FieldUnitObj)
    External (NF5A, FieldUnitObj)
    External (NF5B, FieldUnitObj)
    External (NF5M, FieldUnitObj)
    External (NF6A, FieldUnitObj)
    External (NF6B, FieldUnitObj)
    External (NF6M, FieldUnitObj)
    External (NJ2A, FieldUnitObj)
    External (NJ2B, FieldUnitObj)
    External (NJ2M, FieldUnitObj)
    External (NJ5A, FieldUnitObj)
    External (NJ5B, FieldUnitObj)
    External (NJ5M, FieldUnitObj)
    External (NJ6A, FieldUnitObj)
    External (NJ6B, FieldUnitObj)
    External (NJ6M, FieldUnitObj)
    External (NR2A, FieldUnitObj)
    External (NR2B, FieldUnitObj)
    External (NR2M, FieldUnitObj)
    External (NR5A, FieldUnitObj)
    External (NR5B, FieldUnitObj)
    External (NR5M, FieldUnitObj)
    External (NR6A, FieldUnitObj)
    External (NR6B, FieldUnitObj)
    External (NR6M, FieldUnitObj)
    External (R601, FieldUnitObj)
    External (R602, FieldUnitObj)
    External (R603, FieldUnitObj)
    External (R604, FieldUnitObj)
    External (R605, FieldUnitObj)
    External (R606, FieldUnitObj)
    External (R607, FieldUnitObj)
    External (R608, FieldUnitObj)
    External (R609, FieldUnitObj)
    External (R610, FieldUnitObj)
    External (R611, FieldUnitObj)
    External (R612, FieldUnitObj)
    External (R613, FieldUnitObj)
    External (R614, FieldUnitObj)
    External (R615, FieldUnitObj)
    External (R616, FieldUnitObj)
    External (R617, FieldUnitObj)
    External (R618, FieldUnitObj)
    External (R619, FieldUnitObj)
    External (R620, FieldUnitObj)
    External (R621, FieldUnitObj)
    External (R622, FieldUnitObj)
    External (R623, FieldUnitObj)
    External (R624, FieldUnitObj)
    External (R625, FieldUnitObj)
    External (R626, FieldUnitObj)
    External (R627, FieldUnitObj)
    External (R628, FieldUnitObj)
    External (R629, FieldUnitObj)
    External (R630, FieldUnitObj)
    External (R631, FieldUnitObj)
    External (R632, FieldUnitObj)
    External (R633, FieldUnitObj)
    External (R634, FieldUnitObj)
    External (R635, FieldUnitObj)
    External (R636, FieldUnitObj)
    External (R637, FieldUnitObj)
    External (R638, FieldUnitObj)
    External (R639, FieldUnitObj)
    External (R640, FieldUnitObj)
    External (R6CC, FieldUnitObj)
    External (R6CM, FieldUnitObj)
    External (RD00, FieldUnitObj)
    External (RD01, FieldUnitObj)
    External (RD02, FieldUnitObj)
    External (RD03, FieldUnitObj)
    External (RD04, FieldUnitObj)
    External (RD05, FieldUnitObj)
    External (RD06, FieldUnitObj)
    External (RD07, FieldUnitObj)
    External (RD08, FieldUnitObj)
    External (RD09, FieldUnitObj)
    External (RD0A, FieldUnitObj)
    External (RD0B, FieldUnitObj)
    External (RD0C, FieldUnitObj)
    External (RD0D, FieldUnitObj)
    External (RD0E, FieldUnitObj)
    External (RD0F, FieldUnitObj)
    External (RD10, FieldUnitObj)
    External (RD11, FieldUnitObj)
    External (RD12, FieldUnitObj)
    External (RD13, FieldUnitObj)
    External (RD14, FieldUnitObj)
    External (RD15, FieldUnitObj)
    External (RD16, FieldUnitObj)
    External (RD17, FieldUnitObj)
    External (RD18, FieldUnitObj)
    External (RD19, FieldUnitObj)
    External (RD1A, FieldUnitObj)
    External (RD1B, FieldUnitObj)
    External (RD1C, FieldUnitObj)
    External (RD1D, FieldUnitObj)
    External (RD1E, FieldUnitObj)
    External (RD1F, FieldUnitObj)
    External (RD20, FieldUnitObj)
    External (RD21, FieldUnitObj)
    External (RD22, FieldUnitObj)
    External (RD23, FieldUnitObj)
    External (RD24, FieldUnitObj)
    External (RD25, FieldUnitObj)
    External (RD26, FieldUnitObj)
    External (RD27, FieldUnitObj)
    External (RD28, FieldUnitObj)
    External (RD29, FieldUnitObj)
    External (RD2A, FieldUnitObj)
    External (RD2B, FieldUnitObj)
    External (RD2C, FieldUnitObj)
    External (RD2D, FieldUnitObj)
    External (RD2E, FieldUnitObj)
    External (RD2F, FieldUnitObj)
    External (RD30, FieldUnitObj)
    External (RD31, FieldUnitObj)
    External (RD32, FieldUnitObj)
    External (RD33, FieldUnitObj)
    External (RD34, FieldUnitObj)
    External (RD35, FieldUnitObj)
    External (RD36, FieldUnitObj)
    External (RD37, FieldUnitObj)
    External (RD38, FieldUnitObj)
    External (RD39, FieldUnitObj)
    External (RD3A, FieldUnitObj)
    External (RD3B, FieldUnitObj)
    External (RD3C, FieldUnitObj)
    External (RD3D, FieldUnitObj)
    External (RD3E, FieldUnitObj)
    External (RD3F, FieldUnitObj)
    External (RD40, FieldUnitObj)
    External (RD41, FieldUnitObj)
    External (RD42, FieldUnitObj)
    External (RD43, FieldUnitObj)
    External (RD44, FieldUnitObj)
    External (RD45, FieldUnitObj)
    External (RD46, FieldUnitObj)
    External (RD47, FieldUnitObj)
    External (RD48, FieldUnitObj)
    External (RD49, FieldUnitObj)
    External (RD4A, FieldUnitObj)
    External (RD4B, FieldUnitObj)
    External (RD4C, FieldUnitObj)
    External (RD4D, FieldUnitObj)
    External (RD4E, FieldUnitObj)
    External (RD4F, FieldUnitObj)
    External (RD50, FieldUnitObj)
    External (RD51, FieldUnitObj)
    External (RD52, FieldUnitObj)
    External (RD53, FieldUnitObj)
    External (RD54, FieldUnitObj)
    External (RD55, FieldUnitObj)
    External (RD56, FieldUnitObj)
    External (RD57, FieldUnitObj)
    External (RD58, FieldUnitObj)
    External (RD59, FieldUnitObj)
    External (RD5A, FieldUnitObj)
    External (RD5B, FieldUnitObj)
    External (RD5C, FieldUnitObj)
    External (RD5D, FieldUnitObj)
    External (RD5E, FieldUnitObj)
    External (RD5F, FieldUnitObj)
    External (RD60, FieldUnitObj)
    External (RD61, FieldUnitObj)
    External (RD62, FieldUnitObj)
    External (RD63, FieldUnitObj)
    External (RD64, FieldUnitObj)
    External (RD65, FieldUnitObj)
    External (RD66, FieldUnitObj)
    External (RD67, FieldUnitObj)
    External (RD68, FieldUnitObj)
    External (RD69, FieldUnitObj)
    External (RD6A, FieldUnitObj)
    External (RD6B, FieldUnitObj)
    External (RD6C, FieldUnitObj)
    External (RD6D, FieldUnitObj)
    External (RD6E, FieldUnitObj)
    External (RD6F, FieldUnitObj)
    External (RD70, FieldUnitObj)
    External (RD71, FieldUnitObj)
    External (RD72, FieldUnitObj)
    External (RD73, FieldUnitObj)
    External (RD74, FieldUnitObj)
    External (RD75, FieldUnitObj)
    External (RD76, FieldUnitObj)
    External (RD77, FieldUnitObj)
    External (RD78, FieldUnitObj)
    External (RD79, FieldUnitObj)
    External (RD8A, FieldUnitObj)
    External (RD8B, FieldUnitObj)
    External (RD8C, FieldUnitObj)
    External (RD8D, FieldUnitObj)
    External (RD8E, FieldUnitObj)
    External (RD8F, FieldUnitObj)
    External (RD90, FieldUnitObj)
    External (RD91, FieldUnitObj)
    External (RD92, FieldUnitObj)
    External (RD93, FieldUnitObj)
    External (RDF3, FieldUnitObj)
    External (RDF6, FieldUnitObj)
    External (RDSE, FieldUnitObj)
    External (RDSS, FieldUnitObj)
    External (RMRC, FieldUnitObj)
    External (RT00, FieldUnitObj)
    External (RT01, FieldUnitObj)
    External (RT02, FieldUnitObj)
    External (RT03, FieldUnitObj)
    External (RT04, FieldUnitObj)
    External (RT05, FieldUnitObj)
    External (RT06, FieldUnitObj)
    External (RT07, FieldUnitObj)
    External (RT08, FieldUnitObj)
    External (RT09, FieldUnitObj)
    External (RT10, FieldUnitObj)
    External (RT11, FieldUnitObj)
    External (RT12, FieldUnitObj)
    External (RT13, FieldUnitObj)
    External (RT14, FieldUnitObj)
    External (RT15, FieldUnitObj)
    External (RT16, FieldUnitObj)
    External (RT17, FieldUnitObj)
    External (RT18, FieldUnitObj)
    External (RT19, FieldUnitObj)
    External (RT20, FieldUnitObj)
    External (RT21, FieldUnitObj)
    External (RT22, FieldUnitObj)
    External (RT23, FieldUnitObj)
    External (RT24, FieldUnitObj)
    External (RT25, FieldUnitObj)
    External (RT26, FieldUnitObj)
    External (RT27, FieldUnitObj)
    External (RT28, FieldUnitObj)
    External (RT29, FieldUnitObj)
    External (RT30, FieldUnitObj)
    External (RT31, FieldUnitObj)
    External (RT32, FieldUnitObj)
    External (RT33, FieldUnitObj)
    External (RT34, FieldUnitObj)
    External (RT35, FieldUnitObj)
    External (RT36, FieldUnitObj)
    External (RT37, FieldUnitObj)
    External (RT38, FieldUnitObj)
    External (RT39, FieldUnitObj)
    External (RT40, FieldUnitObj)
    External (RT41, FieldUnitObj)
    External (RT42, FieldUnitObj)
    External (RT43, FieldUnitObj)
    External (RTXE, FieldUnitObj)
    External (TIM1, FieldUnitObj)
    External (TIM2, FieldUnitObj)
    External (TIM3, FieldUnitObj)
    External (TRD0, FieldUnitObj)
    External (TRD1, FieldUnitObj)
    External (TRL0, FieldUnitObj)
    External (TRL1, FieldUnitObj)
    External (WGEN, FieldUnitObj)
    External (WGR1, FieldUnitObj)
    External (WGR2, FieldUnitObj)
    External (WGR3, FieldUnitObj)
    External (WGR4, FieldUnitObj)
    External (WRD1, FieldUnitObj)
    External (WRD2, FieldUnitObj)
    External (WTX0, FieldUnitObj)
    External (WTX1, FieldUnitObj)
    External (WTX2, FieldUnitObj)
    External (WTX3, FieldUnitObj)
    External (WTX4, FieldUnitObj)
    External (WTX5, FieldUnitObj)
    External (WTX6, FieldUnitObj)
    External (WTX7, FieldUnitObj)
    External (WTX8, FieldUnitObj)
    External (WTX9, FieldUnitObj)
    External (WTXA, FieldUnitObj)
    External (WTXB, FieldUnitObj)
    External (WTXC, FieldUnitObj)
    External (WTXD, FieldUnitObj)
    External (WTXE, FieldUnitObj)
    External (WTXF, FieldUnitObj)
    External (WTXG, FieldUnitObj)
    External (WTXH, FieldUnitObj)
    External (WTXI, FieldUnitObj)
    External (WTXJ, FieldUnitObj)
    External (WTXK, FieldUnitObj)
    External (WTXL, FieldUnitObj)
    External (WTXN, FieldUnitObj)
    External (WUHB, FieldUnitObj)

    Name (RDEL, 0xC8)
    Scope (\_SB)
    {
        Method (BTRK, 1, Serialized)
        {
            If ((HBTR != Zero))
            {
                \_SB.SGOV (HBTR, Arg0)
            }
        }

        Method (GBTR, 0, NotSerialized)
        {
            Return (\_SB.GGOV (HBTR))
        }
    }

    Scope (\_SB.PC00.RP10.PXSX)
    {
        OperationRegion (RPXX, PCI_Config, Zero, 0xFF)
        Field (RPXX, AnyAcc, NoLock, Preserve)
        {
            VDID,   32, 
            Offset (0x44), 
            ICAP,   32, 
            ICTR,   16, 
            Offset (0x74), 
            RCAP,   32, 
            RCTR,   16
        }

        Method (WIST, 0, Serialized)
        {
            If (CondRefOf (VDID))
            {
                Switch (ToInteger (VDID))
                {
                    Case (0x095A8086)
                    {
                        Return (One)
                    }
                    Case (0x095B8086)
                    {
                        Return (One)
                    }
                    Case (0x31658086)
                    {
                        Return (One)
                    }
                    Case (0x31668086)
                    {
                        Return (One)
                    }
                    Case (0x08B18086)
                    {
                        Return (One)
                    }
                    Case (0x08B28086)
                    {
                        Return (One)
                    }
                    Case (0x08B38086)
                    {
                        Return (One)
                    }
                    Case (0x08B48086)
                    {
                        Return (One)
                    }
                    Case (0x24F38086)
                    {
                        Return (One)
                    }
                    Case (0x24F48086)
                    {
                        Return (One)
                    }
                    Case (0x24F58086)
                    {
                        Return (One)
                    }
                    Case (0x24F68086)
                    {
                        Return (One)
                    }
                    Case (0x24FD8086)
                    {
                        Return (One)
                    }
                    Case (0x24FB8086)
                    {
                        Return (One)
                    }
                    Case (0x25268086)
                    {
                        Return (One)
                    }
                    Case (0x271B8086)
                    {
                        Return (One)
                    }
                    Case (0x27238086)
                    {
                        Return (One)
                    }
                    Case (0x27258086)
                    {
                        Return (One)
                    }
                    Case (0x272B8086)
                    {
                        Return (One)
                    }
                    Default
                    {
                        Return (Zero)
                    }

                }
            }
            Else
            {
                Return (Zero)
            }
        }

        Method (RWST, 0, Serialized)
        {
            If (CondRefOf (VDID))
            {
                Switch (ToInteger (VDID))
                {
                    Case (0xC82210EC)
                    {
                        Return (One)
                    }
                    Case (0xC82110EC)
                    {
                        Return (One)
                    }
                    Case (0x885210EC)
                    {
                        Return (One)
                    }
                    Case (0xB85210EC)
                    {
                        Return (One)
                    }
                    Case (0xC85210EC)
                    {
                        Return (One)
                    }
                    Default
                    {
                        Return (Zero)
                    }

                }
            }
            Else
            {
                Return (Zero)
            }
        }

        If ((WIST () || RWST ()))
        {
            Name (SPLX, Package (0x04)
            {
                Zero, 
                Package (0x03)
                {
                    0x80000000, 
                    0x80000000, 
                    0x80000000
                }, 

                Package (0x03)
                {
                    0x80000000, 
                    0x80000000, 
                    0x80000000
                }, 

                Package (0x03)
                {
                    0x80000000, 
                    0x80000000, 
                    0x80000000
                }
            })
            Method (SPLC, 0, Serialized)
            {
                DerefOf (SPLX [One]) [Zero] = \DOM1 /* External reference */
                DerefOf (SPLX [One]) [One] = \LIM1 /* External reference */
                DerefOf (SPLX [One]) [0x02] = \TIM1 /* External reference */
                DerefOf (SPLX [0x02]) [Zero] = \DOM2 /* External reference */
                DerefOf (SPLX [0x02]) [One] = \LIM2 /* External reference */
                DerefOf (SPLX [0x02]) [0x02] = \TIM2 /* External reference */
                DerefOf (SPLX [0x03]) [Zero] = \DOM3 /* External reference */
                DerefOf (SPLX [0x03]) [One] = \LIM3 /* External reference */
                DerefOf (SPLX [0x03]) [0x02] = \TIM3 /* External reference */
                Return (SPLX) /* \_SB_.PC00.RP10.PXSX.SPLX */
            }

            PowerResource (WRST, 0x05, 0x0000)
            {
                Method (_STA, 0, NotSerialized)  // _STA: Status
                {
                    ADBG ("PXSX _STA")
                    Return (One)
                }

                Method (_ON, 0, NotSerialized)  // _ON_: Power On
                {
                    ADBG ("PXSX _ON")
                }

                Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                {
                    ADBG ("PXSX _OFF")
                }

                Method (_RST, 0, NotSerialized)  // _RST: Device Reset
                {
                    ADBG ("PXSX _RST")
                    If ((WIST () && (ICAP & 0x10000000)))
                    {
                        Local0 = ICTR /* \_SB_.PC00.RP10.PXSX.ICTR */
                        Local0 |= 0x8000
                        ICTR = Local0
                    }
                    ElseIf ((RWST () && (RCAP & 0x10000000)))
                    {
                        Local0 = RCTR /* \_SB_.PC00.RP10.PXSX.RCTR */
                        Local0 |= 0x8000
                        RCTR = Local0
                    }
                }
            }

            Name (_PRR, Package (0x01)  // _PRR: Power Resource for Reset
            {
                WRST, 
            })
            Name (WANX, Package (0x03)
            {
                Zero, 
                Package (0x03)
                {
                    0x80000000, 
                    0x80000000, 
                    0x80000000
                }, 

                Package (0x03)
                {
                    0x80000000, 
                    0x80000000, 
                    0x80000000
                }
            })
            Method (WAND, 0, Serialized)
            {
                DerefOf (WANX [One]) [Zero] = Zero
                DerefOf (WANX [One]) [One] = \TRD0 /* External reference */
                DerefOf (WANX [One]) [0x02] = \TRL0 /* External reference */
                DerefOf (WANX [0x02]) [Zero] = One
                DerefOf (WANX [0x02]) [One] = \TRD1 /* External reference */
                DerefOf (WANX [0x02]) [0x02] = \TRL1 /* External reference */
                Return (WANX) /* \_SB_.PC00.RP10.PXSX.WANX */
            }
        }

        If ((WIST () || RWST ()))
        {
            OperationRegion (RPWL, PCI_Config, Zero, 0x10)
            Field (RPWL, AnyAcc, NoLock, Preserve)
            {
                VNID,   16
            }

            Name (WRDX, Package (0x03)
            {
                Zero, 
                Package (0x02)
                {
                    0x80000000, 
                    0x8000
                }, 

                Package (0x02)
                {
                    0x80000000, 
                    0x8000
                }
            })
            Method (WRDD, 0, Serialized)
            {
                DerefOf (WRDX [One]) [Zero] = 0x07
                DerefOf (WRDX [One]) [One] = \WRD1 /* External reference */
                DerefOf (WRDX [0x02]) [Zero] = 0x10
                DerefOf (WRDX [0x02]) [One] = \WRD2 /* External reference */
                Return (WRDX) /* \_SB_.PC00.RP10.PXSX.WRDX */
            }

            Name (WRDY, Package (0x02)
            {
                One, 
                Package (0x2E)
                {
                    0x07, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80
                }
            })
            Name (WRDR, Package (0x17)
            {
                0x48, 
                0x50, 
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
                Zero, 
                Zero, 
                Zero, 
                Zero, 
                Zero, 
                Zero
            })
            Method (WRDS, 0, Serialized)
            {
                DerefOf (WRDY [One]) [One] = \WTXN /* External reference */
                DerefOf (WRDY [One]) [0x02] = \WTX0 /* External reference */
                DerefOf (WRDY [One]) [0x03] = \WTX1 /* External reference */
                DerefOf (WRDY [One]) [0x04] = \WTX2 /* External reference */
                DerefOf (WRDY [One]) [0x05] = \WTX3 /* External reference */
                DerefOf (WRDY [One]) [0x06] = \WTX4 /* External reference */
                DerefOf (WRDY [One]) [0x07] = \WTX5 /* External reference */
                DerefOf (WRDY [One]) [0x08] = \WTX6 /* External reference */
                DerefOf (WRDY [One]) [0x09] = \WTX7 /* External reference */
                DerefOf (WRDY [One]) [0x0A] = \WTX8 /* External reference */
                DerefOf (WRDY [One]) [0x0B] = \WTX9 /* External reference */
                DerefOf (WRDY [One]) [0x0C] = \WTXA /* External reference */
                DerefOf (WRDY [One]) [0x0D] = \WTXB /* External reference */
                DerefOf (WRDY [One]) [0x0E] = \WTXC /* External reference */
                DerefOf (WRDY [One]) [0x0F] = \WTXD /* External reference */
                DerefOf (WRDY [One]) [0x10] = \WTXE /* External reference */
                DerefOf (WRDY [One]) [0x11] = \WTXF /* External reference */
                DerefOf (WRDY [One]) [0x12] = \WTXG /* External reference */
                DerefOf (WRDY [One]) [0x13] = \WTXH /* External reference */
                DerefOf (WRDY [One]) [0x14] = \WTXI /* External reference */
                DerefOf (WRDY [One]) [0x15] = \WTXJ /* External reference */
                DerefOf (WRDY [One]) [0x16] = \WTXK /* External reference */
                DerefOf (WRDY [One]) [0x17] = \WTXL /* External reference */
                WRDR [0x02] = \RTXE /* External reference */
                WRDR [0x03] = \RT00 /* External reference */
                WRDR [0x04] = \RT01 /* External reference */
                WRDR [0x05] = \RT02 /* External reference */
                WRDR [0x06] = \RT03 /* External reference */
                WRDR [0x07] = \RT04 /* External reference */
                WRDR [0x08] = \RT05 /* External reference */
                WRDR [0x09] = \RT06 /* External reference */
                WRDR [0x0A] = \RT07 /* External reference */
                WRDR [0x0B] = \RT08 /* External reference */
                WRDR [0x0C] = \RT09 /* External reference */
                WRDR [0x0D] = \RT10 /* External reference */
                WRDR [0x0E] = \RT11 /* External reference */
                WRDR [0x0F] = \RT12 /* External reference */
                WRDR [0x10] = \RT13 /* External reference */
                WRDR [0x11] = \RT14 /* External reference */
                WRDR [0x12] = \RT15 /* External reference */
                WRDR [0x13] = \RT16 /* External reference */
                WRDR [0x14] = \RT17 /* External reference */
                WRDR [0x15] = \RT18 /* External reference */
                WRDR [0x16] = \RT19 /* External reference */
                If (CondRefOf (VNID))
                {
                    Switch (ToInteger (VNID))
                    {
                        Case (0x8086)
                        {
                            Return (WRDY) /* \_SB_.PC00.RP10.PXSX.WRDY */
                        }
                        Case (0x10EC)
                        {
                            Return (WRDR) /* \_SB_.PC00.RP10.PXSX.WRDR */
                        }
                        Default
                        {
                            Return (WRDY) /* \_SB_.PC00.RP10.PXSX.WRDY */
                        }

                    }
                }
            }

            Name (EWRY, Package (0x02)
            {
                One, 
                Package (0x87)
                {
                    0x07, 
                    0x80, 
                    0x03, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80
                }
            })
            Method (EWRD, 0, Serialized)
            {
                DerefOf (EWRY [One]) [One] = \DWRS /* External reference */
                DerefOf (EWRY [One]) [0x02] = \DWNS /* External reference */
                DerefOf (EWRY [One]) [0x03] = \DS21 /* External reference */
                DerefOf (EWRY [One]) [0x04] = \DS22 /* External reference */
                DerefOf (EWRY [One]) [0x05] = \DS23 /* External reference */
                DerefOf (EWRY [One]) [0x06] = \DS24 /* External reference */
                DerefOf (EWRY [One]) [0x07] = \DS25 /* External reference */
                DerefOf (EWRY [One]) [0x08] = \DS26 /* External reference */
                DerefOf (EWRY [One]) [0x09] = \DS27 /* External reference */
                DerefOf (EWRY [One]) [0x0A] = \DS28 /* External reference */
                DerefOf (EWRY [One]) [0x0B] = \DS29 /* External reference */
                DerefOf (EWRY [One]) [0x0C] = \DS2A /* External reference */
                DerefOf (EWRY [One]) [0x0D] = \DS2B /* External reference */
                DerefOf (EWRY [One]) [0x0E] = \DS2C /* External reference */
                DerefOf (EWRY [One]) [0x0F] = \DS2D /* External reference */
                DerefOf (EWRY [One]) [0x10] = \DS2E /* External reference */
                DerefOf (EWRY [One]) [0x11] = \DS2F /* External reference */
                DerefOf (EWRY [One]) [0x12] = \DS2G /* External reference */
                DerefOf (EWRY [One]) [0x13] = \DS2H /* External reference */
                DerefOf (EWRY [One]) [0x14] = \DS2I /* External reference */
                DerefOf (EWRY [One]) [0x15] = \DS2J /* External reference */
                DerefOf (EWRY [One]) [0x16] = \DS2K /* External reference */
                DerefOf (EWRY [One]) [0x17] = \DS2L /* External reference */
                DerefOf (EWRY [One]) [0x18] = \DS2M /* External reference */
                DerefOf (EWRY [One]) [0x19] = \DS31 /* External reference */
                DerefOf (EWRY [One]) [0x1A] = \DS32 /* External reference */
                DerefOf (EWRY [One]) [0x1B] = \DS33 /* External reference */
                DerefOf (EWRY [One]) [0x1C] = \DS34 /* External reference */
                DerefOf (EWRY [One]) [0x1D] = \DS35 /* External reference */
                DerefOf (EWRY [One]) [0x1E] = \DS36 /* External reference */
                DerefOf (EWRY [One]) [0x1F] = \DS37 /* External reference */
                DerefOf (EWRY [One]) [0x20] = \DS38 /* External reference */
                DerefOf (EWRY [One]) [0x21] = \DS39 /* External reference */
                DerefOf (EWRY [One]) [0x22] = \DS3A /* External reference */
                DerefOf (EWRY [One]) [0x23] = \DS3B /* External reference */
                DerefOf (EWRY [One]) [0x24] = \DS3C /* External reference */
                DerefOf (EWRY [One]) [0x25] = \DS3D /* External reference */
                DerefOf (EWRY [One]) [0x26] = \DS3E /* External reference */
                DerefOf (EWRY [One]) [0x27] = \DS3F /* External reference */
                DerefOf (EWRY [One]) [0x28] = \DS3G /* External reference */
                DerefOf (EWRY [One]) [0x29] = \DS3H /* External reference */
                DerefOf (EWRY [One]) [0x2A] = \DS3I /* External reference */
                DerefOf (EWRY [One]) [0x2B] = \DS3J /* External reference */
                DerefOf (EWRY [One]) [0x2C] = \DS3K /* External reference */
                DerefOf (EWRY [One]) [0x2D] = \DS3L /* External reference */
                DerefOf (EWRY [One]) [0x2E] = \DS3M /* External reference */
                DerefOf (EWRY [One]) [0x2F] = \DS41 /* External reference */
                DerefOf (EWRY [One]) [0x30] = \DS42 /* External reference */
                DerefOf (EWRY [One]) [0x31] = \DS43 /* External reference */
                DerefOf (EWRY [One]) [0x32] = \DS44 /* External reference */
                DerefOf (EWRY [One]) [0x33] = \DS45 /* External reference */
                DerefOf (EWRY [One]) [0x34] = \DS46 /* External reference */
                DerefOf (EWRY [One]) [0x35] = \DS47 /* External reference */
                DerefOf (EWRY [One]) [0x36] = \DS48 /* External reference */
                DerefOf (EWRY [One]) [0x37] = \DS49 /* External reference */
                DerefOf (EWRY [One]) [0x38] = \DS4A /* External reference */
                DerefOf (EWRY [One]) [0x39] = \DS4B /* External reference */
                DerefOf (EWRY [One]) [0x3A] = \DS4C /* External reference */
                DerefOf (EWRY [One]) [0x3B] = \DS4D /* External reference */
                DerefOf (EWRY [One]) [0x3C] = \DS4E /* External reference */
                DerefOf (EWRY [One]) [0x3D] = \DS4F /* External reference */
                DerefOf (EWRY [One]) [0x3E] = \DS4G /* External reference */
                DerefOf (EWRY [One]) [0x3F] = \DS4H /* External reference */
                DerefOf (EWRY [One]) [0x40] = \DS4I /* External reference */
                DerefOf (EWRY [One]) [0x41] = \DS4J /* External reference */
                DerefOf (EWRY [One]) [0x42] = \DS4K /* External reference */
                DerefOf (EWRY [One]) [0x43] = \DS4L /* External reference */
                DerefOf (EWRY [One]) [0x44] = \DS4M /* External reference */
                Return (EWRY) /* \_SB_.PC00.RP10.PXSX.EWRY */
            }

            Name (WGDY, Package (0x02)
            {
                0x02, 
                Package (0x1C)
                {
                    0x07, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80
                }
            })
            Method (WGDS, 0, Serialized)
            {
                DerefOf (WGDY [One]) [One] = \NF2M /* External reference */
                DerefOf (WGDY [One]) [0x02] = \NF2A /* External reference */
                DerefOf (WGDY [One]) [0x03] = \NF2B /* External reference */
                DerefOf (WGDY [One]) [0x04] = \NF5M /* External reference */
                DerefOf (WGDY [One]) [0x05] = \NF5A /* External reference */
                DerefOf (WGDY [One]) [0x06] = \NF5B /* External reference */
                DerefOf (WGDY [One]) [0x07] = \NF6M /* External reference */
                DerefOf (WGDY [One]) [0x08] = \NF6A /* External reference */
                DerefOf (WGDY [One]) [0x09] = \NF6B /* External reference */
                DerefOf (WGDY [One]) [0x0A] = \NJ2M /* External reference */
                DerefOf (WGDY [One]) [0x0B] = \NJ2A /* External reference */
                DerefOf (WGDY [One]) [0x0C] = \NJ2B /* External reference */
                DerefOf (WGDY [One]) [0x0D] = \NJ5M /* External reference */
                DerefOf (WGDY [One]) [0x0E] = \NJ5A /* External reference */
                DerefOf (WGDY [One]) [0x0F] = \NJ5B /* External reference */
                DerefOf (WGDY [One]) [0x10] = \NJ6M /* External reference */
                DerefOf (WGDY [One]) [0x11] = \NJ6A /* External reference */
                DerefOf (WGDY [One]) [0x12] = \NJ6B /* External reference */
                DerefOf (WGDY [One]) [0x13] = \NR2M /* External reference */
                DerefOf (WGDY [One]) [0x14] = \NR2A /* External reference */
                DerefOf (WGDY [One]) [0x15] = \NR2B /* External reference */
                DerefOf (WGDY [One]) [0x16] = \NR5M /* External reference */
                DerefOf (WGDY [One]) [0x17] = \NR5A /* External reference */
                DerefOf (WGDY [One]) [0x18] = \NR5B /* External reference */
                DerefOf (WGDY [One]) [0x19] = \NR6M /* External reference */
                DerefOf (WGDY [One]) [0x1A] = \NR6A /* External reference */
                DerefOf (WGDY [One]) [0x1B] = \NR6B /* External reference */
                Return (WGDY) /* \_SB_.PC00.RP10.PXSX.WGDY */
            }

            Name (RWRY, Package (0x88)
            {
                0x48, 
                0x50, 
                0x02, 
                0x02, 
                0x14, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x14, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x14, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x14, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x14, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x14, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x14, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x14, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x14, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x14, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x14, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x14, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12
            })
            Method (RWRD, 0, Serialized)
            {
                RWRY [0x02] = \RDSE /* External reference */
                RWRY [0x03] = \RDSS /* External reference */
                RWRY [0x04] = \RD00 /* External reference */
                RWRY [0x05] = \RD01 /* External reference */
                RWRY [0x06] = \RD02 /* External reference */
                RWRY [0x07] = \RD03 /* External reference */
                RWRY [0x08] = \RD04 /* External reference */
                RWRY [0x09] = \RD05 /* External reference */
                RWRY [0x0A] = \RD06 /* External reference */
                RWRY [0x0B] = \RD07 /* External reference */
                RWRY [0x0C] = \RD08 /* External reference */
                RWRY [0x0D] = \RD09 /* External reference */
                RWRY [0x0E] = \RD0A /* External reference */
                RWRY [0x0F] = \RD0B /* External reference */
                RWRY [0x10] = \RD0C /* External reference */
                RWRY [0x11] = \RD0D /* External reference */
                RWRY [0x12] = \RD0E /* External reference */
                RWRY [0x13] = \RD0F /* External reference */
                RWRY [0x14] = \RD10 /* External reference */
                RWRY [0x15] = \RD11 /* External reference */
                RWRY [0x16] = \RD12 /* External reference */
                RWRY [0x17] = \RD13 /* External reference */
                RWRY [0x18] = \RD14 /* External reference */
                RWRY [0x19] = \RD15 /* External reference */
                RWRY [0x1A] = \RD16 /* External reference */
                RWRY [0x1B] = \RD17 /* External reference */
                RWRY [0x1C] = \RD18 /* External reference */
                RWRY [0x1D] = \RD19 /* External reference */
                RWRY [0x1E] = \RD1A /* External reference */
                RWRY [0x1F] = \RD1B /* External reference */
                RWRY [0x20] = \RD1C /* External reference */
                RWRY [0x21] = \RD1D /* External reference */
                RWRY [0x22] = \RD1E /* External reference */
                RWRY [0x23] = \RD1F /* External reference */
                RWRY [0x24] = \RD20 /* External reference */
                RWRY [0x25] = \RD21 /* External reference */
                RWRY [0x26] = \RD22 /* External reference */
                RWRY [0x27] = \RD23 /* External reference */
                RWRY [0x28] = \RD24 /* External reference */
                RWRY [0x29] = \RD25 /* External reference */
                RWRY [0x2A] = \RD26 /* External reference */
                RWRY [0x2B] = \RD27 /* External reference */
                RWRY [0x2C] = \RD28 /* External reference */
                RWRY [0x2D] = \RD29 /* External reference */
                RWRY [0x2E] = \RD2A /* External reference */
                RWRY [0x2F] = \RD2B /* External reference */
                RWRY [0x30] = \RD2C /* External reference */
                RWRY [0x31] = \RD2D /* External reference */
                RWRY [0x32] = \RD2E /* External reference */
                RWRY [0x33] = \RD2F /* External reference */
                RWRY [0x34] = \RD30 /* External reference */
                RWRY [0x35] = \RD31 /* External reference */
                RWRY [0x36] = \RD32 /* External reference */
                RWRY [0x37] = \RD33 /* External reference */
                RWRY [0x38] = \RD34 /* External reference */
                RWRY [0x39] = \RD35 /* External reference */
                RWRY [0x3A] = \RD36 /* External reference */
                RWRY [0x3B] = \RD37 /* External reference */
                RWRY [0x3C] = \RD38 /* External reference */
                RWRY [0x3D] = \RD39 /* External reference */
                RWRY [0x3E] = \RD3A /* External reference */
                RWRY [0x3F] = \RD3B /* External reference */
                RWRY [0x40] = \RD3C /* External reference */
                RWRY [0x41] = \RD3D /* External reference */
                RWRY [0x42] = \RD3E /* External reference */
                RWRY [0x43] = \RD3F /* External reference */
                RWRY [0x44] = \RD40 /* External reference */
                RWRY [0x45] = \RD41 /* External reference */
                RWRY [0x46] = \RD42 /* External reference */
                RWRY [0x47] = \RD43 /* External reference */
                RWRY [0x48] = \RD44 /* External reference */
                RWRY [0x49] = \RD45 /* External reference */
                RWRY [0x4A] = \RD46 /* External reference */
                RWRY [0x4B] = \RD47 /* External reference */
                RWRY [0x4C] = \RD48 /* External reference */
                RWRY [0x4D] = \RD49 /* External reference */
                RWRY [0x4E] = \RD4A /* External reference */
                RWRY [0x4F] = \RD4B /* External reference */
                RWRY [0x50] = \RD4C /* External reference */
                RWRY [0x51] = \RD4D /* External reference */
                RWRY [0x52] = \RD4E /* External reference */
                RWRY [0x53] = \RD4F /* External reference */
                RWRY [0x54] = \RD50 /* External reference */
                RWRY [0x55] = \RD51 /* External reference */
                RWRY [0x56] = \RD52 /* External reference */
                RWRY [0x57] = \RD53 /* External reference */
                RWRY [0x58] = \RD54 /* External reference */
                RWRY [0x59] = \RD55 /* External reference */
                RWRY [0x5A] = \RD56 /* External reference */
                RWRY [0x5B] = \RD57 /* External reference */
                RWRY [0x5C] = \RD58 /* External reference */
                RWRY [0x5D] = \RD59 /* External reference */
                RWRY [0x5E] = \RD5A /* External reference */
                RWRY [0x5F] = \RD5B /* External reference */
                RWRY [0x60] = \RD5C /* External reference */
                RWRY [0x61] = \RD5D /* External reference */
                RWRY [0x62] = \RD5E /* External reference */
                RWRY [0x63] = \RD5F /* External reference */
                RWRY [0x64] = \RD60 /* External reference */
                RWRY [0x65] = \RD61 /* External reference */
                RWRY [0x66] = \RD62 /* External reference */
                RWRY [0x67] = \RD63 /* External reference */
                RWRY [0x68] = \RD64 /* External reference */
                RWRY [0x69] = \RD65 /* External reference */
                RWRY [0x6A] = \RD66 /* External reference */
                RWRY [0x6B] = \RD67 /* External reference */
                RWRY [0x6C] = \RD68 /* External reference */
                RWRY [0x6D] = \RD69 /* External reference */
                RWRY [0x6E] = \RD6A /* External reference */
                RWRY [0x6F] = \RD6B /* External reference */
                RWRY [0x70] = \RD6C /* External reference */
                RWRY [0x71] = \RD6D /* External reference */
                RWRY [0x72] = \RD6E /* External reference */
                RWRY [0x73] = \RD6F /* External reference */
                RWRY [0x74] = \RD70 /* External reference */
                RWRY [0x75] = \RD71 /* External reference */
                RWRY [0x76] = \RD72 /* External reference */
                RWRY [0x77] = \RD73 /* External reference */
                RWRY [0x78] = \RD74 /* External reference */
                RWRY [0x79] = \RD75 /* External reference */
                RWRY [0x7A] = \RD76 /* External reference */
                RWRY [0x7B] = \RD77 /* External reference */
                RWRY [0x7C] = \RD78 /* External reference */
                RWRY [0x7D] = \RD79 /* External reference */
                RWRY [0x7E] = \RD8A /* External reference */
                RWRY [0x7F] = \RD8B /* External reference */
                RWRY [0x80] = \RD8C /* External reference */
                RWRY [0x81] = \RD8D /* External reference */
                RWRY [0x82] = \RD8E /* External reference */
                RWRY [0x83] = \RD8F /* External reference */
                RWRY [0x84] = \RD90 /* External reference */
                RWRY [0x85] = \RD91 /* External reference */
                RWRY [0x86] = \RD92 /* External reference */
                RWRY [0x87] = \RD93 /* External reference */
                Return (RWRY) /* \_SB_.PC00.RP10.PXSX.RWRY */
            }

            Name (RWGY, Package (0x2D)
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
            Method (RWGS, 0, Serialized)
            {
                RWGY [Zero] = \GA20 /* External reference */
                RWGY [One] = \GA21 /* External reference */
                RWGY [0x02] = \GA22 /* External reference */
                RWGY [0x03] = \GA23 /* External reference */
                RWGY [0x04] = \GA24 /* External reference */
                RWGY [0x05] = \GA50 /* External reference */
                RWGY [0x06] = \GA51 /* External reference */
                RWGY [0x07] = \GA52 /* External reference */
                RWGY [0x08] = \GA53 /* External reference */
                RWGY [0x09] = \GA54 /* External reference */
                RWGY [0x0A] = \GA60 /* External reference */
                RWGY [0x0B] = \GA61 /* External reference */
                RWGY [0x0C] = \GA62 /* External reference */
                RWGY [0x0D] = \GA63 /* External reference */
                RWGY [0x0E] = \GA64 /* External reference */
                RWGY [0x0F] = \GB20 /* External reference */
                RWGY [0x10] = \GB21 /* External reference */
                RWGY [0x11] = \GB22 /* External reference */
                RWGY [0x12] = \GB23 /* External reference */
                RWGY [0x13] = \GB24 /* External reference */
                RWGY [0x14] = \GB50 /* External reference */
                RWGY [0x15] = \GB51 /* External reference */
                RWGY [0x16] = \GB52 /* External reference */
                RWGY [0x17] = \GB53 /* External reference */
                RWGY [0x18] = \GB54 /* External reference */
                RWGY [0x19] = \GB60 /* External reference */
                RWGY [0x1A] = \GB61 /* External reference */
                RWGY [0x1B] = \GB62 /* External reference */
                RWGY [0x1C] = \GB63 /* External reference */
                RWGY [0x1D] = \GB64 /* External reference */
                RWGY [0x1E] = \GC20 /* External reference */
                RWGY [0x1F] = \GC21 /* External reference */
                RWGY [0x20] = \GC22 /* External reference */
                RWGY [0x21] = \GC23 /* External reference */
                RWGY [0x22] = \GC24 /* External reference */
                RWGY [0x23] = \GC50 /* External reference */
                RWGY [0x24] = \GC51 /* External reference */
                RWGY [0x25] = \GC52 /* External reference */
                RWGY [0x26] = \GC53 /* External reference */
                RWGY [0x27] = \GC54 /* External reference */
                RWGY [0x28] = \GC60 /* External reference */
                RWGY [0x29] = \GC61 /* External reference */
                RWGY [0x2A] = \GC62 /* External reference */
                RWGY [0x2B] = \GC63 /* External reference */
                RWGY [0x2C] = \GC64 /* External reference */
                Return (RWGY) /* \_SB_.PC00.RP10.PXSX.RWGY */
            }

            Name (WTSY, Package (0x02)
            {
                One, 
                Package (0x13)
                {
                    0x07, 
                    One, 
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
                    Zero, 
                    Zero
                }
            })
            Method (WTAS, 0, Serialized)
            {
                DerefOf (WTSY [One]) [One] = \IWTS /* External reference */
                Return (WTSY) /* \_SB_.PC00.RP10.PXSX.WTSY */
            }

            Name (PPAY, Package (0x02)
            {
                0x02, 
                Package (0x18)
                {
                    0x07, 
                    0x80, 
                    0x18, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x18, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28
                }
            })
            Method (PPAG, 0, Serialized)
            {
                DerefOf (PPAY [One]) [One] = \DAGN /* External reference */
                DerefOf (PPAY [One]) [0x02] = \DAG1 /* External reference */
                DerefOf (PPAY [One]) [0x03] = \DAG2 /* External reference */
                DerefOf (PPAY [One]) [0x04] = \DAG3 /* External reference */
                DerefOf (PPAY [One]) [0x05] = \DAG4 /* External reference */
                DerefOf (PPAY [One]) [0x06] = \DAG5 /* External reference */
                DerefOf (PPAY [One]) [0x07] = \DAG6 /* External reference */
                DerefOf (PPAY [One]) [0x08] = \DAG7 /* External reference */
                DerefOf (PPAY [One]) [0x09] = \DAG8 /* External reference */
                DerefOf (PPAY [One]) [0x0A] = \DAG9 /* External reference */
                DerefOf (PPAY [One]) [0x0B] = \DAGA /* External reference */
                DerefOf (PPAY [One]) [0x0C] = \DAGB /* External reference */
                DerefOf (PPAY [One]) [0x0D] = \DAGC /* External reference */
                DerefOf (PPAY [One]) [0x0E] = \DAGD /* External reference */
                DerefOf (PPAY [One]) [0x0F] = \DAGE /* External reference */
                DerefOf (PPAY [One]) [0x10] = \DAGF /* External reference */
                DerefOf (PPAY [One]) [0x11] = \DAGG /* External reference */
                DerefOf (PPAY [One]) [0x12] = \DAGH /* External reference */
                DerefOf (PPAY [One]) [0x13] = \DAGI /* External reference */
                DerefOf (PPAY [One]) [0x14] = \DAGJ /* External reference */
                DerefOf (PPAY [One]) [0x15] = \DAGK /* External reference */
                DerefOf (PPAY [One]) [0x16] = \DAGL /* External reference */
                DerefOf (PPAY [One]) [0x17] = \DAGM /* External reference */
                Return (PPAY) /* \_SB_.PC00.RP10.PXSX.PPAY */
            }

            Method (_DSM, 4, Serialized)  // _DSM: Device-Specific Method
            {
                If ((Arg0 == ToUUID ("f21202bf-8f78-4dc6-a5b3-1f738e285ade") /* Unknown UUID */))
                {
                    If ((Arg2 == Zero))
                    {
                        If ((Arg1 == Zero))
                        {
                            Return (Buffer (0x02)
                            {
                                 0xDF, 0x00                                       // ..
                            })
                        }
                        Else
                        {
                            Return (Buffer (One)
                            {
                                 0x00                                             // .
                            })
                        }
                    }

                    If ((Arg2 == One))
                    {
                        Local0 = Zero
                        Return (Local0)
                    }

                    If ((Arg2 == 0x02))
                    {
                        Local0 = One
                        Return (Local0)
                    }

                    If ((Arg2 == 0x03))
                    {
                        Local0 = \WUHB /* External reference */
                        Return (Local0)
                    }

                    If ((Arg2 == 0x04))
                    {
                        Return (One)
                    }

                    If ((Arg2 == 0x06))
                    {
                        Return (Buffer (One)
                        {
                             0x0F                                             // .
                        })
                    }

                    If ((Arg2 == 0x07))
                    {
                        Local0 = \IWDU /* External reference */
                        Return (Local0)
                    }

                    Return (Zero)
                }
                ElseIf ((Arg0 == ToUUID ("d2a8c3e8-4b69-4f00-82bd-fe8607803aa7") /* Unknown UUID */))
                {
                    If ((Arg2 == Zero))
                    {
                        If ((Arg1 == Zero))
                        {
                            Return (Buffer (One)
                            {
                                 0x7F                                             // .
                            })
                        }
                        Else
                        {
                            Return (Buffer (One)
                            {
                                 0x00                                             // .
                            })
                        }
                    }

                    If ((Arg2 == One))
                    {
                        Local0 = Zero
                        Return (Local0)
                    }

                    If ((Arg2 == 0x02))
                    {
                        Local0 = One
                        Return (Local0)
                    }

                    If ((Arg2 == 0x03))
                    {
                        Local0 = \RDF3 /* External reference */
                        Return (Local0)
                    }

                    If ((Arg2 == 0x04))
                    {
                        Local0 = R6PQ ()
                        Return (Local0)
                    }

                    If ((Arg2 == 0x05))
                    {
                        Local0 = Zero
                        Return (Local0)
                    }

                    If ((Arg2 == 0x06))
                    {
                        Local0 = \RDF6 /* External reference */
                        Return (Local0)
                    }

                    Return (Zero)
                }
                Else
                {
                    Return (Buffer (One)
                    {
                         0x00                                             // .
                    })
                }
            }

            Name (R6PC, Buffer (0x2E)
            {
                /* 0000 */  0x00, 0xE0, 0x4C, 0x00, 0x00, 0x00, 0x00, 0x00,  // ..L.....
                /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                /* 0010 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                /* 0018 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                /* 0020 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                /* 0028 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00               // ......
            })
            Method (R6PQ, 0, Serialized)
            {
                R6PC [0x04] = \R6CM /* External reference */
                R6PC [0x05] = \R6CC /* External reference */
                R6PC [0x06] = \R601 /* External reference */
                R6PC [0x07] = \R602 /* External reference */
                R6PC [0x08] = \R603 /* External reference */
                R6PC [0x09] = \R604 /* External reference */
                R6PC [0x0A] = \R605 /* External reference */
                R6PC [0x0B] = \R606 /* External reference */
                R6PC [0x0C] = \R607 /* External reference */
                R6PC [0x0D] = \R608 /* External reference */
                R6PC [0x0E] = \R609 /* External reference */
                R6PC [0x0F] = \R610 /* External reference */
                R6PC [0x10] = \R611 /* External reference */
                R6PC [0x11] = \R612 /* External reference */
                R6PC [0x12] = \R613 /* External reference */
                R6PC [0x13] = \R614 /* External reference */
                R6PC [0x14] = \R615 /* External reference */
                R6PC [0x15] = \R616 /* External reference */
                R6PC [0x16] = \R617 /* External reference */
                R6PC [0x17] = \R618 /* External reference */
                R6PC [0x18] = \R619 /* External reference */
                R6PC [0x19] = \R620 /* External reference */
                R6PC [0x1A] = \R621 /* External reference */
                R6PC [0x1B] = \R622 /* External reference */
                R6PC [0x1C] = \R623 /* External reference */
                R6PC [0x1D] = \R624 /* External reference */
                R6PC [0x1E] = \R625 /* External reference */
                R6PC [0x1F] = \R626 /* External reference */
                R6PC [0x20] = \R627 /* External reference */
                R6PC [0x21] = \R628 /* External reference */
                R6PC [0x22] = \R629 /* External reference */
                R6PC [0x23] = \R630 /* External reference */
                R6PC [0x24] = \R631 /* External reference */
                R6PC [0x25] = \R632 /* External reference */
                R6PC [0x26] = \R633 /* External reference */
                R6PC [0x27] = \R634 /* External reference */
                R6PC [0x28] = \R635 /* External reference */
                R6PC [0x29] = \R636 /* External reference */
                R6PC [0x2A] = \R637 /* External reference */
                R6PC [0x2B] = \R638 /* External reference */
                R6PC [0x2C] = \R639 /* External reference */
                R6PC [0x2D] = \R640 /* External reference */
                Return (R6PC) /* \_SB_.PC00.RP10.PXSX.R6PC */
            }
        }
    }

    If ((CRFP == One))
    {
        Scope (\_SB.PC00.CNVW)
        {
            OperationRegion (RPWL, PCI_Config, Zero, 0x10)
            Field (RPWL, AnyAcc, NoLock, Preserve)
            {
                VNID,   16
            }

            Name (WRDX, Package (0x03)
            {
                Zero, 
                Package (0x02)
                {
                    0x80000000, 
                    0x8000
                }, 

                Package (0x02)
                {
                    0x80000000, 
                    0x8000
                }
            })
            Method (WRDD, 0, Serialized)
            {
                DerefOf (WRDX [One]) [Zero] = 0x07
                DerefOf (WRDX [One]) [One] = \WRD1 /* External reference */
                DerefOf (WRDX [0x02]) [Zero] = 0x10
                DerefOf (WRDX [0x02]) [One] = \WRD2 /* External reference */
                Return (WRDX) /* \_SB_.PC00.CNVW.WRDX */
            }

            Name (WRDY, Package (0x02)
            {
                One, 
                Package (0x2E)
                {
                    0x07, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80
                }
            })
            Name (WRDR, Package (0x17)
            {
                0x48, 
                0x50, 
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
                Zero, 
                Zero, 
                Zero, 
                Zero, 
                Zero, 
                Zero
            })
            Method (WRDS, 0, Serialized)
            {
                DerefOf (WRDY [One]) [One] = \WTXN /* External reference */
                DerefOf (WRDY [One]) [0x02] = \WTX0 /* External reference */
                DerefOf (WRDY [One]) [0x03] = \WTX1 /* External reference */
                DerefOf (WRDY [One]) [0x04] = \WTX2 /* External reference */
                DerefOf (WRDY [One]) [0x05] = \WTX3 /* External reference */
                DerefOf (WRDY [One]) [0x06] = \WTX4 /* External reference */
                DerefOf (WRDY [One]) [0x07] = \WTX5 /* External reference */
                DerefOf (WRDY [One]) [0x08] = \WTX6 /* External reference */
                DerefOf (WRDY [One]) [0x09] = \WTX7 /* External reference */
                DerefOf (WRDY [One]) [0x0A] = \WTX8 /* External reference */
                DerefOf (WRDY [One]) [0x0B] = \WTX9 /* External reference */
                DerefOf (WRDY [One]) [0x0C] = \WTXA /* External reference */
                DerefOf (WRDY [One]) [0x0D] = \WTXB /* External reference */
                DerefOf (WRDY [One]) [0x0E] = \WTXC /* External reference */
                DerefOf (WRDY [One]) [0x0F] = \WTXD /* External reference */
                DerefOf (WRDY [One]) [0x10] = \WTXE /* External reference */
                DerefOf (WRDY [One]) [0x11] = \WTXF /* External reference */
                DerefOf (WRDY [One]) [0x12] = \WTXG /* External reference */
                DerefOf (WRDY [One]) [0x13] = \WTXH /* External reference */
                DerefOf (WRDY [One]) [0x14] = \WTXI /* External reference */
                DerefOf (WRDY [One]) [0x15] = \WTXJ /* External reference */
                DerefOf (WRDY [One]) [0x16] = \WTXK /* External reference */
                DerefOf (WRDY [One]) [0x17] = \WTXL /* External reference */
                WRDR [0x02] = \RTXE /* External reference */
                WRDR [0x03] = \RT00 /* External reference */
                WRDR [0x04] = \RT01 /* External reference */
                WRDR [0x05] = \RT02 /* External reference */
                WRDR [0x06] = \RT03 /* External reference */
                WRDR [0x07] = \RT04 /* External reference */
                WRDR [0x08] = \RT05 /* External reference */
                WRDR [0x09] = \RT06 /* External reference */
                WRDR [0x0A] = \RT07 /* External reference */
                WRDR [0x0B] = \RT08 /* External reference */
                WRDR [0x0C] = \RT09 /* External reference */
                WRDR [0x0D] = \RT10 /* External reference */
                WRDR [0x0E] = \RT11 /* External reference */
                WRDR [0x0F] = \RT12 /* External reference */
                WRDR [0x10] = \RT13 /* External reference */
                WRDR [0x11] = \RT14 /* External reference */
                WRDR [0x12] = \RT15 /* External reference */
                WRDR [0x13] = \RT16 /* External reference */
                WRDR [0x14] = \RT17 /* External reference */
                WRDR [0x15] = \RT18 /* External reference */
                WRDR [0x16] = \RT19 /* External reference */
                If (CondRefOf (VNID))
                {
                    Switch (ToInteger (VNID))
                    {
                        Case (0x8086)
                        {
                            Return (WRDY) /* \_SB_.PC00.CNVW.WRDY */
                        }
                        Case (0x10EC)
                        {
                            Return (WRDR) /* \_SB_.PC00.CNVW.WRDR */
                        }
                        Default
                        {
                            Return (WRDY) /* \_SB_.PC00.CNVW.WRDY */
                        }

                    }
                }
            }

            Name (EWRY, Package (0x02)
            {
                One, 
                Package (0x87)
                {
                    0x07, 
                    0x80, 
                    0x03, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80
                }
            })
            Method (EWRD, 0, Serialized)
            {
                DerefOf (EWRY [One]) [One] = \DWRS /* External reference */
                DerefOf (EWRY [One]) [0x02] = \DWNS /* External reference */
                DerefOf (EWRY [One]) [0x03] = \DS21 /* External reference */
                DerefOf (EWRY [One]) [0x04] = \DS22 /* External reference */
                DerefOf (EWRY [One]) [0x05] = \DS23 /* External reference */
                DerefOf (EWRY [One]) [0x06] = \DS24 /* External reference */
                DerefOf (EWRY [One]) [0x07] = \DS25 /* External reference */
                DerefOf (EWRY [One]) [0x08] = \DS26 /* External reference */
                DerefOf (EWRY [One]) [0x09] = \DS27 /* External reference */
                DerefOf (EWRY [One]) [0x0A] = \DS28 /* External reference */
                DerefOf (EWRY [One]) [0x0B] = \DS29 /* External reference */
                DerefOf (EWRY [One]) [0x0C] = \DS2A /* External reference */
                DerefOf (EWRY [One]) [0x0D] = \DS2B /* External reference */
                DerefOf (EWRY [One]) [0x0E] = \DS2C /* External reference */
                DerefOf (EWRY [One]) [0x0F] = \DS2D /* External reference */
                DerefOf (EWRY [One]) [0x10] = \DS2E /* External reference */
                DerefOf (EWRY [One]) [0x11] = \DS2F /* External reference */
                DerefOf (EWRY [One]) [0x12] = \DS2G /* External reference */
                DerefOf (EWRY [One]) [0x13] = \DS2H /* External reference */
                DerefOf (EWRY [One]) [0x14] = \DS2I /* External reference */
                DerefOf (EWRY [One]) [0x15] = \DS2J /* External reference */
                DerefOf (EWRY [One]) [0x16] = \DS2K /* External reference */
                DerefOf (EWRY [One]) [0x17] = \DS2L /* External reference */
                DerefOf (EWRY [One]) [0x18] = \DS2M /* External reference */
                DerefOf (EWRY [One]) [0x19] = \DS31 /* External reference */
                DerefOf (EWRY [One]) [0x1A] = \DS32 /* External reference */
                DerefOf (EWRY [One]) [0x1B] = \DS33 /* External reference */
                DerefOf (EWRY [One]) [0x1C] = \DS34 /* External reference */
                DerefOf (EWRY [One]) [0x1D] = \DS35 /* External reference */
                DerefOf (EWRY [One]) [0x1E] = \DS36 /* External reference */
                DerefOf (EWRY [One]) [0x1F] = \DS37 /* External reference */
                DerefOf (EWRY [One]) [0x20] = \DS38 /* External reference */
                DerefOf (EWRY [One]) [0x21] = \DS39 /* External reference */
                DerefOf (EWRY [One]) [0x22] = \DS3A /* External reference */
                DerefOf (EWRY [One]) [0x23] = \DS3B /* External reference */
                DerefOf (EWRY [One]) [0x24] = \DS3C /* External reference */
                DerefOf (EWRY [One]) [0x25] = \DS3D /* External reference */
                DerefOf (EWRY [One]) [0x26] = \DS3E /* External reference */
                DerefOf (EWRY [One]) [0x27] = \DS3F /* External reference */
                DerefOf (EWRY [One]) [0x28] = \DS3G /* External reference */
                DerefOf (EWRY [One]) [0x29] = \DS3H /* External reference */
                DerefOf (EWRY [One]) [0x2A] = \DS3I /* External reference */
                DerefOf (EWRY [One]) [0x2B] = \DS3J /* External reference */
                DerefOf (EWRY [One]) [0x2C] = \DS3K /* External reference */
                DerefOf (EWRY [One]) [0x2D] = \DS3L /* External reference */
                DerefOf (EWRY [One]) [0x2E] = \DS3M /* External reference */
                DerefOf (EWRY [One]) [0x2F] = \DS41 /* External reference */
                DerefOf (EWRY [One]) [0x30] = \DS42 /* External reference */
                DerefOf (EWRY [One]) [0x31] = \DS43 /* External reference */
                DerefOf (EWRY [One]) [0x32] = \DS44 /* External reference */
                DerefOf (EWRY [One]) [0x33] = \DS45 /* External reference */
                DerefOf (EWRY [One]) [0x34] = \DS46 /* External reference */
                DerefOf (EWRY [One]) [0x35] = \DS47 /* External reference */
                DerefOf (EWRY [One]) [0x36] = \DS48 /* External reference */
                DerefOf (EWRY [One]) [0x37] = \DS49 /* External reference */
                DerefOf (EWRY [One]) [0x38] = \DS4A /* External reference */
                DerefOf (EWRY [One]) [0x39] = \DS4B /* External reference */
                DerefOf (EWRY [One]) [0x3A] = \DS4C /* External reference */
                DerefOf (EWRY [One]) [0x3B] = \DS4D /* External reference */
                DerefOf (EWRY [One]) [0x3C] = \DS4E /* External reference */
                DerefOf (EWRY [One]) [0x3D] = \DS4F /* External reference */
                DerefOf (EWRY [One]) [0x3E] = \DS4G /* External reference */
                DerefOf (EWRY [One]) [0x3F] = \DS4H /* External reference */
                DerefOf (EWRY [One]) [0x40] = \DS4I /* External reference */
                DerefOf (EWRY [One]) [0x41] = \DS4J /* External reference */
                DerefOf (EWRY [One]) [0x42] = \DS4K /* External reference */
                DerefOf (EWRY [One]) [0x43] = \DS4L /* External reference */
                DerefOf (EWRY [One]) [0x44] = \DS4M /* External reference */
                Return (EWRY) /* \_SB_.PC00.CNVW.EWRY */
            }

            Name (WGDY, Package (0x02)
            {
                0x02, 
                Package (0x1C)
                {
                    0x07, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80
                }
            })
            Method (WGDS, 0, Serialized)
            {
                DerefOf (WGDY [One]) [One] = \NF2M /* External reference */
                DerefOf (WGDY [One]) [0x02] = \NF2A /* External reference */
                DerefOf (WGDY [One]) [0x03] = \NF2B /* External reference */
                DerefOf (WGDY [One]) [0x04] = \NF5M /* External reference */
                DerefOf (WGDY [One]) [0x05] = \NF5A /* External reference */
                DerefOf (WGDY [One]) [0x06] = \NF5B /* External reference */
                DerefOf (WGDY [One]) [0x07] = \NF6M /* External reference */
                DerefOf (WGDY [One]) [0x08] = \NF6A /* External reference */
                DerefOf (WGDY [One]) [0x09] = \NF6B /* External reference */
                DerefOf (WGDY [One]) [0x0A] = \NJ2M /* External reference */
                DerefOf (WGDY [One]) [0x0B] = \NJ2A /* External reference */
                DerefOf (WGDY [One]) [0x0C] = \NJ2B /* External reference */
                DerefOf (WGDY [One]) [0x0D] = \NJ5M /* External reference */
                DerefOf (WGDY [One]) [0x0E] = \NJ5A /* External reference */
                DerefOf (WGDY [One]) [0x0F] = \NJ5B /* External reference */
                DerefOf (WGDY [One]) [0x10] = \NJ6M /* External reference */
                DerefOf (WGDY [One]) [0x11] = \NJ6A /* External reference */
                DerefOf (WGDY [One]) [0x12] = \NJ6B /* External reference */
                DerefOf (WGDY [One]) [0x13] = \NR2M /* External reference */
                DerefOf (WGDY [One]) [0x14] = \NR2A /* External reference */
                DerefOf (WGDY [One]) [0x15] = \NR2B /* External reference */
                DerefOf (WGDY [One]) [0x16] = \NR5M /* External reference */
                DerefOf (WGDY [One]) [0x17] = \NR5A /* External reference */
                DerefOf (WGDY [One]) [0x18] = \NR5B /* External reference */
                DerefOf (WGDY [One]) [0x19] = \NR6M /* External reference */
                DerefOf (WGDY [One]) [0x1A] = \NR6A /* External reference */
                DerefOf (WGDY [One]) [0x1B] = \NR6B /* External reference */
                Return (WGDY) /* \_SB_.PC00.CNVW.WGDY */
            }

            Name (RWRY, Package (0x88)
            {
                0x48, 
                0x50, 
                0x02, 
                0x02, 
                0x14, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x14, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x14, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x14, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x14, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x14, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x14, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x14, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x14, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x14, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x14, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x14, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12, 
                0x12
            })
            Method (RWRD, 0, Serialized)
            {
                RWRY [0x02] = \RDSE /* External reference */
                RWRY [0x03] = \RDSS /* External reference */
                RWRY [0x04] = \RD00 /* External reference */
                RWRY [0x05] = \RD01 /* External reference */
                RWRY [0x06] = \RD02 /* External reference */
                RWRY [0x07] = \RD03 /* External reference */
                RWRY [0x08] = \RD04 /* External reference */
                RWRY [0x09] = \RD05 /* External reference */
                RWRY [0x0A] = \RD06 /* External reference */
                RWRY [0x0B] = \RD07 /* External reference */
                RWRY [0x0C] = \RD08 /* External reference */
                RWRY [0x0D] = \RD09 /* External reference */
                RWRY [0x0E] = \RD0A /* External reference */
                RWRY [0x0F] = \RD0B /* External reference */
                RWRY [0x10] = \RD0C /* External reference */
                RWRY [0x11] = \RD0D /* External reference */
                RWRY [0x12] = \RD0E /* External reference */
                RWRY [0x13] = \RD0F /* External reference */
                RWRY [0x14] = \RD10 /* External reference */
                RWRY [0x15] = \RD11 /* External reference */
                RWRY [0x16] = \RD12 /* External reference */
                RWRY [0x17] = \RD13 /* External reference */
                RWRY [0x18] = \RD14 /* External reference */
                RWRY [0x19] = \RD15 /* External reference */
                RWRY [0x1A] = \RD16 /* External reference */
                RWRY [0x1B] = \RD17 /* External reference */
                RWRY [0x1C] = \RD18 /* External reference */
                RWRY [0x1D] = \RD19 /* External reference */
                RWRY [0x1E] = \RD1A /* External reference */
                RWRY [0x1F] = \RD1B /* External reference */
                RWRY [0x20] = \RD1C /* External reference */
                RWRY [0x21] = \RD1D /* External reference */
                RWRY [0x22] = \RD1E /* External reference */
                RWRY [0x23] = \RD1F /* External reference */
                RWRY [0x24] = \RD20 /* External reference */
                RWRY [0x25] = \RD21 /* External reference */
                RWRY [0x26] = \RD22 /* External reference */
                RWRY [0x27] = \RD23 /* External reference */
                RWRY [0x28] = \RD24 /* External reference */
                RWRY [0x29] = \RD25 /* External reference */
                RWRY [0x2A] = \RD26 /* External reference */
                RWRY [0x2B] = \RD27 /* External reference */
                RWRY [0x2C] = \RD28 /* External reference */
                RWRY [0x2D] = \RD29 /* External reference */
                RWRY [0x2E] = \RD2A /* External reference */
                RWRY [0x2F] = \RD2B /* External reference */
                RWRY [0x30] = \RD2C /* External reference */
                RWRY [0x31] = \RD2D /* External reference */
                RWRY [0x32] = \RD2E /* External reference */
                RWRY [0x33] = \RD2F /* External reference */
                RWRY [0x34] = \RD30 /* External reference */
                RWRY [0x35] = \RD31 /* External reference */
                RWRY [0x36] = \RD32 /* External reference */
                RWRY [0x37] = \RD33 /* External reference */
                RWRY [0x38] = \RD34 /* External reference */
                RWRY [0x39] = \RD35 /* External reference */
                RWRY [0x3A] = \RD36 /* External reference */
                RWRY [0x3B] = \RD37 /* External reference */
                RWRY [0x3C] = \RD38 /* External reference */
                RWRY [0x3D] = \RD39 /* External reference */
                RWRY [0x3E] = \RD3A /* External reference */
                RWRY [0x3F] = \RD3B /* External reference */
                RWRY [0x40] = \RD3C /* External reference */
                RWRY [0x41] = \RD3D /* External reference */
                RWRY [0x42] = \RD3E /* External reference */
                RWRY [0x43] = \RD3F /* External reference */
                RWRY [0x44] = \RD40 /* External reference */
                RWRY [0x45] = \RD41 /* External reference */
                RWRY [0x46] = \RD42 /* External reference */
                RWRY [0x47] = \RD43 /* External reference */
                RWRY [0x48] = \RD44 /* External reference */
                RWRY [0x49] = \RD45 /* External reference */
                RWRY [0x4A] = \RD46 /* External reference */
                RWRY [0x4B] = \RD47 /* External reference */
                RWRY [0x4C] = \RD48 /* External reference */
                RWRY [0x4D] = \RD49 /* External reference */
                RWRY [0x4E] = \RD4A /* External reference */
                RWRY [0x4F] = \RD4B /* External reference */
                RWRY [0x50] = \RD4C /* External reference */
                RWRY [0x51] = \RD4D /* External reference */
                RWRY [0x52] = \RD4E /* External reference */
                RWRY [0x53] = \RD4F /* External reference */
                RWRY [0x54] = \RD50 /* External reference */
                RWRY [0x55] = \RD51 /* External reference */
                RWRY [0x56] = \RD52 /* External reference */
                RWRY [0x57] = \RD53 /* External reference */
                RWRY [0x58] = \RD54 /* External reference */
                RWRY [0x59] = \RD55 /* External reference */
                RWRY [0x5A] = \RD56 /* External reference */
                RWRY [0x5B] = \RD57 /* External reference */
                RWRY [0x5C] = \RD58 /* External reference */
                RWRY [0x5D] = \RD59 /* External reference */
                RWRY [0x5E] = \RD5A /* External reference */
                RWRY [0x5F] = \RD5B /* External reference */
                RWRY [0x60] = \RD5C /* External reference */
                RWRY [0x61] = \RD5D /* External reference */
                RWRY [0x62] = \RD5E /* External reference */
                RWRY [0x63] = \RD5F /* External reference */
                RWRY [0x64] = \RD60 /* External reference */
                RWRY [0x65] = \RD61 /* External reference */
                RWRY [0x66] = \RD62 /* External reference */
                RWRY [0x67] = \RD63 /* External reference */
                RWRY [0x68] = \RD64 /* External reference */
                RWRY [0x69] = \RD65 /* External reference */
                RWRY [0x6A] = \RD66 /* External reference */
                RWRY [0x6B] = \RD67 /* External reference */
                RWRY [0x6C] = \RD68 /* External reference */
                RWRY [0x6D] = \RD69 /* External reference */
                RWRY [0x6E] = \RD6A /* External reference */
                RWRY [0x6F] = \RD6B /* External reference */
                RWRY [0x70] = \RD6C /* External reference */
                RWRY [0x71] = \RD6D /* External reference */
                RWRY [0x72] = \RD6E /* External reference */
                RWRY [0x73] = \RD6F /* External reference */
                RWRY [0x74] = \RD70 /* External reference */
                RWRY [0x75] = \RD71 /* External reference */
                RWRY [0x76] = \RD72 /* External reference */
                RWRY [0x77] = \RD73 /* External reference */
                RWRY [0x78] = \RD74 /* External reference */
                RWRY [0x79] = \RD75 /* External reference */
                RWRY [0x7A] = \RD76 /* External reference */
                RWRY [0x7B] = \RD77 /* External reference */
                RWRY [0x7C] = \RD78 /* External reference */
                RWRY [0x7D] = \RD79 /* External reference */
                RWRY [0x7E] = \RD8A /* External reference */
                RWRY [0x7F] = \RD8B /* External reference */
                RWRY [0x80] = \RD8C /* External reference */
                RWRY [0x81] = \RD8D /* External reference */
                RWRY [0x82] = \RD8E /* External reference */
                RWRY [0x83] = \RD8F /* External reference */
                RWRY [0x84] = \RD90 /* External reference */
                RWRY [0x85] = \RD91 /* External reference */
                RWRY [0x86] = \RD92 /* External reference */
                RWRY [0x87] = \RD93 /* External reference */
                Return (RWRY) /* \_SB_.PC00.CNVW.RWRY */
            }

            Name (RWGY, Package (0x2D)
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
            Method (RWGS, 0, Serialized)
            {
                RWGY [Zero] = \GA20 /* External reference */
                RWGY [One] = \GA21 /* External reference */
                RWGY [0x02] = \GA22 /* External reference */
                RWGY [0x03] = \GA23 /* External reference */
                RWGY [0x04] = \GA24 /* External reference */
                RWGY [0x05] = \GA50 /* External reference */
                RWGY [0x06] = \GA51 /* External reference */
                RWGY [0x07] = \GA52 /* External reference */
                RWGY [0x08] = \GA53 /* External reference */
                RWGY [0x09] = \GA54 /* External reference */
                RWGY [0x0A] = \GA60 /* External reference */
                RWGY [0x0B] = \GA61 /* External reference */
                RWGY [0x0C] = \GA62 /* External reference */
                RWGY [0x0D] = \GA63 /* External reference */
                RWGY [0x0E] = \GA64 /* External reference */
                RWGY [0x0F] = \GB20 /* External reference */
                RWGY [0x10] = \GB21 /* External reference */
                RWGY [0x11] = \GB22 /* External reference */
                RWGY [0x12] = \GB23 /* External reference */
                RWGY [0x13] = \GB24 /* External reference */
                RWGY [0x14] = \GB50 /* External reference */
                RWGY [0x15] = \GB51 /* External reference */
                RWGY [0x16] = \GB52 /* External reference */
                RWGY [0x17] = \GB53 /* External reference */
                RWGY [0x18] = \GB54 /* External reference */
                RWGY [0x19] = \GB60 /* External reference */
                RWGY [0x1A] = \GB61 /* External reference */
                RWGY [0x1B] = \GB62 /* External reference */
                RWGY [0x1C] = \GB63 /* External reference */
                RWGY [0x1D] = \GB64 /* External reference */
                RWGY [0x1E] = \GC20 /* External reference */
                RWGY [0x1F] = \GC21 /* External reference */
                RWGY [0x20] = \GC22 /* External reference */
                RWGY [0x21] = \GC23 /* External reference */
                RWGY [0x22] = \GC24 /* External reference */
                RWGY [0x23] = \GC50 /* External reference */
                RWGY [0x24] = \GC51 /* External reference */
                RWGY [0x25] = \GC52 /* External reference */
                RWGY [0x26] = \GC53 /* External reference */
                RWGY [0x27] = \GC54 /* External reference */
                RWGY [0x28] = \GC60 /* External reference */
                RWGY [0x29] = \GC61 /* External reference */
                RWGY [0x2A] = \GC62 /* External reference */
                RWGY [0x2B] = \GC63 /* External reference */
                RWGY [0x2C] = \GC64 /* External reference */
                Return (RWGY) /* \_SB_.PC00.CNVW.RWGY */
            }

            Name (WTSY, Package (0x02)
            {
                One, 
                Package (0x13)
                {
                    0x07, 
                    One, 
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
                    Zero, 
                    Zero
                }
            })
            Method (WTAS, 0, Serialized)
            {
                DerefOf (WTSY [One]) [One] = \IWTS /* External reference */
                Return (WTSY) /* \_SB_.PC00.CNVW.WTSY */
            }

            Name (PPAY, Package (0x02)
            {
                0x02, 
                Package (0x18)
                {
                    0x07, 
                    0x80, 
                    0x18, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x18, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28, 
                    0x28
                }
            })
            Method (PPAG, 0, Serialized)
            {
                DerefOf (PPAY [One]) [One] = \DAGN /* External reference */
                DerefOf (PPAY [One]) [0x02] = \DAG1 /* External reference */
                DerefOf (PPAY [One]) [0x03] = \DAG2 /* External reference */
                DerefOf (PPAY [One]) [0x04] = \DAG3 /* External reference */
                DerefOf (PPAY [One]) [0x05] = \DAG4 /* External reference */
                DerefOf (PPAY [One]) [0x06] = \DAG5 /* External reference */
                DerefOf (PPAY [One]) [0x07] = \DAG6 /* External reference */
                DerefOf (PPAY [One]) [0x08] = \DAG7 /* External reference */
                DerefOf (PPAY [One]) [0x09] = \DAG8 /* External reference */
                DerefOf (PPAY [One]) [0x0A] = \DAG9 /* External reference */
                DerefOf (PPAY [One]) [0x0B] = \DAGA /* External reference */
                DerefOf (PPAY [One]) [0x0C] = \DAGB /* External reference */
                DerefOf (PPAY [One]) [0x0D] = \DAGC /* External reference */
                DerefOf (PPAY [One]) [0x0E] = \DAGD /* External reference */
                DerefOf (PPAY [One]) [0x0F] = \DAGE /* External reference */
                DerefOf (PPAY [One]) [0x10] = \DAGF /* External reference */
                DerefOf (PPAY [One]) [0x11] = \DAGG /* External reference */
                DerefOf (PPAY [One]) [0x12] = \DAGH /* External reference */
                DerefOf (PPAY [One]) [0x13] = \DAGI /* External reference */
                DerefOf (PPAY [One]) [0x14] = \DAGJ /* External reference */
                DerefOf (PPAY [One]) [0x15] = \DAGK /* External reference */
                DerefOf (PPAY [One]) [0x16] = \DAGL /* External reference */
                DerefOf (PPAY [One]) [0x17] = \DAGM /* External reference */
                Return (PPAY) /* \_SB_.PC00.CNVW.PPAY */
            }

            Method (_DSM, 4, Serialized)  // _DSM: Device-Specific Method
            {
                If ((Arg0 == ToUUID ("f21202bf-8f78-4dc6-a5b3-1f738e285ade") /* Unknown UUID */))
                {
                    If ((Arg2 == Zero))
                    {
                        If ((Arg1 == Zero))
                        {
                            Return (Buffer (0x02)
                            {
                                 0xDF, 0x00                                       // ..
                            })
                        }
                        Else
                        {
                            Return (Buffer (One)
                            {
                                 0x00                                             // .
                            })
                        }
                    }

                    If ((Arg2 == One))
                    {
                        Local0 = Zero
                        Return (Local0)
                    }

                    If ((Arg2 == 0x02))
                    {
                        Local0 = One
                        Return (Local0)
                    }

                    If ((Arg2 == 0x03))
                    {
                        Local0 = \WUHB /* External reference */
                        Return (Local0)
                    }

                    If ((Arg2 == 0x04))
                    {
                        Return (One)
                    }

                    If ((Arg2 == 0x06))
                    {
                        Return (Buffer (One)
                        {
                             0x0F                                             // .
                        })
                    }

                    If ((Arg2 == 0x07))
                    {
                        Local0 = \IWDU /* External reference */
                        Return (Local0)
                    }

                    Return (Zero)
                }
                ElseIf ((Arg0 == ToUUID ("d2a8c3e8-4b69-4f00-82bd-fe8607803aa7") /* Unknown UUID */))
                {
                    If ((Arg2 == Zero))
                    {
                        If ((Arg1 == Zero))
                        {
                            Return (Buffer (One)
                            {
                                 0x7F                                             // .
                            })
                        }
                        Else
                        {
                            Return (Buffer (One)
                            {
                                 0x00                                             // .
                            })
                        }
                    }

                    If ((Arg2 == One))
                    {
                        Local0 = Zero
                        Return (Local0)
                    }

                    If ((Arg2 == 0x02))
                    {
                        Local0 = One
                        Return (Local0)
                    }

                    If ((Arg2 == 0x03))
                    {
                        Local0 = \RDF3 /* External reference */
                        Return (Local0)
                    }

                    If ((Arg2 == 0x04))
                    {
                        Local0 = R6PQ ()
                        Return (Local0)
                    }

                    If ((Arg2 == 0x05))
                    {
                        Local0 = Zero
                        Return (Local0)
                    }

                    If ((Arg2 == 0x06))
                    {
                        Local0 = \RDF6 /* External reference */
                        Return (Local0)
                    }

                    Return (Zero)
                }
                Else
                {
                    Return (Buffer (One)
                    {
                         0x00                                             // .
                    })
                }
            }

            Name (R6PC, Buffer (0x2E)
            {
                /* 0000 */  0x00, 0xE0, 0x4C, 0x00, 0x00, 0x00, 0x00, 0x00,  // ..L.....
                /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                /* 0010 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                /* 0018 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                /* 0020 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                /* 0028 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00               // ......
            })
            Method (R6PQ, 0, Serialized)
            {
                R6PC [0x04] = \R6CM /* External reference */
                R6PC [0x05] = \R6CC /* External reference */
                R6PC [0x06] = \R601 /* External reference */
                R6PC [0x07] = \R602 /* External reference */
                R6PC [0x08] = \R603 /* External reference */
                R6PC [0x09] = \R604 /* External reference */
                R6PC [0x0A] = \R605 /* External reference */
                R6PC [0x0B] = \R606 /* External reference */
                R6PC [0x0C] = \R607 /* External reference */
                R6PC [0x0D] = \R608 /* External reference */
                R6PC [0x0E] = \R609 /* External reference */
                R6PC [0x0F] = \R610 /* External reference */
                R6PC [0x10] = \R611 /* External reference */
                R6PC [0x11] = \R612 /* External reference */
                R6PC [0x12] = \R613 /* External reference */
                R6PC [0x13] = \R614 /* External reference */
                R6PC [0x14] = \R615 /* External reference */
                R6PC [0x15] = \R616 /* External reference */
                R6PC [0x16] = \R617 /* External reference */
                R6PC [0x17] = \R618 /* External reference */
                R6PC [0x18] = \R619 /* External reference */
                R6PC [0x19] = \R620 /* External reference */
                R6PC [0x1A] = \R621 /* External reference */
                R6PC [0x1B] = \R622 /* External reference */
                R6PC [0x1C] = \R623 /* External reference */
                R6PC [0x1D] = \R624 /* External reference */
                R6PC [0x1E] = \R625 /* External reference */
                R6PC [0x1F] = \R626 /* External reference */
                R6PC [0x20] = \R627 /* External reference */
                R6PC [0x21] = \R628 /* External reference */
                R6PC [0x22] = \R629 /* External reference */
                R6PC [0x23] = \R630 /* External reference */
                R6PC [0x24] = \R631 /* External reference */
                R6PC [0x25] = \R632 /* External reference */
                R6PC [0x26] = \R633 /* External reference */
                R6PC [0x27] = \R634 /* External reference */
                R6PC [0x28] = \R635 /* External reference */
                R6PC [0x29] = \R636 /* External reference */
                R6PC [0x2A] = \R637 /* External reference */
                R6PC [0x2B] = \R638 /* External reference */
                R6PC [0x2C] = \R639 /* External reference */
                R6PC [0x2D] = \R640 /* External reference */
                Return (R6PC) /* \_SB_.PC00.CNVW.R6PC */
            }
        }
    }

    Scope (\_SB.PC00)
    {
        Method (WHIT, 0, NotSerialized)
        {
            Return (Package (0x01)
            {
                Package (0x05)
                {
                    "*?", 
                    "*?", 
                    Zero, 
                    0x02, 
                    0x02
                }
            })
        }

        Method (SELF, 0, NotSerialized)
        {
            Return (Package (0x02)
            {
                "PcOemId", 
                "PcSkuId"
            })
        }
    }

    If (((\_SB.PC00.RP10.PXSX.WIST () || \_SB.PC00.RP10.PXSX.RWST ()) || (CRFP == One)))
    {
        Scope (\_SB.PC00.XHCI.RHUB.HS10)
        {
            Name (BRDY, Package (0x02)
            {
                One, 
                Package (0x0A)
                {
                    0x12, 
                    One, 
                    Zero, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80, 
                    0x80
                }
            })
            Method (BRDS, 0, Serialized)
            {
                DerefOf (BRDY [One]) [One] = \BSRE /* External reference */
                DerefOf (BRDY [One]) [0x02] = \BSIP /* External reference */
                DerefOf (BRDY [One]) [0x03] = \BS24 /* External reference */
                DerefOf (BRDY [One]) [0x04] = \BSBR /* External reference */
                DerefOf (BRDY [One]) [0x05] = \BSE2 /* External reference */
                DerefOf (BRDY [One]) [0x06] = \BSE3 /* External reference */
                DerefOf (BRDY [One]) [0x07] = \BSLE /* External reference */
                DerefOf (BRDY [One]) [0x08] = \BSL2 /* External reference */
                DerefOf (BRDY [One]) [0x09] = \BSLR /* External reference */
                Return (BRDY) /* \_SB_.PC00.XHCI.RHUB.HS10.BRDY */
            }

            Method (_DSM, 4, Serialized)  // _DSM: Device-Specific Method
            {
                If ((Arg0 == ToUUID ("aa10f4e0-81ac-4233-abf6-3b2ac50e28d9") /* Unknown UUID */))
                {
                    If ((Arg2 == Zero))
                    {
                        If ((Arg1 == Zero))
                        {
                            Return (Buffer (One)
                            {
                                 0x03                                             // .
                            })
                        }
                        Else
                        {
                            Return (Buffer (One)
                            {
                                 0x00                                             // .
                            })
                        }
                    }

                    If ((Arg2 == One))
                    {
                        ADBG (Concatenate ("Set RDEL ", ToDecimalString (Arg3)))
                        RDEL = Arg3
                    }

                    If ((Arg2 == 0x03))
                    {
                        CreateWordField (Arg3, Zero, CMDT)
                        CreateWordField (Arg3, 0x02, CMDP)
                        If ((CMDT == One))
                        {
                            BRMT = CMDP /* \_SB_.PC00.XHCI.RHUB.HS10._DSM.CMDP */
                        }
                    }

                    If ((Arg2 == 0x04))
                    {
                        Return (BRMT) /* External reference */
                    }

                    Return (Zero)
                }
                Else
                {
                    Return (Buffer (One)
                    {
                         0x00                                             // .
                    })
                }
            }

            PowerResource (BTRT, 0x05, 0x0000)
            {
                Method (_STA, 0, NotSerialized)  // _STA: Status
                {
                    ADBG ("BT PR _STA")
                    If ((\_SB.GBTR () == Zero))
                    {
                        Return (One)
                    }
                    Else
                    {
                        Return (Zero)
                    }
                }

                Method (_ON, 0, NotSerialized)  // _ON_: Power On
                {
                    ADBG ("BT PR _ON")
                }

                Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                {
                    ADBG ("BT PR _OFF")
                }

                Method (_RST, 0, NotSerialized)  // _RST: Device Reset
                {
                    ADBG ("BT PR _RST")
                    Local0 = Acquire (\CNMT, 0x03E8)
                    ADBG ("BT CNMT Mutex:Acquired Try Done")
                    If ((Local0 == Zero))
                    {
                        If (Ones)
                        {
                            \_SB.BTRK (One)
                            Sleep (RDEL)
                            \_SB.BTRK (Zero)
                            Sleep (RDEL)
                        }
                        Else
                        {
                            \_SB.BTRK (Zero)
                            Sleep (RDEL)
                            \_SB.BTRK (One)
                            Sleep (RDEL)
                        }
                    }

                    Release (\CNMT)
                }
            }

            PowerResource (DBTR, 0x05, 0x0000)
            {
                Method (_STA, 0, NotSerialized)  // _STA: Status
                {
                    ADBG ("BT PR _STA")
                    If ((\_SB.GBTR () == Zero))
                    {
                        Return (One)
                    }
                    Else
                    {
                        Return (Zero)
                    }
                }

                Method (_ON, 0, NotSerialized)  // _ON_: Power On
                {
                    ADBG ("BT PR _ON")
                }

                Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                {
                    ADBG ("BT PR _OFF")
                }

                Method (_RST, 0, NotSerialized)  // _RST: Device Reset
                {
                    ADBG ("CNVd BT _RST")
                    Local0 = Acquire (\CNMT, 0x03E8)
                    ADBG ("BT CNMT Mutex:Acquired Try Done")
                    If ((Local0 == Zero))
                    {
                        If (Ones)
                        {
                            \_SB.BTRK (One)
                            Sleep (RDEL)
                            \_SB.BTRK (Zero)
                            Sleep (RDEL)
                        }
                        Else
                        {
                            \_SB.BTRK (Zero)
                            Sleep (RDEL)
                            \_SB.BTRK (One)
                            Sleep (RDEL)
                        }
                    }

                    Release (\CNMT)
                }
            }

            Method (_PRR, 0, NotSerialized)  // _PRR: Power Resource for Reset
            {
                If (((CBTC == One) && (CBTI == One)))
                {
                    Return (Package (0x01)
                    {
                        BTRT, 
                    })
                }
                ElseIf ((\_SB.PC00.RP10.PXSX.RWST () || \_SB.PC00.RP10.PXSX.WIST ()))
                {
                    Return (Package (0x01)
                    {
                        DBTR, 
                    })
                }
            }

            Method (AOLX, 0, NotSerialized)
            {
                Name (AODS, Package (0x03)
                {
                    Zero, 
                    0x12, 
                    Zero
                })
                If ((\BAOD == One))
                {
                    If ((CRFP == Zero))
                    {
                        If ((HDBO && One))
                        {
                            AODS [0x02] = One
                        }
                    }
                    Else
                    {
                        AODS [0x02] = One
                    }
                }

                Return (AODS) /* \_SB_.PC00.XHCI.RHUB.HS10.AOLX.AODS */
            }

            Method (AOLD, 0, NotSerialized)
            {
                Return (AOLX ())
            }
        }
    }
}

