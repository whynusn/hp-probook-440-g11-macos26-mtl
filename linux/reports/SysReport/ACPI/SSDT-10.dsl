/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20260408 (64-bit version)
 * Copyright (c) 2000 - 2026 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of /home/wangyu/src/hp-xegfx/reports/SysReport/ACPI/SSDT-10.aml
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x0001EF56 (126806)
 *     Revision         0x02
 *     Checksum         0xDD
 *     OEM ID           "HPQOEM"
 *     OEM Table ID     "PLT_RTD3"
 *     OEM Revision     0x00001000 (4096)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20200717 (538969879)
 */
DefinitionBlock ("", "SSDT", 2, "HPQOEM", "PLT_RTD3", 0x00001000)
{
    External (_SB_.CAGS, MethodObj)    // 1 Arguments
    External (_SB_.GGOV, MethodObj)    // 1 Arguments
    External (_SB_.ISME, MethodObj)    // 1 Arguments
    External (_SB_.OSCO, UnknownObj)
    External (_SB_.PC00, DeviceObj)
    External (_SB_.PC00.GLAN, DeviceObj)
    External (_SB_.PC00.GPCB, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP01, DeviceObj)
    External (_SB_.PC00.RP01.CEMP, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP01.D3HT, FieldUnitObj)
    External (_SB_.PC00.RP01.DL23, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP01.DVES, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP01.HPR0, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP01.HPR3, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP01.HSTA, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP01.L23D, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP01.PCPB, IntObj)
    External (_SB_.PC00.RP01.PDOD, UnknownObj)
    External (_SB_.PC00.RP01.PGRT, UnknownObj)
    External (_SB_.PC00.RP01.PRMV, IntObj)
    External (_SB_.PC00.RP01.PRTP, IntObj)
    External (_SB_.PC00.RP01.RD3C, IntObj)
    External (_SB_.PC00.RP01.RTFH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP01.RTOH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP01.SLOT, IntObj)
    External (_SB_.PC00.RP01.VDID, UnknownObj)
    External (_SB_.PC00.RP02, DeviceObj)
    External (_SB_.PC00.RP02.CEMP, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP02.D3HT, FieldUnitObj)
    External (_SB_.PC00.RP02.DL23, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP02.DVES, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP02.HPR0, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP02.HPR3, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP02.HSTA, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP02.L23D, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP02.PCPB, IntObj)
    External (_SB_.PC00.RP02.PDOD, UnknownObj)
    External (_SB_.PC00.RP02.PGRT, UnknownObj)
    External (_SB_.PC00.RP02.PRMV, IntObj)
    External (_SB_.PC00.RP02.PRTP, IntObj)
    External (_SB_.PC00.RP02.RD3C, IntObj)
    External (_SB_.PC00.RP02.RTFH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP02.RTOH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP02.SLOT, IntObj)
    External (_SB_.PC00.RP02.VDID, UnknownObj)
    External (_SB_.PC00.RP03, DeviceObj)
    External (_SB_.PC00.RP03.CEMP, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP03.D3HT, FieldUnitObj)
    External (_SB_.PC00.RP03.DL23, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP03.DVES, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP03.HPR0, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP03.HPR3, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP03.HSTA, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP03.L23D, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP03.PCPB, IntObj)
    External (_SB_.PC00.RP03.PDOD, UnknownObj)
    External (_SB_.PC00.RP03.PGRT, UnknownObj)
    External (_SB_.PC00.RP03.PRMV, IntObj)
    External (_SB_.PC00.RP03.PRTP, IntObj)
    External (_SB_.PC00.RP03.RD3C, IntObj)
    External (_SB_.PC00.RP03.RTFH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP03.RTOH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP03.SLOT, IntObj)
    External (_SB_.PC00.RP03.VDID, UnknownObj)
    External (_SB_.PC00.RP04, DeviceObj)
    External (_SB_.PC00.RP04.CEMP, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP04.D3HT, FieldUnitObj)
    External (_SB_.PC00.RP04.DL23, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP04.DVES, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP04.HPR0, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP04.HPR3, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP04.HSTA, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP04.L23D, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP04.PCPB, IntObj)
    External (_SB_.PC00.RP04.PDOD, UnknownObj)
    External (_SB_.PC00.RP04.PGRT, UnknownObj)
    External (_SB_.PC00.RP04.PRMV, IntObj)
    External (_SB_.PC00.RP04.PRTP, IntObj)
    External (_SB_.PC00.RP04.RD3C, IntObj)
    External (_SB_.PC00.RP04.RTFH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP04.RTOH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP04.SLOT, IntObj)
    External (_SB_.PC00.RP04.VDID, UnknownObj)
    External (_SB_.PC00.RP05, DeviceObj)
    External (_SB_.PC00.RP05.CEMP, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP05.D3HT, FieldUnitObj)
    External (_SB_.PC00.RP05.DL23, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP05.DVES, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP05.HPR0, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP05.HPR3, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP05.HSTA, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP05.L23D, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP05.PCPB, IntObj)
    External (_SB_.PC00.RP05.PDOD, UnknownObj)
    External (_SB_.PC00.RP05.PGRT, UnknownObj)
    External (_SB_.PC00.RP05.PRMV, IntObj)
    External (_SB_.PC00.RP05.PRTP, IntObj)
    External (_SB_.PC00.RP05.RD3C, IntObj)
    External (_SB_.PC00.RP05.RTFH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP05.RTOH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP05.SLOT, IntObj)
    External (_SB_.PC00.RP05.VDID, UnknownObj)
    External (_SB_.PC00.RP06, DeviceObj)
    External (_SB_.PC00.RP06.CEMP, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP06.D3HT, FieldUnitObj)
    External (_SB_.PC00.RP06.DL23, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP06.DVES, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP06.HPR0, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP06.HPR3, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP06.HSTA, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP06.L23D, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP06.PCPB, IntObj)
    External (_SB_.PC00.RP06.PDOD, UnknownObj)
    External (_SB_.PC00.RP06.PGRT, UnknownObj)
    External (_SB_.PC00.RP06.PRMV, IntObj)
    External (_SB_.PC00.RP06.PRTP, IntObj)
    External (_SB_.PC00.RP06.RD3C, IntObj)
    External (_SB_.PC00.RP06.RTFH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP06.RTOH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP06.SLOT, IntObj)
    External (_SB_.PC00.RP06.VDID, UnknownObj)
    External (_SB_.PC00.RP07, DeviceObj)
    External (_SB_.PC00.RP07.CEMP, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP07.D3HT, FieldUnitObj)
    External (_SB_.PC00.RP07.DL23, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP07.DVES, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP07.HPR0, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP07.HPR3, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP07.HSTA, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP07.L23D, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP07.PCPB, IntObj)
    External (_SB_.PC00.RP07.PDOD, UnknownObj)
    External (_SB_.PC00.RP07.PGRT, UnknownObj)
    External (_SB_.PC00.RP07.PRMV, IntObj)
    External (_SB_.PC00.RP07.PRTP, IntObj)
    External (_SB_.PC00.RP07.RD3C, IntObj)
    External (_SB_.PC00.RP07.RTFH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP07.RTOH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP07.SLOT, IntObj)
    External (_SB_.PC00.RP07.VDID, UnknownObj)
    External (_SB_.PC00.RP08, DeviceObj)
    External (_SB_.PC00.RP08.CEMP, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP08.D3HT, FieldUnitObj)
    External (_SB_.PC00.RP08.DL23, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP08.DVES, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP08.HPR0, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP08.HPR3, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP08.HSTA, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP08.L23D, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP08.PCPB, IntObj)
    External (_SB_.PC00.RP08.PDOD, UnknownObj)
    External (_SB_.PC00.RP08.PGRT, UnknownObj)
    External (_SB_.PC00.RP08.PRMV, IntObj)
    External (_SB_.PC00.RP08.PRTP, IntObj)
    External (_SB_.PC00.RP08.RD3C, IntObj)
    External (_SB_.PC00.RP08.RTFH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP08.RTOH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP08.SLOT, IntObj)
    External (_SB_.PC00.RP08.VDID, UnknownObj)
    External (_SB_.PC00.RP09, DeviceObj)
    External (_SB_.PC00.RP09.CEMP, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP09.D3HT, FieldUnitObj)
    External (_SB_.PC00.RP09.DL23, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP09.DVES, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP09.HPR0, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP09.HPR3, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP09.HSTA, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP09.L23D, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP09.PCPB, IntObj)
    External (_SB_.PC00.RP09.PDOD, UnknownObj)
    External (_SB_.PC00.RP09.PGRT, UnknownObj)
    External (_SB_.PC00.RP09.PRMV, IntObj)
    External (_SB_.PC00.RP09.PRTP, IntObj)
    External (_SB_.PC00.RP09.RD3C, IntObj)
    External (_SB_.PC00.RP09.RTFH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP09.RTOH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP09.SLOT, IntObj)
    External (_SB_.PC00.RP09.VDID, UnknownObj)
    External (_SB_.PC00.RP10, DeviceObj)
    External (_SB_.PC00.RP10.CEMP, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP10.D3HT, FieldUnitObj)
    External (_SB_.PC00.RP10.DL23, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP10.DVES, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP10.HPR0, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP10.HPR3, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP10.HSTA, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP10.L23D, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP10.PCPB, IntObj)
    External (_SB_.PC00.RP10.PDOD, UnknownObj)
    External (_SB_.PC00.RP10.PGRT, UnknownObj)
    External (_SB_.PC00.RP10.PRMV, IntObj)
    External (_SB_.PC00.RP10.PRTP, IntObj)
    External (_SB_.PC00.RP10.RD3C, IntObj)
    External (_SB_.PC00.RP10.RTFH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP10.RTOH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP10.SLOT, IntObj)
    External (_SB_.PC00.RP10.VDID, UnknownObj)
    External (_SB_.PC00.RP11, DeviceObj)
    External (_SB_.PC00.RP11.CEMP, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP11.D3HT, FieldUnitObj)
    External (_SB_.PC00.RP11.DL23, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP11.DVES, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP11.HPR0, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP11.HPR3, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP11.HSTA, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP11.L23D, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP11.PCPB, IntObj)
    External (_SB_.PC00.RP11.PDOD, UnknownObj)
    External (_SB_.PC00.RP11.PGRT, UnknownObj)
    External (_SB_.PC00.RP11.PRMV, IntObj)
    External (_SB_.PC00.RP11.PRTP, IntObj)
    External (_SB_.PC00.RP11.RD3C, IntObj)
    External (_SB_.PC00.RP11.RTFH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP11.RTOH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP11.SLOT, IntObj)
    External (_SB_.PC00.RP11.VDID, UnknownObj)
    External (_SB_.PC00.RP12, DeviceObj)
    External (_SB_.PC00.RP12.CEMP, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP12.D3HT, FieldUnitObj)
    External (_SB_.PC00.RP12.DL23, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP12.DVES, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP12.HPR0, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP12.HPR3, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP12.HSTA, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP12.L23D, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP12.PCPB, IntObj)
    External (_SB_.PC00.RP12.PDOD, UnknownObj)
    External (_SB_.PC00.RP12.PGRT, UnknownObj)
    External (_SB_.PC00.RP12.PRMV, IntObj)
    External (_SB_.PC00.RP12.PRTP, IntObj)
    External (_SB_.PC00.RP12.RD3C, IntObj)
    External (_SB_.PC00.RP12.RTFH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP12.RTOH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP12.SLOT, IntObj)
    External (_SB_.PC00.RP12.VDID, UnknownObj)
    External (_SB_.PC00.RP13, DeviceObj)
    External (_SB_.PC00.RP13.CEMP, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP13.D3HT, FieldUnitObj)
    External (_SB_.PC00.RP13.DL23, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP13.DVES, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP13.HPR0, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP13.HPR3, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP13.HSTA, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP13.L23D, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP13.PCPB, IntObj)
    External (_SB_.PC00.RP13.PDOD, UnknownObj)
    External (_SB_.PC00.RP13.PGRT, UnknownObj)
    External (_SB_.PC00.RP13.PRMV, IntObj)
    External (_SB_.PC00.RP13.PRTP, IntObj)
    External (_SB_.PC00.RP13.RD3C, IntObj)
    External (_SB_.PC00.RP13.RTFH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP13.RTOH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP13.SLOT, IntObj)
    External (_SB_.PC00.RP13.VDID, UnknownObj)
    External (_SB_.PC00.RP14, DeviceObj)
    External (_SB_.PC00.RP14.CEMP, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP14.D3HT, FieldUnitObj)
    External (_SB_.PC00.RP14.DL23, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP14.DVES, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP14.HPR0, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP14.HPR3, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP14.HSTA, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP14.L23D, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP14.PCPB, IntObj)
    External (_SB_.PC00.RP14.PDOD, UnknownObj)
    External (_SB_.PC00.RP14.PGRT, UnknownObj)
    External (_SB_.PC00.RP14.PRMV, IntObj)
    External (_SB_.PC00.RP14.PRTP, IntObj)
    External (_SB_.PC00.RP14.RD3C, IntObj)
    External (_SB_.PC00.RP14.RTFH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP14.RTOH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP14.SLOT, IntObj)
    External (_SB_.PC00.RP14.VDID, UnknownObj)
    External (_SB_.PC00.RP15, DeviceObj)
    External (_SB_.PC00.RP15.CEMP, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP15.D3HT, FieldUnitObj)
    External (_SB_.PC00.RP15.DL23, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP15.DVES, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP15.HPR0, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP15.HPR3, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP15.HSTA, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP15.L23D, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP15.PCPB, IntObj)
    External (_SB_.PC00.RP15.PDOD, UnknownObj)
    External (_SB_.PC00.RP15.PGRT, UnknownObj)
    External (_SB_.PC00.RP15.PRMV, IntObj)
    External (_SB_.PC00.RP15.PRTP, IntObj)
    External (_SB_.PC00.RP15.RD3C, IntObj)
    External (_SB_.PC00.RP15.RTFH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP15.RTOH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP15.SLOT, IntObj)
    External (_SB_.PC00.RP15.VDID, UnknownObj)
    External (_SB_.PC00.RP16, DeviceObj)
    External (_SB_.PC00.RP16.CEMP, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP16.D3HT, FieldUnitObj)
    External (_SB_.PC00.RP16.DL23, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP16.DVES, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP16.HPR0, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP16.HPR3, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP16.HSTA, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP16.L23D, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP16.PCPB, IntObj)
    External (_SB_.PC00.RP16.PDOD, UnknownObj)
    External (_SB_.PC00.RP16.PGRT, UnknownObj)
    External (_SB_.PC00.RP16.PRMV, IntObj)
    External (_SB_.PC00.RP16.PRTP, IntObj)
    External (_SB_.PC00.RP16.RD3C, IntObj)
    External (_SB_.PC00.RP16.RTFH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP16.RTOH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP16.SLOT, IntObj)
    External (_SB_.PC00.RP16.VDID, UnknownObj)
    External (_SB_.PC00.RP17, DeviceObj)
    External (_SB_.PC00.RP17.CEMP, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP17.D3HT, FieldUnitObj)
    External (_SB_.PC00.RP17.DL23, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP17.DVES, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP17.HPR0, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP17.HPR3, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP17.HSTA, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP17.L23D, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP17.PCPB, IntObj)
    External (_SB_.PC00.RP17.PDOD, UnknownObj)
    External (_SB_.PC00.RP17.PGRT, UnknownObj)
    External (_SB_.PC00.RP17.PRMV, IntObj)
    External (_SB_.PC00.RP17.PRTP, IntObj)
    External (_SB_.PC00.RP17.RD3C, IntObj)
    External (_SB_.PC00.RP17.RTFH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP17.RTOH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP17.SLOT, IntObj)
    External (_SB_.PC00.RP17.VDID, UnknownObj)
    External (_SB_.PC00.RP18, DeviceObj)
    External (_SB_.PC00.RP18.CEMP, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP18.D3HT, FieldUnitObj)
    External (_SB_.PC00.RP18.DL23, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP18.DVES, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP18.HPR0, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP18.HPR3, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP18.HSTA, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP18.L23D, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP18.PCPB, IntObj)
    External (_SB_.PC00.RP18.PDOD, UnknownObj)
    External (_SB_.PC00.RP18.PGRT, UnknownObj)
    External (_SB_.PC00.RP18.PRMV, IntObj)
    External (_SB_.PC00.RP18.PRTP, IntObj)
    External (_SB_.PC00.RP18.RD3C, IntObj)
    External (_SB_.PC00.RP18.RTFH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP18.RTOH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP18.SLOT, IntObj)
    External (_SB_.PC00.RP18.VDID, UnknownObj)
    External (_SB_.PC00.RP19, DeviceObj)
    External (_SB_.PC00.RP19.CEMP, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP19.D3HT, FieldUnitObj)
    External (_SB_.PC00.RP19.DL23, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP19.DVES, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP19.HPR0, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP19.HPR3, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP19.HSTA, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP19.L23D, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP19.PCPB, IntObj)
    External (_SB_.PC00.RP19.PDOD, UnknownObj)
    External (_SB_.PC00.RP19.PGRT, UnknownObj)
    External (_SB_.PC00.RP19.PRMV, IntObj)
    External (_SB_.PC00.RP19.PRTP, IntObj)
    External (_SB_.PC00.RP19.RD3C, IntObj)
    External (_SB_.PC00.RP19.RTFH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP19.RTOH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP19.SLOT, IntObj)
    External (_SB_.PC00.RP19.VDID, UnknownObj)
    External (_SB_.PC00.RP20, DeviceObj)
    External (_SB_.PC00.RP20.CEMP, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP20.D3HT, FieldUnitObj)
    External (_SB_.PC00.RP20.DL23, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP20.DVES, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP20.HPR0, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP20.HPR3, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP20.HSTA, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP20.L23D, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP20.PCPB, IntObj)
    External (_SB_.PC00.RP20.PDOD, UnknownObj)
    External (_SB_.PC00.RP20.PGRT, UnknownObj)
    External (_SB_.PC00.RP20.PRMV, IntObj)
    External (_SB_.PC00.RP20.PRTP, IntObj)
    External (_SB_.PC00.RP20.RD3C, IntObj)
    External (_SB_.PC00.RP20.RTFH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP20.RTOH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP20.SLOT, IntObj)
    External (_SB_.PC00.RP20.VDID, UnknownObj)
    External (_SB_.PC00.RP21, DeviceObj)
    External (_SB_.PC00.RP21.CEMP, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP21.D3HT, FieldUnitObj)
    External (_SB_.PC00.RP21.DL23, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP21.DVES, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP21.HPR0, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP21.HPR3, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP21.HSTA, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP21.L23D, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP21.PCPB, IntObj)
    External (_SB_.PC00.RP21.PDOD, UnknownObj)
    External (_SB_.PC00.RP21.PGRT, UnknownObj)
    External (_SB_.PC00.RP21.PRMV, IntObj)
    External (_SB_.PC00.RP21.PRTP, IntObj)
    External (_SB_.PC00.RP21.RD3C, IntObj)
    External (_SB_.PC00.RP21.RTFH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP21.RTOH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP21.SLOT, IntObj)
    External (_SB_.PC00.RP21.VDID, UnknownObj)
    External (_SB_.PC00.RP22, DeviceObj)
    External (_SB_.PC00.RP22.CEMP, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP22.D3HT, FieldUnitObj)
    External (_SB_.PC00.RP22.DL23, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP22.DVES, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP22.HPR0, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP22.HPR3, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP22.HSTA, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP22.L23D, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP22.PCPB, IntObj)
    External (_SB_.PC00.RP22.PDOD, UnknownObj)
    External (_SB_.PC00.RP22.PGRT, UnknownObj)
    External (_SB_.PC00.RP22.PRMV, IntObj)
    External (_SB_.PC00.RP22.PRTP, IntObj)
    External (_SB_.PC00.RP22.RD3C, IntObj)
    External (_SB_.PC00.RP22.RTFH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP22.RTOH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP22.SLOT, IntObj)
    External (_SB_.PC00.RP22.VDID, UnknownObj)
    External (_SB_.PC00.RP23, DeviceObj)
    External (_SB_.PC00.RP23.CEMP, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP23.D3HT, FieldUnitObj)
    External (_SB_.PC00.RP23.DL23, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP23.DVES, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP23.HPR0, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP23.HPR3, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP23.HSTA, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP23.L23D, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP23.PCPB, IntObj)
    External (_SB_.PC00.RP23.PDOD, UnknownObj)
    External (_SB_.PC00.RP23.PGRT, UnknownObj)
    External (_SB_.PC00.RP23.PRMV, IntObj)
    External (_SB_.PC00.RP23.PRTP, IntObj)
    External (_SB_.PC00.RP23.RD3C, IntObj)
    External (_SB_.PC00.RP23.RTFH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP23.RTOH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP23.SLOT, IntObj)
    External (_SB_.PC00.RP23.VDID, UnknownObj)
    External (_SB_.PC00.RP24, DeviceObj)
    External (_SB_.PC00.RP24.CEMP, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP24.D3HT, FieldUnitObj)
    External (_SB_.PC00.RP24.DL23, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP24.DVES, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP24.HPR0, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP24.HPR3, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP24.HSTA, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP24.L23D, MethodObj)    // 0 Arguments
    External (_SB_.PC00.RP24.PCPB, IntObj)
    External (_SB_.PC00.RP24.PDOD, UnknownObj)
    External (_SB_.PC00.RP24.PGRT, UnknownObj)
    External (_SB_.PC00.RP24.PRMV, IntObj)
    External (_SB_.PC00.RP24.PRTP, IntObj)
    External (_SB_.PC00.RP24.RD3C, IntObj)
    External (_SB_.PC00.RP24.RTFH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP24.RTOH, MethodObj)    // 1 Arguments
    External (_SB_.PC00.RP24.SLOT, IntObj)
    External (_SB_.PC00.RP24.VDID, UnknownObj)
    External (_SB_.PC00.RP25, DeviceObj)
    External (_SB_.PC00.RP25.PRMV, IntObj)
    External (_SB_.PC00.RP25.PRTP, IntObj)
    External (_SB_.PC00.RP25.RD3C, IntObj)
    External (_SB_.PC00.RP25.SLOT, IntObj)
    External (_SB_.PC00.RP26, DeviceObj)
    External (_SB_.PC00.RP26.PRMV, IntObj)
    External (_SB_.PC00.RP26.PRTP, IntObj)
    External (_SB_.PC00.RP26.RD3C, IntObj)
    External (_SB_.PC00.RP26.SLOT, IntObj)
    External (_SB_.PC00.RP27, DeviceObj)
    External (_SB_.PC00.RP27.PRMV, IntObj)
    External (_SB_.PC00.RP27.PRTP, IntObj)
    External (_SB_.PC00.RP27.RD3C, IntObj)
    External (_SB_.PC00.RP27.SLOT, IntObj)
    External (_SB_.PC00.RP28, DeviceObj)
    External (_SB_.PC00.RP28.PRMV, IntObj)
    External (_SB_.PC00.RP28.PRTP, IntObj)
    External (_SB_.PC00.RP28.RD3C, IntObj)
    External (_SB_.PC00.RP28.SLOT, IntObj)
    External (_SB_.PC00.SAT0, DeviceObj)
    External (_SB_.PC00.SAT0.PRT0, DeviceObj)
    External (_SB_.PC00.SAT0.PRT1, DeviceObj)
    External (_SB_.PC00.SAT0.PRT2, DeviceObj)
    External (_SB_.PC00.SAT0.PRT3, DeviceObj)
    External (_SB_.PC00.SAT0.PRT4, DeviceObj)
    External (_SB_.PC00.SAT0.PRT5, DeviceObj)
    External (_SB_.PC00.SAT0.PRT6, DeviceObj)
    External (_SB_.PC00.SAT0.PRT7, DeviceObj)
    External (_SB_.PC00.XDCI, DeviceObj)
    External (_SB_.PC00.XDCI.D0I3, UnknownObj)
    External (_SB_.PC00.XDCI.XDCB, UnknownObj)
    External (_SB_.PC00.XHCI, DeviceObj)
    External (_SB_.PC00.XHCI.MEMB, UnknownObj)
    External (_SB_.PC00.XHCI.RHUB, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS01, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS02, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS03, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS04, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS05, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS06, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS07, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS08, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS09, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS10, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS11, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS12, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS13, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS14, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.SS01, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.SS02, DeviceObj)
    External (_SB_.PC02, DeviceObj)
    External (_SB_.PC02.GBES, UnknownObj)
    External (_SB_.PC02.GLAN, DeviceObj)
    External (_SB_.PC02.RP01, DeviceObj)
    External (_SB_.PC02.RP01.PRMV, IntObj)
    External (_SB_.PC02.RP01.PRTP, IntObj)
    External (_SB_.PC02.RP01.RD3C, IntObj)
    External (_SB_.PC02.RP01.SLOT, IntObj)
    External (_SB_.PC02.RP01.VDID, UnknownObj)
    External (_SB_.PC02.RP04, DeviceObj)
    External (_SB_.PC02.RP04.PRMV, IntObj)
    External (_SB_.PC02.RP04.PRTP, IntObj)
    External (_SB_.PC02.RP04.RD3C, IntObj)
    External (_SB_.PC02.RP04.SLOT, IntObj)
    External (_SB_.PC02.RP04.VDID, UnknownObj)
    External (_SB_.PC02.RP05, DeviceObj)
    External (_SB_.PC02.RP05.PRMV, IntObj)
    External (_SB_.PC02.RP05.PRTP, IntObj)
    External (_SB_.PC02.RP05.RD3C, IntObj)
    External (_SB_.PC02.RP05.SLOT, IntObj)
    External (_SB_.PC02.RP05.VDID, UnknownObj)
    External (_SB_.PC02.RP07, DeviceObj)
    External (_SB_.PC02.RP07.PRMV, IntObj)
    External (_SB_.PC02.RP07.PRTP, IntObj)
    External (_SB_.PC02.RP07.RD3C, IntObj)
    External (_SB_.PC02.RP07.SLOT, IntObj)
    External (_SB_.PC02.RP07.VDID, UnknownObj)
    External (_SB_.PC02.RP08, DeviceObj)
    External (_SB_.PC02.RP08.PRMV, IntObj)
    External (_SB_.PC02.RP08.PRTP, IntObj)
    External (_SB_.PC02.RP08.RD3C, IntObj)
    External (_SB_.PC02.RP08.SLOT, IntObj)
    External (_SB_.PC02.RP09, DeviceObj)
    External (_SB_.PC02.RP09.PRMV, IntObj)
    External (_SB_.PC02.RP09.PRTP, IntObj)
    External (_SB_.PC02.RP09.RD3C, IntObj)
    External (_SB_.PC02.RP09.SLOT, IntObj)
    External (_SB_.PC02.RP09.VDID, UnknownObj)
    External (_SB_.PC02.RP13, DeviceObj)
    External (_SB_.PC02.RP13.PRMV, IntObj)
    External (_SB_.PC02.RP13.PRTP, IntObj)
    External (_SB_.PC02.RP13.RD3C, IntObj)
    External (_SB_.PC02.RP13.SLOT, IntObj)
    External (_SB_.PC02.RP13.VDID, UnknownObj)
    External (_SB_.PC02.RP17, DeviceObj)
    External (_SB_.PC02.RP17.PRMV, IntObj)
    External (_SB_.PC02.RP17.PRTP, IntObj)
    External (_SB_.PC02.RP17.RD3C, IntObj)
    External (_SB_.PC02.RP17.SLOT, IntObj)
    External (_SB_.PC02.RP17.VDID, UnknownObj)
    External (_SB_.PC02.RP21, DeviceObj)
    External (_SB_.PC02.RP21.PRMV, IntObj)
    External (_SB_.PC02.RP21.PRTP, IntObj)
    External (_SB_.PC02.RP21.RD3C, IntObj)
    External (_SB_.PC02.RP21.SLOT, IntObj)
    External (_SB_.PC02.RP21.VDID, UnknownObj)
    External (_SB_.PC02.SAT0, DeviceObj)
    External (_SB_.PC02.SAT0.PRT0, DeviceObj)
    External (_SB_.PC02.SAT0.PRT1, DeviceObj)
    External (_SB_.PC02.SAT0.PRT2, DeviceObj)
    External (_SB_.PC02.SAT0.PRT3, DeviceObj)
    External (_SB_.PC02.SAT0.PRT4, DeviceObj)
    External (_SB_.PC02.SAT0.PRT5, DeviceObj)
    External (_SB_.PC02.SAT0.PRT6, DeviceObj)
    External (_SB_.PC02.SAT0.PRT7, DeviceObj)
    External (_SB_.PC02.XDCI, DeviceObj)
    External (_SB_.PC02.XDCI.D0I3, UnknownObj)
    External (_SB_.PC02.XDCI.XDCB, UnknownObj)
    External (_SB_.PSD0, MethodObj)    // 1 Arguments
    External (_SB_.PSD3, MethodObj)    // 1 Arguments
    External (_SB_.SGOV, MethodObj)    // 2 Arguments
    External (_SB_.SHPO, MethodObj)    // 2 Arguments
    External (ADBG, MethodObj)    // 1 Arguments
    External (AUDD, FieldUnitObj)
    External (AUPL, UnknownObj)
    External (DGBA, FieldUnitObj)
    External (DGOP, FieldUnitObj)
    External (DTFS, IntObj)
    External (DTOE, IntObj)
    External (DTRC, IntObj)
    External (DTRD, IntObj)
    External (DTRO, IntObj)
    External (DVID, UnknownObj)
    External (GBEP, UnknownObj)
    External (GBES, UnknownObj)
    External (GPRW, MethodObj)    // 2 Arguments
    External (IC0D, FieldUnitObj)
    External (IC1D, FieldUnitObj)
    External (IC1S, FieldUnitObj)
    External (PEP0, UnknownObj)
    External (PIN_.OFF_, MethodObj)    // 1 Arguments
    External (PIN_.ON__, MethodObj)    // 1 Arguments
    External (PSOC, MethodObj)    // 1 Arguments
    External (R3D0, MethodObj)    // 2 Arguments
    External (RCG0, IntObj)
    External (RCG1, IntObj)
    External (RPS0, IntObj)
    External (RPT0, IntObj)
    External (SDS0, FieldUnitObj)
    External (SDS1, FieldUnitObj)
    External (SHSB, FieldUnitObj)
    External (SPCO, MethodObj)    // 2 Arguments
    External (SPPR, UnknownObj)
    External (UAMS, UnknownObj)
    External (VRRD, FieldUnitObj)
    External (XDST, IntObj)
    External (XHPR, UnknownObj)

    OperationRegion (R3NV, SystemMemory, 0x63E77D18, 0x0000020F)
    Scope (\)
    {
        Name (GPOM, 0x08)
        Method (GPRV, 2, Serialized)
        {
            Local0 = (One << Arg0)
            If (Arg1)
            {
                \GPOM |= Local0
            }
            Else
            {
                \GPOM &= ~Local0
            }

            ADBG (Concatenate ("GPOM=0x", ToHexString (\GPOM)))
            If ((\GPOM == Zero))
            {
                \PSOC (One)
            }
            Else
            {
                \PSOC (Zero)
            }
        }

        Name (PCPB, Zero)
        Method (PCPA, 2, Serialized)
        {
            Local0 = (One << Arg0)
            If (Arg1)
            {
                \PCPB |= Local0
            }
            Else
            {
                \PCPB &= ~Local0
            }

            ADBG (Concatenate ("PWRD_CONS=", ToHexString (PCPB)))
            If ((PCPB == Zero))
            {
                \GPRV (One, Zero)
            }
            Else
            {
                \GPRV (One, One)
            }
        }

        Name (RPSM, Zero)
        Method (RPSC, 2, Serialized)
        {
            ADBG (Concatenate ("RPSM=0x", ToHexString (\RPSM)))
            Local0 = (One << Arg0)
            If (Arg1)
            {
                \RPSM |= Local0
            }
            Else
            {
                \RPSM &= ~Local0
            }

            ADBG (Concatenate ("RPSM=0x", ToHexString (\RPSM)))
            If ((\RPSM == Zero))
            {
                ADBG ("PSON CEM D3cold OK")
                \GPRV (0x04, Zero)
            }
            Else
            {
                ADBG ("PSON CEM D3cold Block")
                \GPRV (0x04, One)
            }
        }

        Name (SATM, Zero)
        Method (STMC, 2, Serialized)
        {
            ADBG (Concatenate ("STMC: SPPR=", ToHexString (SPPR)))
            ADBG (Concatenate ("STMC: Arg0=", ToHexString (Arg0)))
            ADBG (Concatenate ("STMC: Arg1=", ToHexString (Arg1)))
            Local0 = (\SATM & SPPR) /* External reference */
            SATM = Local0
            Local0 = (One << Arg0)
            If (Arg1)
            {
                \SATM |= Local0
            }
            Else
            {
                \SATM &= ~Local0
            }

            ADBG (Concatenate ("SATA_MASK=", ToHexString (\SATM)))
            If ((\SATM == Zero))
            {
                \GPRV (Zero, Zero)
            }
            Else
            {
                \GPRV (Zero, One)
            }
        }

        Method (STMS, 1, Serialized)
        {
            Local0 = (One << Arg0)
            Local1 = (Local0 & \SATM)
            If (Local1)
            {
                Return (One)
            }
            Else
            {
                Return (Zero)
            }
        }

        Name (AURB, 0xFFFFFFFF)
        Method (RAPC, 2, Serialized)
        {
            If ((\AURB == 0xFFFFFFFF))
            {
                \AURB = \AUPL /* External reference */
            }

            ADBG (Concatenate ("BUD=", ToDecimalString (\AURB)))
            ADBG (Concatenate ("REQ=", ToDecimalString (Arg1)))
            If (Arg0)
            {
                If ((\AURB >= Arg1))
                {
                    \AURB -= Arg1
                    ADBG ("Reserve accepted")
                    Return (One)
                }
                Else
                {
                    ADBG ("Reserve denied")
                    Return (Zero)
                }
            }
            Else
            {
                \AURB += Arg1
                ADBG ("Release accepted")
                Return (One)
            }
        }
    }

    Scope (\_SB.PC00.RP01)
    {
        Field (R3NV, AnyAcc, NoLock, Preserve)
        {
            RD3S,   1, 
            S0WS,   3, 
            RSTH,   1, 
            RSTA,   1, 
            PWRS,   1, 
            PWRA,   1, 
            WAKS,   1, 
            WAKA,   1, 
            CLQS,   1, 
            CLQN,   4, 
            DS4S,   1, 
            RSTP,   32, 
            PWRP,   32, 
            WAKH,   32
        }

        If ((RD3S == One))
        {
            Scope (\_SB.PC00.RP01)
            {
                Alias (\_SB.PC00.RP01, THRP)
                If ((CLQS == One))
                {
                    Name (SCLK, 0xFF)
                    SCLK = CLQN /* \_SB_.PC00.RP01.CLQN */
                }

                Name (WAKP, Zero)
                Name (WAKG, Zero)
                WAKG = WAKH /* \_SB_.PC00.RP01.WAKH */
                If ((RSTH == One))
                {
                    Name (RSTG, Package (0x02)
                    {
                        Zero, 
                        Zero
                    })
                    RSTG [Zero] = RSTP /* \_SB_.PC00.RP01.RSTP */
                    RSTG [One] = RSTA /* \_SB_.PC00.RP01.RSTA */
                }

                If ((PWRS == One))
                {
                    Name (PWRG, Package (0x02)
                    {
                        Zero, 
                        Zero
                    })
                    PWRG [Zero] = PWRP /* \_SB_.PC00.RP01.PWRP */
                    PWRG [One] = PWRA /* \_SB_.PC00.RP01.PWRA */
                }

                Name (WKEN, Zero)
                Name (WOFF, Zero)
                Name (LNRD, Zero)
                Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                {
                    If (CondRefOf (S0WS))
                    {
                        Return (S0WS) /* \_SB_.PC00.RP01.S0WS */
                    }

                    ADBG (Concatenate ("_S0W For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (RD3C))
                    {
                        If ((RD3C == 0x02))
                        {
                            ADBG (Concatenate ("_S0W - D3 Cold Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (0x04)
                        }
                        ElseIf ((RD3C == One))
                        {
                            ADBG (Concatenate ("_S0W - D3 Hot For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (0x03)
                        }
                    }

                    ADBG (Concatenate ("_S0W - D0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    Return (Zero)
                }

                Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                {
                    ADBG (Concatenate ("_DSW For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (Arg1)
                    {
                        WKEN = One
                        ADBG (Concatenate ("_DSW Sx Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                    ElseIf ((Arg0 && Arg2))
                    {
                        WKEN = One
                        ADBG (Concatenate ("_DSW D3 Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                    Else
                    {
                        WKEN = Zero
                        ADBG (Concatenate ("_DSW D0 Wake Disable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                }

                Method (PPS0, 0, Serialized)
                {
                    ADBG (Concatenate ("PPS0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                    ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                }

                Method (PPS3, 0, Serialized)
                {
                    ADBG (Concatenate ("PPS3 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                    ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                }

                PowerResource (RAPR, 0x00, 0x0000)
                {
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        ADBG (Concatenate ("PXP _STA Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_STA return 0 as VDID = 0xFFFFFFFF")
                            Return (Zero)
                        }

                        If ((GPRS (0x02) == Zero))
                        {
                            Return (Zero)
                        }

                        If (CondRefOf (HSTA))
                        {
                            Return (HSTA ())
                        }

                        Return (PSTA ())
                    }

                    Method (_ON, 0, NotSerialized)  // _ON_: Power On
                    {
                        ADBG (Concatenate ("PXP _ON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_ON return as VDID = 0xFFFFFFFF")
                        }
                        ElseIf ((GPRS (One) == Zero)){}
                        ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                        {
                            HPON ()
                            L23D ()
                        }
                    }

                    Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                    {
                        ADBG (Concatenate ("PXP _OFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_OFF return as VDID = 0xFFFFFFFF")
                        }
                        ElseIf ((GPRS (Zero) == Zero)){}
                        ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                        {
                            DL23 ()
                            HPOF ()
                        }
                    }
                }

                Method (GPPR, 0, NotSerialized)
                {
                    ADBG (Concatenate ("GPPR Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (WAKP))
                    {
                        If (((WAKP != Zero) && (WKEN == Zero)))
                        {
                            ADBG (Concatenate ("WAKE enable and keep CIO power on for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    If (CondRefOf (PCPB))
                    {
                        If ((PCPB != Zero))
                        {
                            ADBG (Concatenate ("PCIe core power veto bitmask is not Zero now, not allow for core power removal. For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    If (CondRefOf (DVES))
                    {
                        If ((DVES () == Zero))
                        {
                            ADBG (Concatenate ("DG Device core power removal is Denied for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    Return (One)
                }

                Method (GPRS, 1, Serialized)
                {
                    ADBG (Concatenate ("GPRS Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If ((PGRT == Zero))
                    {
                        Return (Zero)
                    }

                    If (CondRefOf (RD3C))
                    {
                        If ((RD3C != 0x02))
                        {
                            ADBG (Concatenate ("Skiping D3 Flow as D3Cold support is Disable for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((Arg0 != 0x02))
                            {
                                If (CondRefOf (CEMP))
                                {
                                    CEMP (One)
                                }
                            }

                            Return (Zero)
                        }
                    }

                    If (CondRefOf (PRMV))
                    {
                        If ((PRMV == One))
                        {
                            ADBG (Concatenate ("Skiping D3 Flow for Storage Device Mapped under VMD connected to ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    Return (One)
                }

                Method (PSTA, 0, NotSerialized)
                {
                    If ((VDID == 0xFFFFFFFF))
                    {
                        Return (Zero)
                    }

                    If ((PWRS == One))
                    {
                        If ((\_SB.GGOV (PWRP) == PWRA))
                        {
                            Return (One)
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    If ((RSTH == One))
                    {
                        If ((\_SB.GGOV (RSTP) == !RSTA))
                        {
                            Return (One)
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    Return (Zero)
                }

                Method (HPON, 0, NotSerialized)
                {
                    ADBG (Concatenate ("PON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (CEMP))
                    {
                        CEMP (One)
                    }

                    If (CondRefOf (WAKG))
                    {
                        If ((WAKG != Zero))
                        {
                            \_SB.SHPO (WAKG, One)
                            \_SB.CAGS (WAKG)
                            ADBG (Concatenate ("WAKG: set GPIO mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                    {
                        \_SB.PSD0 (SLOT)
                    }

                    Local7 = Zero
                    If (CondRefOf (RTOH))
                    {
                        Local7 = RTOH (SLOT)
                    }

                    If ((Local7 == Zero))
                    {
                        If (CondRefOf (PWRG))
                        {
                            If (CondRefOf (WOFF))
                            {
                                If ((WOFF != Zero))
                                {
                                    Local0 = ((Timer - WOFF) / 0x2710)
                                    If ((Local0 < PDOD))
                                    {
                                        Sleep ((PDOD - Local0))
                                        ADBG (Concatenate ("Rtd3Pcie Generic _ON Sleep time : ", ToHexString ((PDOD - Local0))))
                                        ADBG (Concatenate ("Rtd3Pcie Generic _ON Local0 time : ", ToHexString (Local0)))
                                    }

                                    WOFF = Zero
                                }
                            }

                            ADBG (Concatenate ("Rtd3Pcie Generic _ON PDOD time : ", ToHexString (PDOD)))
                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Current time : ", ToHexString (Timer)))
                            \PIN.ON (PWRG)
                            Local0 = Zero
                            If (CondRefOf (\R3D0))
                            {
                                Local0 = \R3D0 (PRTP, SLOT)
                            }

                            If ((Local0 == Zero))
                            {
                                Sleep (PEP0)
                            }
                        }

                        If (CondRefOf (SCLK))
                        {
                            SPCO (SCLK, One)
                        }

                        If (CondRefOf (RSTG))
                        {
                            \PIN.OFF (RSTG)
                        }
                    }
                }

                Method (HPOF, 0, NotSerialized)
                {
                    ADBG (Concatenate ("POFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    Local1 = (LNRD / 0x03E8)
                    Sleep (Local1)
                    Local7 = Zero
                    If (CondRefOf (RTFH))
                    {
                        Local7 = RTFH (SLOT)
                    }

                    If ((Local7 == Zero))
                    {
                        If (CondRefOf (RSTG))
                        {
                            \PIN.ON (RSTG)
                        }

                        If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                        {
                            \_SB.PSD3 (SLOT)
                        }

                        If (CondRefOf (SCLK))
                        {
                            SPCO (SCLK, Zero)
                        }

                        If (CondRefOf (PWRG))
                        {
                            If ((GPPR () == One))
                            {
                                \PIN.OFF (PWRG)
                            }

                            If (CondRefOf (WOFF))
                            {
                                WOFF = Timer
                            }
                        }
                    }

                    If (CondRefOf (WAKG))
                    {
                        If (((WAKG != Zero) && WKEN))
                        {
                            \_SB.SHPO (WAKG, Zero)
                            ADBG (Concatenate ("WAKG: set ACPI mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    ADBG (Concatenate ("Rtd3Pcie _OFF TOFF time : ", ToHexString (WOFF)))
                    If (CondRefOf (CEMP))
                    {
                        CEMP (Zero)
                    }
                }

                Method (_PR0, 0, NotSerialized)  // _PR0: Power Resources for D0
                {
                    If (CondRefOf (RSTG)){}
                    If (CondRefOf (PWRG)){}
                    If (CondRefOf (WAKG)){}
                    If (CondRefOf (SCLK)){}
                    If (CondRefOf (HPR0))
                    {
                        Return (HPR0 ())
                    }

                    Return (Package (0x01)
                    {
                        RAPR, 
                    })
                }

                Method (_PR3, 0, NotSerialized)  // _PR3: Power Resources for D3hot
                {
                    If (CondRefOf (HPR3))
                    {
                        Return (HPR3 ())
                    }

                    Return (Package (0x01)
                    {
                        RAPR, 
                    })
                }

                Method (UPRD, 1, Serialized)
                {
                    If ((Arg0 <= 0x2710))
                    {
                        LNRD = Arg0
                    }

                    Return (LNRD) /* \_SB_.PC00.RP01.LNRD */
                }

                Method (XPEH, 0, NotSerialized)
                {
                    If (WKEN)
                    {
                        If ((WAKS == One))
                        {
                            \_SB.SHPO (WAKG, One)
                        }

                        Notify (THRP, 0x02) // Device Wake
                    }

                    Return (Zero)
                }

                Method (GP01, 0, NotSerialized)
                {
                    If (\_SB.ISME (WAKG))
                    {
                        XPEH ()
                        \_SB.CAGS (WAKG)
                    }

                    Return (Zero)
                }
            }

            Scope (\_GPE)
            {
                Method (XX01, 0, NotSerialized)
                {
                    \_SB.PC00.RP01.XPEH ()
                }
            }
        }
    }

    Scope (\_SB.PC00.RP02)
    {
        Field (R3NV, AnyAcc, NoLock, Preserve)
        {
            Offset (0x0E), 
            RD3S,   1, 
            S0WS,   3, 
            RSTH,   1, 
            RSTA,   1, 
            PWRS,   1, 
            PWRA,   1, 
            WAKS,   1, 
            WAKA,   1, 
            CLQS,   1, 
            CLQN,   4, 
            DS4S,   1, 
            RSTP,   32, 
            PWRP,   32, 
            WAKH,   32
        }

        If ((RD3S == One))
        {
            Scope (\_SB.PC00.RP02)
            {
                Alias (\_SB.PC00.RP02, THRP)
                If ((CLQS == One))
                {
                    Name (SCLK, 0xFF)
                    SCLK = CLQN /* \_SB_.PC00.RP02.CLQN */
                }

                Name (WAKP, Zero)
                Name (WAKG, Zero)
                WAKG = WAKH /* \_SB_.PC00.RP02.WAKH */
                If ((RSTH == One))
                {
                    Name (RSTG, Package (0x02)
                    {
                        Zero, 
                        Zero
                    })
                    RSTG [Zero] = RSTP /* \_SB_.PC00.RP02.RSTP */
                    RSTG [One] = RSTA /* \_SB_.PC00.RP02.RSTA */
                }

                If ((PWRS == One))
                {
                    Name (PWRG, Package (0x02)
                    {
                        Zero, 
                        Zero
                    })
                    PWRG [Zero] = PWRP /* \_SB_.PC00.RP02.PWRP */
                    PWRG [One] = PWRA /* \_SB_.PC00.RP02.PWRA */
                }

                Name (WKEN, Zero)
                Name (WOFF, Zero)
                Name (LNRD, Zero)
                Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                {
                    If (CondRefOf (S0WS))
                    {
                        Return (S0WS) /* \_SB_.PC00.RP02.S0WS */
                    }

                    ADBG (Concatenate ("_S0W For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (RD3C))
                    {
                        If ((RD3C == 0x02))
                        {
                            ADBG (Concatenate ("_S0W - D3 Cold Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (0x04)
                        }
                        ElseIf ((RD3C == One))
                        {
                            ADBG (Concatenate ("_S0W - D3 Hot For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (0x03)
                        }
                    }

                    ADBG (Concatenate ("_S0W - D0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    Return (Zero)
                }

                Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                {
                    ADBG (Concatenate ("_DSW For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (Arg1)
                    {
                        WKEN = One
                        ADBG (Concatenate ("_DSW Sx Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                    ElseIf ((Arg0 && Arg2))
                    {
                        WKEN = One
                        ADBG (Concatenate ("_DSW D3 Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                    Else
                    {
                        WKEN = Zero
                        ADBG (Concatenate ("_DSW D0 Wake Disable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                }

                Method (PPS0, 0, Serialized)
                {
                    ADBG (Concatenate ("PPS0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                    ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                }

                Method (PPS3, 0, Serialized)
                {
                    ADBG (Concatenate ("PPS3 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                    ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                }

                PowerResource (RAPR, 0x00, 0x0000)
                {
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        ADBG (Concatenate ("PXP _STA Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_STA return 0 as VDID = 0xFFFFFFFF")
                            Return (Zero)
                        }

                        If ((GPRS (0x02) == Zero))
                        {
                            Return (Zero)
                        }

                        If (CondRefOf (HSTA))
                        {
                            Return (HSTA ())
                        }

                        Return (PSTA ())
                    }

                    Method (_ON, 0, NotSerialized)  // _ON_: Power On
                    {
                        ADBG (Concatenate ("PXP _ON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_ON return as VDID = 0xFFFFFFFF")
                        }
                        ElseIf ((GPRS (One) == Zero)){}
                        ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                        {
                            HPON ()
                            L23D ()
                        }
                    }

                    Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                    {
                        ADBG (Concatenate ("PXP _OFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_OFF return as VDID = 0xFFFFFFFF")
                        }
                        ElseIf ((GPRS (Zero) == Zero)){}
                        ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                        {
                            DL23 ()
                            HPOF ()
                        }
                    }
                }

                Method (GPPR, 0, NotSerialized)
                {
                    ADBG (Concatenate ("GPPR Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (WAKP))
                    {
                        If (((WAKP != Zero) && (WKEN == Zero)))
                        {
                            ADBG (Concatenate ("WAKE enable and keep CIO power on for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    If (CondRefOf (PCPB))
                    {
                        If ((PCPB != Zero))
                        {
                            ADBG (Concatenate ("PCIe core power veto bitmask is not Zero now, not allow for core power removal. For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    If (CondRefOf (DVES))
                    {
                        If ((DVES () == Zero))
                        {
                            ADBG (Concatenate ("DG Device core power removal is Denied for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    Return (One)
                }

                Method (GPRS, 1, Serialized)
                {
                    ADBG (Concatenate ("GPRS Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If ((PGRT == Zero))
                    {
                        Return (Zero)
                    }

                    If (CondRefOf (RD3C))
                    {
                        If ((RD3C != 0x02))
                        {
                            ADBG (Concatenate ("Skiping D3 Flow as D3Cold support is Disable for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((Arg0 != 0x02))
                            {
                                If (CondRefOf (CEMP))
                                {
                                    CEMP (One)
                                }
                            }

                            Return (Zero)
                        }
                    }

                    If (CondRefOf (PRMV))
                    {
                        If ((PRMV == One))
                        {
                            ADBG (Concatenate ("Skiping D3 Flow for Storage Device Mapped under VMD connected to ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    Return (One)
                }

                Method (PSTA, 0, NotSerialized)
                {
                    If ((VDID == 0xFFFFFFFF))
                    {
                        Return (Zero)
                    }

                    If ((PWRS == One))
                    {
                        If ((\_SB.GGOV (PWRP) == PWRA))
                        {
                            Return (One)
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    If ((RSTH == One))
                    {
                        If ((\_SB.GGOV (RSTP) == !RSTA))
                        {
                            Return (One)
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    Return (Zero)
                }

                Method (HPON, 0, NotSerialized)
                {
                    ADBG (Concatenate ("PON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (CEMP))
                    {
                        CEMP (One)
                    }

                    If (CondRefOf (WAKG))
                    {
                        If ((WAKG != Zero))
                        {
                            \_SB.SHPO (WAKG, One)
                            \_SB.CAGS (WAKG)
                            ADBG (Concatenate ("WAKG: set GPIO mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                    {
                        \_SB.PSD0 (SLOT)
                    }

                    Local7 = Zero
                    If (CondRefOf (RTOH))
                    {
                        Local7 = RTOH (SLOT)
                    }

                    If ((Local7 == Zero))
                    {
                        If (CondRefOf (PWRG))
                        {
                            If (CondRefOf (WOFF))
                            {
                                If ((WOFF != Zero))
                                {
                                    Local0 = ((Timer - WOFF) / 0x2710)
                                    If ((Local0 < PDOD))
                                    {
                                        Sleep ((PDOD - Local0))
                                        ADBG (Concatenate ("Rtd3Pcie Generic _ON Sleep time : ", ToHexString ((PDOD - Local0))))
                                        ADBG (Concatenate ("Rtd3Pcie Generic _ON Local0 time : ", ToHexString (Local0)))
                                    }

                                    WOFF = Zero
                                }
                            }

                            ADBG (Concatenate ("Rtd3Pcie Generic _ON PDOD time : ", ToHexString (PDOD)))
                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Current time : ", ToHexString (Timer)))
                            \PIN.ON (PWRG)
                            Local0 = Zero
                            If (CondRefOf (\R3D0))
                            {
                                Local0 = \R3D0 (PRTP, SLOT)
                            }

                            If ((Local0 == Zero))
                            {
                                Sleep (PEP0)
                            }
                        }

                        If (CondRefOf (SCLK))
                        {
                            SPCO (SCLK, One)
                        }

                        If (CondRefOf (RSTG))
                        {
                            \PIN.OFF (RSTG)
                        }
                    }
                }

                Method (HPOF, 0, NotSerialized)
                {
                    ADBG (Concatenate ("POFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    Local1 = (LNRD / 0x03E8)
                    Sleep (Local1)
                    Local7 = Zero
                    If (CondRefOf (RTFH))
                    {
                        Local7 = RTFH (SLOT)
                    }

                    If ((Local7 == Zero))
                    {
                        If (CondRefOf (RSTG))
                        {
                            \PIN.ON (RSTG)
                        }

                        If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                        {
                            \_SB.PSD3 (SLOT)
                        }

                        If (CondRefOf (SCLK))
                        {
                            SPCO (SCLK, Zero)
                        }

                        If (CondRefOf (PWRG))
                        {
                            If ((GPPR () == One))
                            {
                                \PIN.OFF (PWRG)
                            }

                            If (CondRefOf (WOFF))
                            {
                                WOFF = Timer
                            }
                        }
                    }

                    If (CondRefOf (WAKG))
                    {
                        If (((WAKG != Zero) && WKEN))
                        {
                            \_SB.SHPO (WAKG, Zero)
                            ADBG (Concatenate ("WAKG: set ACPI mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    ADBG (Concatenate ("Rtd3Pcie _OFF TOFF time : ", ToHexString (WOFF)))
                    If (CondRefOf (CEMP))
                    {
                        CEMP (Zero)
                    }
                }

                Method (_PR0, 0, NotSerialized)  // _PR0: Power Resources for D0
                {
                    If (CondRefOf (RSTG)){}
                    If (CondRefOf (PWRG)){}
                    If (CondRefOf (WAKG)){}
                    If (CondRefOf (SCLK)){}
                    If (CondRefOf (HPR0))
                    {
                        Return (HPR0 ())
                    }

                    Return (Package (0x01)
                    {
                        RAPR, 
                    })
                }

                Method (_PR3, 0, NotSerialized)  // _PR3: Power Resources for D3hot
                {
                    If (CondRefOf (HPR3))
                    {
                        Return (HPR3 ())
                    }

                    Return (Package (0x01)
                    {
                        RAPR, 
                    })
                }

                Method (UPRD, 1, Serialized)
                {
                    If ((Arg0 <= 0x2710))
                    {
                        LNRD = Arg0
                    }

                    Return (LNRD) /* \_SB_.PC00.RP02.LNRD */
                }

                Method (XPEH, 0, NotSerialized)
                {
                    If (WKEN)
                    {
                        If ((WAKS == One))
                        {
                            \_SB.SHPO (WAKG, One)
                        }

                        Notify (THRP, 0x02) // Device Wake
                    }

                    Return (Zero)
                }

                Method (GP02, 0, NotSerialized)
                {
                    If (\_SB.ISME (WAKG))
                    {
                        XPEH ()
                        \_SB.CAGS (WAKG)
                    }

                    Return (Zero)
                }
            }

            Scope (\_GPE)
            {
                Method (XX02, 0, NotSerialized)
                {
                    \_SB.PC00.RP02.XPEH ()
                }
            }
        }
    }

    Scope (\_SB.PC00.RP03)
    {
        Field (R3NV, AnyAcc, NoLock, Preserve)
        {
            Offset (0x1C), 
            RD3S,   1, 
            S0WS,   3, 
            RSTH,   1, 
            RSTA,   1, 
            PWRS,   1, 
            PWRA,   1, 
            WAKS,   1, 
            WAKA,   1, 
            CLQS,   1, 
            CLQN,   4, 
            DS4S,   1, 
            RSTP,   32, 
            PWRP,   32, 
            WAKH,   32
        }

        If ((RD3S == One))
        {
            Scope (\_SB.PC00.RP03)
            {
                Alias (\_SB.PC00.RP03, THRP)
                If ((CLQS == One))
                {
                    Name (SCLK, 0xFF)
                    SCLK = CLQN /* \_SB_.PC00.RP03.CLQN */
                }

                Name (WAKP, Zero)
                Name (WAKG, Zero)
                WAKG = WAKH /* \_SB_.PC00.RP03.WAKH */
                If ((RSTH == One))
                {
                    Name (RSTG, Package (0x02)
                    {
                        Zero, 
                        Zero
                    })
                    RSTG [Zero] = RSTP /* \_SB_.PC00.RP03.RSTP */
                    RSTG [One] = RSTA /* \_SB_.PC00.RP03.RSTA */
                }

                If ((PWRS == One))
                {
                    Name (PWRG, Package (0x02)
                    {
                        Zero, 
                        Zero
                    })
                    PWRG [Zero] = PWRP /* \_SB_.PC00.RP03.PWRP */
                    PWRG [One] = PWRA /* \_SB_.PC00.RP03.PWRA */
                }

                Name (WKEN, Zero)
                Name (WOFF, Zero)
                Name (LNRD, Zero)
                Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                {
                    If (CondRefOf (S0WS))
                    {
                        Return (S0WS) /* \_SB_.PC00.RP03.S0WS */
                    }

                    ADBG (Concatenate ("_S0W For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (RD3C))
                    {
                        If ((RD3C == 0x02))
                        {
                            ADBG (Concatenate ("_S0W - D3 Cold Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (0x04)
                        }
                        ElseIf ((RD3C == One))
                        {
                            ADBG (Concatenate ("_S0W - D3 Hot For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (0x03)
                        }
                    }

                    ADBG (Concatenate ("_S0W - D0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    Return (Zero)
                }

                Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                {
                    ADBG (Concatenate ("_DSW For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (Arg1)
                    {
                        WKEN = One
                        ADBG (Concatenate ("_DSW Sx Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                    ElseIf ((Arg0 && Arg2))
                    {
                        WKEN = One
                        ADBG (Concatenate ("_DSW D3 Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                    Else
                    {
                        WKEN = Zero
                        ADBG (Concatenate ("_DSW D0 Wake Disable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                }

                Method (PPS0, 0, Serialized)
                {
                    ADBG (Concatenate ("PPS0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                    ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                }

                Method (PPS3, 0, Serialized)
                {
                    ADBG (Concatenate ("PPS3 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                    ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                }

                PowerResource (RAPR, 0x00, 0x0000)
                {
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        ADBG (Concatenate ("PXP _STA Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_STA return 0 as VDID = 0xFFFFFFFF")
                            Return (Zero)
                        }

                        If ((GPRS (0x02) == Zero))
                        {
                            Return (Zero)
                        }

                        If (CondRefOf (HSTA))
                        {
                            Return (HSTA ())
                        }

                        Return (PSTA ())
                    }

                    Method (_ON, 0, NotSerialized)  // _ON_: Power On
                    {
                        ADBG (Concatenate ("PXP _ON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_ON return as VDID = 0xFFFFFFFF")
                        }
                        ElseIf ((GPRS (One) == Zero)){}
                        ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                        {
                            HPON ()
                            L23D ()
                        }
                    }

                    Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                    {
                        ADBG (Concatenate ("PXP _OFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_OFF return as VDID = 0xFFFFFFFF")
                        }
                        ElseIf ((GPRS (Zero) == Zero)){}
                        ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                        {
                            DL23 ()
                            HPOF ()
                        }
                    }
                }

                Method (GPPR, 0, NotSerialized)
                {
                    ADBG (Concatenate ("GPPR Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (WAKP))
                    {
                        If (((WAKP != Zero) && (WKEN == Zero)))
                        {
                            ADBG (Concatenate ("WAKE enable and keep CIO power on for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    If (CondRefOf (PCPB))
                    {
                        If ((PCPB != Zero))
                        {
                            ADBG (Concatenate ("PCIe core power veto bitmask is not Zero now, not allow for core power removal. For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    If (CondRefOf (DVES))
                    {
                        If ((DVES () == Zero))
                        {
                            ADBG (Concatenate ("DG Device core power removal is Denied for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    Return (One)
                }

                Method (GPRS, 1, Serialized)
                {
                    ADBG (Concatenate ("GPRS Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If ((PGRT == Zero))
                    {
                        Return (Zero)
                    }

                    If (CondRefOf (RD3C))
                    {
                        If ((RD3C != 0x02))
                        {
                            ADBG (Concatenate ("Skiping D3 Flow as D3Cold support is Disable for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((Arg0 != 0x02))
                            {
                                If (CondRefOf (CEMP))
                                {
                                    CEMP (One)
                                }
                            }

                            Return (Zero)
                        }
                    }

                    If (CondRefOf (PRMV))
                    {
                        If ((PRMV == One))
                        {
                            ADBG (Concatenate ("Skiping D3 Flow for Storage Device Mapped under VMD connected to ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    Return (One)
                }

                Method (PSTA, 0, NotSerialized)
                {
                    If ((VDID == 0xFFFFFFFF))
                    {
                        Return (Zero)
                    }

                    If ((PWRS == One))
                    {
                        If ((\_SB.GGOV (PWRP) == PWRA))
                        {
                            Return (One)
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    If ((RSTH == One))
                    {
                        If ((\_SB.GGOV (RSTP) == !RSTA))
                        {
                            Return (One)
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    Return (Zero)
                }

                Method (HPON, 0, NotSerialized)
                {
                    ADBG (Concatenate ("PON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (CEMP))
                    {
                        CEMP (One)
                    }

                    If (CondRefOf (WAKG))
                    {
                        If ((WAKG != Zero))
                        {
                            \_SB.SHPO (WAKG, One)
                            \_SB.CAGS (WAKG)
                            ADBG (Concatenate ("WAKG: set GPIO mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                    {
                        \_SB.PSD0 (SLOT)
                    }

                    Local7 = Zero
                    If (CondRefOf (RTOH))
                    {
                        Local7 = RTOH (SLOT)
                    }

                    If ((Local7 == Zero))
                    {
                        If (CondRefOf (PWRG))
                        {
                            If (CondRefOf (WOFF))
                            {
                                If ((WOFF != Zero))
                                {
                                    Local0 = ((Timer - WOFF) / 0x2710)
                                    If ((Local0 < PDOD))
                                    {
                                        Sleep ((PDOD - Local0))
                                        ADBG (Concatenate ("Rtd3Pcie Generic _ON Sleep time : ", ToHexString ((PDOD - Local0))))
                                        ADBG (Concatenate ("Rtd3Pcie Generic _ON Local0 time : ", ToHexString (Local0)))
                                    }

                                    WOFF = Zero
                                }
                            }

                            ADBG (Concatenate ("Rtd3Pcie Generic _ON PDOD time : ", ToHexString (PDOD)))
                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Current time : ", ToHexString (Timer)))
                            \PIN.ON (PWRG)
                            Local0 = Zero
                            If (CondRefOf (\R3D0))
                            {
                                Local0 = \R3D0 (PRTP, SLOT)
                            }

                            If ((Local0 == Zero))
                            {
                                Sleep (PEP0)
                            }
                        }

                        If (CondRefOf (SCLK))
                        {
                            SPCO (SCLK, One)
                        }

                        If (CondRefOf (RSTG))
                        {
                            \PIN.OFF (RSTG)
                        }
                    }
                }

                Method (HPOF, 0, NotSerialized)
                {
                    ADBG (Concatenate ("POFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    Local1 = (LNRD / 0x03E8)
                    Sleep (Local1)
                    Local7 = Zero
                    If (CondRefOf (RTFH))
                    {
                        Local7 = RTFH (SLOT)
                    }

                    If ((Local7 == Zero))
                    {
                        If (CondRefOf (RSTG))
                        {
                            \PIN.ON (RSTG)
                        }

                        If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                        {
                            \_SB.PSD3 (SLOT)
                        }

                        If (CondRefOf (SCLK))
                        {
                            SPCO (SCLK, Zero)
                        }

                        If (CondRefOf (PWRG))
                        {
                            If ((GPPR () == One))
                            {
                                \PIN.OFF (PWRG)
                            }

                            If (CondRefOf (WOFF))
                            {
                                WOFF = Timer
                            }
                        }
                    }

                    If (CondRefOf (WAKG))
                    {
                        If (((WAKG != Zero) && WKEN))
                        {
                            \_SB.SHPO (WAKG, Zero)
                            ADBG (Concatenate ("WAKG: set ACPI mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    ADBG (Concatenate ("Rtd3Pcie _OFF TOFF time : ", ToHexString (WOFF)))
                    If (CondRefOf (CEMP))
                    {
                        CEMP (Zero)
                    }
                }

                Method (_PR0, 0, NotSerialized)  // _PR0: Power Resources for D0
                {
                    If (CondRefOf (RSTG)){}
                    If (CondRefOf (PWRG)){}
                    If (CondRefOf (WAKG)){}
                    If (CondRefOf (SCLK)){}
                    If (CondRefOf (HPR0))
                    {
                        Return (HPR0 ())
                    }

                    Return (Package (0x01)
                    {
                        RAPR, 
                    })
                }

                Method (_PR3, 0, NotSerialized)  // _PR3: Power Resources for D3hot
                {
                    If (CondRefOf (HPR3))
                    {
                        Return (HPR3 ())
                    }

                    Return (Package (0x01)
                    {
                        RAPR, 
                    })
                }

                Method (UPRD, 1, Serialized)
                {
                    If ((Arg0 <= 0x2710))
                    {
                        LNRD = Arg0
                    }

                    Return (LNRD) /* \_SB_.PC00.RP03.LNRD */
                }

                Method (XPEH, 0, NotSerialized)
                {
                    If (WKEN)
                    {
                        If ((WAKS == One))
                        {
                            \_SB.SHPO (WAKG, One)
                        }

                        Notify (THRP, 0x02) // Device Wake
                    }

                    Return (Zero)
                }

                Method (GP03, 0, NotSerialized)
                {
                    If (\_SB.ISME (WAKG))
                    {
                        XPEH ()
                        \_SB.CAGS (WAKG)
                    }

                    Return (Zero)
                }
            }

            Scope (\_GPE)
            {
                Method (XX03, 0, NotSerialized)
                {
                    \_SB.PC00.RP03.XPEH ()
                }
            }
        }
    }

    Scope (\_SB.PC00.RP04)
    {
        Field (R3NV, AnyAcc, NoLock, Preserve)
        {
            Offset (0x2A), 
            RD3S,   1, 
            S0WS,   3, 
            RSTH,   1, 
            RSTA,   1, 
            PWRS,   1, 
            PWRA,   1, 
            WAKS,   1, 
            WAKA,   1, 
            CLQS,   1, 
            CLQN,   4, 
            DS4S,   1, 
            RSTP,   32, 
            PWRP,   32, 
            WAKH,   32
        }

        If ((RD3S == One))
        {
            Scope (\_SB.PC00.RP04)
            {
                Alias (\_SB.PC00.RP04, THRP)
                If ((CLQS == One))
                {
                    Name (SCLK, 0xFF)
                    SCLK = CLQN /* \_SB_.PC00.RP04.CLQN */
                }

                Name (WAKP, Zero)
                Name (WAKG, Zero)
                WAKG = WAKH /* \_SB_.PC00.RP04.WAKH */
                If ((RSTH == One))
                {
                    Name (RSTG, Package (0x02)
                    {
                        Zero, 
                        Zero
                    })
                    RSTG [Zero] = RSTP /* \_SB_.PC00.RP04.RSTP */
                    RSTG [One] = RSTA /* \_SB_.PC00.RP04.RSTA */
                }

                If ((PWRS == One))
                {
                    Name (PWRG, Package (0x02)
                    {
                        Zero, 
                        Zero
                    })
                    PWRG [Zero] = PWRP /* \_SB_.PC00.RP04.PWRP */
                    PWRG [One] = PWRA /* \_SB_.PC00.RP04.PWRA */
                }

                Name (WKEN, Zero)
                Name (WOFF, Zero)
                Name (LNRD, Zero)
                Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                {
                    If (CondRefOf (S0WS))
                    {
                        Return (S0WS) /* \_SB_.PC00.RP04.S0WS */
                    }

                    ADBG (Concatenate ("_S0W For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (RD3C))
                    {
                        If ((RD3C == 0x02))
                        {
                            ADBG (Concatenate ("_S0W - D3 Cold Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (0x04)
                        }
                        ElseIf ((RD3C == One))
                        {
                            ADBG (Concatenate ("_S0W - D3 Hot For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (0x03)
                        }
                    }

                    ADBG (Concatenate ("_S0W - D0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    Return (Zero)
                }

                Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                {
                    ADBG (Concatenate ("_DSW For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (Arg1)
                    {
                        WKEN = One
                        ADBG (Concatenate ("_DSW Sx Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                    ElseIf ((Arg0 && Arg2))
                    {
                        WKEN = One
                        ADBG (Concatenate ("_DSW D3 Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                    Else
                    {
                        WKEN = Zero
                        ADBG (Concatenate ("_DSW D0 Wake Disable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                }

                Method (PPS0, 0, Serialized)
                {
                    ADBG (Concatenate ("PPS0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                    ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                }

                Method (PPS3, 0, Serialized)
                {
                    ADBG (Concatenate ("PPS3 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                    ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                }

                PowerResource (RAPR, 0x00, 0x0000)
                {
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        ADBG (Concatenate ("PXP _STA Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_STA return 0 as VDID = 0xFFFFFFFF")
                            Return (Zero)
                        }

                        If ((GPRS (0x02) == Zero))
                        {
                            Return (Zero)
                        }

                        If (CondRefOf (HSTA))
                        {
                            Return (HSTA ())
                        }

                        Return (PSTA ())
                    }

                    Method (_ON, 0, NotSerialized)  // _ON_: Power On
                    {
                        ADBG (Concatenate ("PXP _ON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_ON return as VDID = 0xFFFFFFFF")
                        }
                        ElseIf ((GPRS (One) == Zero)){}
                        ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                        {
                            HPON ()
                            L23D ()
                        }
                    }

                    Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                    {
                        ADBG (Concatenate ("PXP _OFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_OFF return as VDID = 0xFFFFFFFF")
                        }
                        ElseIf ((GPRS (Zero) == Zero)){}
                        ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                        {
                            DL23 ()
                            HPOF ()
                        }
                    }
                }

                Method (GPPR, 0, NotSerialized)
                {
                    ADBG (Concatenate ("GPPR Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (WAKP))
                    {
                        If (((WAKP != Zero) && (WKEN == Zero)))
                        {
                            ADBG (Concatenate ("WAKE enable and keep CIO power on for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    If (CondRefOf (PCPB))
                    {
                        If ((PCPB != Zero))
                        {
                            ADBG (Concatenate ("PCIe core power veto bitmask is not Zero now, not allow for core power removal. For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    If (CondRefOf (DVES))
                    {
                        If ((DVES () == Zero))
                        {
                            ADBG (Concatenate ("DG Device core power removal is Denied for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    Return (One)
                }

                Method (GPRS, 1, Serialized)
                {
                    ADBG (Concatenate ("GPRS Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If ((PGRT == Zero))
                    {
                        Return (Zero)
                    }

                    If (CondRefOf (RD3C))
                    {
                        If ((RD3C != 0x02))
                        {
                            ADBG (Concatenate ("Skiping D3 Flow as D3Cold support is Disable for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((Arg0 != 0x02))
                            {
                                If (CondRefOf (CEMP))
                                {
                                    CEMP (One)
                                }
                            }

                            Return (Zero)
                        }
                    }

                    If (CondRefOf (PRMV))
                    {
                        If ((PRMV == One))
                        {
                            ADBG (Concatenate ("Skiping D3 Flow for Storage Device Mapped under VMD connected to ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    Return (One)
                }

                Method (PSTA, 0, NotSerialized)
                {
                    If ((VDID == 0xFFFFFFFF))
                    {
                        Return (Zero)
                    }

                    If ((PWRS == One))
                    {
                        If ((\_SB.GGOV (PWRP) == PWRA))
                        {
                            Return (One)
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    If ((RSTH == One))
                    {
                        If ((\_SB.GGOV (RSTP) == !RSTA))
                        {
                            Return (One)
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    Return (Zero)
                }

                Method (HPON, 0, NotSerialized)
                {
                    ADBG (Concatenate ("PON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (CEMP))
                    {
                        CEMP (One)
                    }

                    If (CondRefOf (WAKG))
                    {
                        If ((WAKG != Zero))
                        {
                            \_SB.SHPO (WAKG, One)
                            \_SB.CAGS (WAKG)
                            ADBG (Concatenate ("WAKG: set GPIO mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                    {
                        \_SB.PSD0 (SLOT)
                    }

                    Local7 = Zero
                    If (CondRefOf (RTOH))
                    {
                        Local7 = RTOH (SLOT)
                    }

                    If ((Local7 == Zero))
                    {
                        If (CondRefOf (PWRG))
                        {
                            If (CondRefOf (WOFF))
                            {
                                If ((WOFF != Zero))
                                {
                                    Local0 = ((Timer - WOFF) / 0x2710)
                                    If ((Local0 < PDOD))
                                    {
                                        Sleep ((PDOD - Local0))
                                        ADBG (Concatenate ("Rtd3Pcie Generic _ON Sleep time : ", ToHexString ((PDOD - Local0))))
                                        ADBG (Concatenate ("Rtd3Pcie Generic _ON Local0 time : ", ToHexString (Local0)))
                                    }

                                    WOFF = Zero
                                }
                            }

                            ADBG (Concatenate ("Rtd3Pcie Generic _ON PDOD time : ", ToHexString (PDOD)))
                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Current time : ", ToHexString (Timer)))
                            \PIN.ON (PWRG)
                            Local0 = Zero
                            If (CondRefOf (\R3D0))
                            {
                                Local0 = \R3D0 (PRTP, SLOT)
                            }

                            If ((Local0 == Zero))
                            {
                                Sleep (PEP0)
                            }
                        }

                        If (CondRefOf (SCLK))
                        {
                            SPCO (SCLK, One)
                        }

                        If (CondRefOf (RSTG))
                        {
                            \PIN.OFF (RSTG)
                        }
                    }
                }

                Method (HPOF, 0, NotSerialized)
                {
                    ADBG (Concatenate ("POFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    Local1 = (LNRD / 0x03E8)
                    Sleep (Local1)
                    Local7 = Zero
                    If (CondRefOf (RTFH))
                    {
                        Local7 = RTFH (SLOT)
                    }

                    If ((Local7 == Zero))
                    {
                        If (CondRefOf (RSTG))
                        {
                            \PIN.ON (RSTG)
                        }

                        If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                        {
                            \_SB.PSD3 (SLOT)
                        }

                        If (CondRefOf (SCLK))
                        {
                            SPCO (SCLK, Zero)
                        }

                        If (CondRefOf (PWRG))
                        {
                            If ((GPPR () == One))
                            {
                                \PIN.OFF (PWRG)
                            }

                            If (CondRefOf (WOFF))
                            {
                                WOFF = Timer
                            }
                        }
                    }

                    If (CondRefOf (WAKG))
                    {
                        If (((WAKG != Zero) && WKEN))
                        {
                            \_SB.SHPO (WAKG, Zero)
                            ADBG (Concatenate ("WAKG: set ACPI mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    ADBG (Concatenate ("Rtd3Pcie _OFF TOFF time : ", ToHexString (WOFF)))
                    If (CondRefOf (CEMP))
                    {
                        CEMP (Zero)
                    }
                }

                Method (_PR0, 0, NotSerialized)  // _PR0: Power Resources for D0
                {
                    If (CondRefOf (RSTG)){}
                    If (CondRefOf (PWRG)){}
                    If (CondRefOf (WAKG)){}
                    If (CondRefOf (SCLK)){}
                    If (CondRefOf (HPR0))
                    {
                        Return (HPR0 ())
                    }

                    Return (Package (0x01)
                    {
                        RAPR, 
                    })
                }

                Method (_PR3, 0, NotSerialized)  // _PR3: Power Resources for D3hot
                {
                    If (CondRefOf (HPR3))
                    {
                        Return (HPR3 ())
                    }

                    Return (Package (0x01)
                    {
                        RAPR, 
                    })
                }

                Method (UPRD, 1, Serialized)
                {
                    If ((Arg0 <= 0x2710))
                    {
                        LNRD = Arg0
                    }

                    Return (LNRD) /* \_SB_.PC00.RP04.LNRD */
                }

                Method (XPEH, 0, NotSerialized)
                {
                    If (WKEN)
                    {
                        If ((WAKS == One))
                        {
                            \_SB.SHPO (WAKG, One)
                        }

                        Notify (THRP, 0x02) // Device Wake
                    }

                    Return (Zero)
                }

                Method (GP04, 0, NotSerialized)
                {
                    If (\_SB.ISME (WAKG))
                    {
                        XPEH ()
                        \_SB.CAGS (WAKG)
                    }

                    Return (Zero)
                }
            }

            Scope (\_GPE)
            {
                Method (XX04, 0, NotSerialized)
                {
                    \_SB.PC00.RP04.XPEH ()
                }
            }
        }
    }

    Scope (\_SB.PC00.RP05)
    {
        Field (R3NV, AnyAcc, NoLock, Preserve)
        {
            Offset (0x38), 
            RD3S,   1, 
            S0WS,   3, 
            RSTH,   1, 
            RSTA,   1, 
            PWRS,   1, 
            PWRA,   1, 
            WAKS,   1, 
            WAKA,   1, 
            CLQS,   1, 
            CLQN,   4, 
            DS4S,   1, 
            RSTP,   32, 
            PWRP,   32, 
            WAKH,   32
        }

        If ((RD3S == One))
        {
            Scope (\_SB.PC00.RP05)
            {
                Alias (\_SB.PC00.RP05, THRP)
                If ((CLQS == One))
                {
                    Name (SCLK, 0xFF)
                    SCLK = CLQN /* \_SB_.PC00.RP05.CLQN */
                }

                Name (WAKP, Zero)
                Name (WAKG, Zero)
                WAKG = WAKH /* \_SB_.PC00.RP05.WAKH */
                If ((RSTH == One))
                {
                    Name (RSTG, Package (0x02)
                    {
                        Zero, 
                        Zero
                    })
                    RSTG [Zero] = RSTP /* \_SB_.PC00.RP05.RSTP */
                    RSTG [One] = RSTA /* \_SB_.PC00.RP05.RSTA */
                }

                If ((PWRS == One))
                {
                    Name (PWRG, Package (0x02)
                    {
                        Zero, 
                        Zero
                    })
                    PWRG [Zero] = PWRP /* \_SB_.PC00.RP05.PWRP */
                    PWRG [One] = PWRA /* \_SB_.PC00.RP05.PWRA */
                }

                Name (WKEN, Zero)
                Name (WOFF, Zero)
                Name (LNRD, Zero)
                Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                {
                    If (CondRefOf (S0WS))
                    {
                        Return (S0WS) /* \_SB_.PC00.RP05.S0WS */
                    }

                    ADBG (Concatenate ("_S0W For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (RD3C))
                    {
                        If ((RD3C == 0x02))
                        {
                            ADBG (Concatenate ("_S0W - D3 Cold Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (0x04)
                        }
                        ElseIf ((RD3C == One))
                        {
                            ADBG (Concatenate ("_S0W - D3 Hot For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (0x03)
                        }
                    }

                    ADBG (Concatenate ("_S0W - D0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    Return (Zero)
                }

                Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                {
                    ADBG (Concatenate ("_DSW For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (Arg1)
                    {
                        WKEN = One
                        ADBG (Concatenate ("_DSW Sx Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                    ElseIf ((Arg0 && Arg2))
                    {
                        WKEN = One
                        ADBG (Concatenate ("_DSW D3 Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                    Else
                    {
                        WKEN = Zero
                        ADBG (Concatenate ("_DSW D0 Wake Disable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                }

                Method (PPS0, 0, Serialized)
                {
                    ADBG (Concatenate ("PPS0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                    ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                }

                Method (PPS3, 0, Serialized)
                {
                    ADBG (Concatenate ("PPS3 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                    ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                }

                PowerResource (RAPR, 0x00, 0x0000)
                {
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        ADBG (Concatenate ("PXP _STA Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_STA return 0 as VDID = 0xFFFFFFFF")
                            Return (Zero)
                        }

                        If ((GPRS (0x02) == Zero))
                        {
                            Return (Zero)
                        }

                        If (CondRefOf (HSTA))
                        {
                            Return (HSTA ())
                        }

                        Return (PSTA ())
                    }

                    Method (_ON, 0, NotSerialized)  // _ON_: Power On
                    {
                        ADBG (Concatenate ("PXP _ON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_ON return as VDID = 0xFFFFFFFF")
                        }
                        ElseIf ((GPRS (One) == Zero)){}
                        ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                        {
                            HPON ()
                            L23D ()
                        }
                    }

                    Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                    {
                        ADBG (Concatenate ("PXP _OFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_OFF return as VDID = 0xFFFFFFFF")
                        }
                        ElseIf ((GPRS (Zero) == Zero)){}
                        ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                        {
                            DL23 ()
                            HPOF ()
                        }
                    }
                }

                Method (GPPR, 0, NotSerialized)
                {
                    ADBG (Concatenate ("GPPR Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (WAKP))
                    {
                        If (((WAKP != Zero) && (WKEN == Zero)))
                        {
                            ADBG (Concatenate ("WAKE enable and keep CIO power on for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    If (CondRefOf (PCPB))
                    {
                        If ((PCPB != Zero))
                        {
                            ADBG (Concatenate ("PCIe core power veto bitmask is not Zero now, not allow for core power removal. For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    If (CondRefOf (DVES))
                    {
                        If ((DVES () == Zero))
                        {
                            ADBG (Concatenate ("DG Device core power removal is Denied for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    Return (One)
                }

                Method (GPRS, 1, Serialized)
                {
                    ADBG (Concatenate ("GPRS Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If ((PGRT == Zero))
                    {
                        Return (Zero)
                    }

                    If (CondRefOf (RD3C))
                    {
                        If ((RD3C != 0x02))
                        {
                            ADBG (Concatenate ("Skiping D3 Flow as D3Cold support is Disable for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((Arg0 != 0x02))
                            {
                                If (CondRefOf (CEMP))
                                {
                                    CEMP (One)
                                }
                            }

                            Return (Zero)
                        }
                    }

                    If (CondRefOf (PRMV))
                    {
                        If ((PRMV == One))
                        {
                            ADBG (Concatenate ("Skiping D3 Flow for Storage Device Mapped under VMD connected to ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    Return (One)
                }

                Method (PSTA, 0, NotSerialized)
                {
                    If ((VDID == 0xFFFFFFFF))
                    {
                        Return (Zero)
                    }

                    If ((PWRS == One))
                    {
                        If ((\_SB.GGOV (PWRP) == PWRA))
                        {
                            Return (One)
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    If ((RSTH == One))
                    {
                        If ((\_SB.GGOV (RSTP) == !RSTA))
                        {
                            Return (One)
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    Return (Zero)
                }

                Method (HPON, 0, NotSerialized)
                {
                    ADBG (Concatenate ("PON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (CEMP))
                    {
                        CEMP (One)
                    }

                    If (CondRefOf (WAKG))
                    {
                        If ((WAKG != Zero))
                        {
                            \_SB.SHPO (WAKG, One)
                            \_SB.CAGS (WAKG)
                            ADBG (Concatenate ("WAKG: set GPIO mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                    {
                        \_SB.PSD0 (SLOT)
                    }

                    Local7 = Zero
                    If (CondRefOf (RTOH))
                    {
                        Local7 = RTOH (SLOT)
                    }

                    If ((Local7 == Zero))
                    {
                        If (CondRefOf (PWRG))
                        {
                            If (CondRefOf (WOFF))
                            {
                                If ((WOFF != Zero))
                                {
                                    Local0 = ((Timer - WOFF) / 0x2710)
                                    If ((Local0 < PDOD))
                                    {
                                        Sleep ((PDOD - Local0))
                                        ADBG (Concatenate ("Rtd3Pcie Generic _ON Sleep time : ", ToHexString ((PDOD - Local0))))
                                        ADBG (Concatenate ("Rtd3Pcie Generic _ON Local0 time : ", ToHexString (Local0)))
                                    }

                                    WOFF = Zero
                                }
                            }

                            ADBG (Concatenate ("Rtd3Pcie Generic _ON PDOD time : ", ToHexString (PDOD)))
                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Current time : ", ToHexString (Timer)))
                            \PIN.ON (PWRG)
                            Local0 = Zero
                            If (CondRefOf (\R3D0))
                            {
                                Local0 = \R3D0 (PRTP, SLOT)
                            }

                            If ((Local0 == Zero))
                            {
                                Sleep (PEP0)
                            }
                        }

                        If (CondRefOf (SCLK))
                        {
                            SPCO (SCLK, One)
                        }

                        If (CondRefOf (RSTG))
                        {
                            \PIN.OFF (RSTG)
                        }
                    }
                }

                Method (HPOF, 0, NotSerialized)
                {
                    ADBG (Concatenate ("POFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    Local1 = (LNRD / 0x03E8)
                    Sleep (Local1)
                    Local7 = Zero
                    If (CondRefOf (RTFH))
                    {
                        Local7 = RTFH (SLOT)
                    }

                    If ((Local7 == Zero))
                    {
                        If (CondRefOf (RSTG))
                        {
                            \PIN.ON (RSTG)
                        }

                        If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                        {
                            \_SB.PSD3 (SLOT)
                        }

                        If (CondRefOf (SCLK))
                        {
                            SPCO (SCLK, Zero)
                        }

                        If (CondRefOf (PWRG))
                        {
                            If ((GPPR () == One))
                            {
                                \PIN.OFF (PWRG)
                            }

                            If (CondRefOf (WOFF))
                            {
                                WOFF = Timer
                            }
                        }
                    }

                    If (CondRefOf (WAKG))
                    {
                        If (((WAKG != Zero) && WKEN))
                        {
                            \_SB.SHPO (WAKG, Zero)
                            ADBG (Concatenate ("WAKG: set ACPI mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    ADBG (Concatenate ("Rtd3Pcie _OFF TOFF time : ", ToHexString (WOFF)))
                    If (CondRefOf (CEMP))
                    {
                        CEMP (Zero)
                    }
                }

                Method (_PR0, 0, NotSerialized)  // _PR0: Power Resources for D0
                {
                    If (CondRefOf (RSTG)){}
                    If (CondRefOf (PWRG)){}
                    If (CondRefOf (WAKG)){}
                    If (CondRefOf (SCLK)){}
                    If (CondRefOf (HPR0))
                    {
                        Return (HPR0 ())
                    }

                    Return (Package (0x01)
                    {
                        RAPR, 
                    })
                }

                Method (_PR3, 0, NotSerialized)  // _PR3: Power Resources for D3hot
                {
                    If (CondRefOf (HPR3))
                    {
                        Return (HPR3 ())
                    }

                    Return (Package (0x01)
                    {
                        RAPR, 
                    })
                }

                Method (UPRD, 1, Serialized)
                {
                    If ((Arg0 <= 0x2710))
                    {
                        LNRD = Arg0
                    }

                    Return (LNRD) /* \_SB_.PC00.RP05.LNRD */
                }

                Method (XPEH, 0, NotSerialized)
                {
                    If (WKEN)
                    {
                        If ((WAKS == One))
                        {
                            \_SB.SHPO (WAKG, One)
                        }

                        Notify (THRP, 0x02) // Device Wake
                    }

                    Return (Zero)
                }

                Method (GP05, 0, NotSerialized)
                {
                    If (\_SB.ISME (WAKG))
                    {
                        XPEH ()
                        \_SB.CAGS (WAKG)
                    }

                    Return (Zero)
                }
            }

            Scope (\_GPE)
            {
                Method (XX05, 0, NotSerialized)
                {
                    \_SB.PC00.RP05.XPEH ()
                }
            }
        }
    }

    Scope (\_SB.PC00.RP06)
    {
        Field (R3NV, AnyAcc, NoLock, Preserve)
        {
            Offset (0x46), 
            RD3S,   1, 
            S0WS,   3, 
            RSTH,   1, 
            RSTA,   1, 
            PWRS,   1, 
            PWRA,   1, 
            WAKS,   1, 
            WAKA,   1, 
            CLQS,   1, 
            CLQN,   4, 
            DS4S,   1, 
            RSTP,   32, 
            PWRP,   32, 
            WAKH,   32
        }

        If ((RD3S == One))
        {
            Scope (\_SB.PC00.RP06)
            {
                Alias (\_SB.PC00.RP06, THRP)
                If ((CLQS == One))
                {
                    Name (SCLK, 0xFF)
                    SCLK = CLQN /* \_SB_.PC00.RP06.CLQN */
                }

                Name (WAKP, Zero)
                Name (WAKG, Zero)
                WAKG = WAKH /* \_SB_.PC00.RP06.WAKH */
                If ((RSTH == One))
                {
                    Name (RSTG, Package (0x02)
                    {
                        Zero, 
                        Zero
                    })
                    RSTG [Zero] = RSTP /* \_SB_.PC00.RP06.RSTP */
                    RSTG [One] = RSTA /* \_SB_.PC00.RP06.RSTA */
                }

                If ((PWRS == One))
                {
                    Name (PWRG, Package (0x02)
                    {
                        Zero, 
                        Zero
                    })
                    PWRG [Zero] = PWRP /* \_SB_.PC00.RP06.PWRP */
                    PWRG [One] = PWRA /* \_SB_.PC00.RP06.PWRA */
                }

                Name (WKEN, Zero)
                Name (WOFF, Zero)
                Name (LNRD, Zero)
                Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                {
                    If (CondRefOf (S0WS))
                    {
                        Return (S0WS) /* \_SB_.PC00.RP06.S0WS */
                    }

                    ADBG (Concatenate ("_S0W For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (RD3C))
                    {
                        If ((RD3C == 0x02))
                        {
                            ADBG (Concatenate ("_S0W - D3 Cold Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (0x04)
                        }
                        ElseIf ((RD3C == One))
                        {
                            ADBG (Concatenate ("_S0W - D3 Hot For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (0x03)
                        }
                    }

                    ADBG (Concatenate ("_S0W - D0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    Return (Zero)
                }

                Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                {
                    ADBG (Concatenate ("_DSW For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (Arg1)
                    {
                        WKEN = One
                        ADBG (Concatenate ("_DSW Sx Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                    ElseIf ((Arg0 && Arg2))
                    {
                        WKEN = One
                        ADBG (Concatenate ("_DSW D3 Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                    Else
                    {
                        WKEN = Zero
                        ADBG (Concatenate ("_DSW D0 Wake Disable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                }

                Method (PPS0, 0, Serialized)
                {
                    ADBG (Concatenate ("PPS0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                    ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                }

                Method (PPS3, 0, Serialized)
                {
                    ADBG (Concatenate ("PPS3 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                    ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                }

                PowerResource (RAPR, 0x00, 0x0000)
                {
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        ADBG (Concatenate ("PXP _STA Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_STA return 0 as VDID = 0xFFFFFFFF")
                            Return (Zero)
                        }

                        If ((GPRS (0x02) == Zero))
                        {
                            Return (Zero)
                        }

                        If (CondRefOf (HSTA))
                        {
                            Return (HSTA ())
                        }

                        Return (PSTA ())
                    }

                    Method (_ON, 0, NotSerialized)  // _ON_: Power On
                    {
                        ADBG (Concatenate ("PXP _ON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_ON return as VDID = 0xFFFFFFFF")
                        }
                        ElseIf ((GPRS (One) == Zero)){}
                        ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                        {
                            HPON ()
                            L23D ()
                        }
                    }

                    Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                    {
                        ADBG (Concatenate ("PXP _OFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_OFF return as VDID = 0xFFFFFFFF")
                        }
                        ElseIf ((GPRS (Zero) == Zero)){}
                        ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                        {
                            DL23 ()
                            HPOF ()
                        }
                    }
                }

                Method (GPPR, 0, NotSerialized)
                {
                    ADBG (Concatenate ("GPPR Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (WAKP))
                    {
                        If (((WAKP != Zero) && (WKEN == Zero)))
                        {
                            ADBG (Concatenate ("WAKE enable and keep CIO power on for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    If (CondRefOf (PCPB))
                    {
                        If ((PCPB != Zero))
                        {
                            ADBG (Concatenate ("PCIe core power veto bitmask is not Zero now, not allow for core power removal. For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    If (CondRefOf (DVES))
                    {
                        If ((DVES () == Zero))
                        {
                            ADBG (Concatenate ("DG Device core power removal is Denied for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    Return (One)
                }

                Method (GPRS, 1, Serialized)
                {
                    ADBG (Concatenate ("GPRS Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If ((PGRT == Zero))
                    {
                        Return (Zero)
                    }

                    If (CondRefOf (RD3C))
                    {
                        If ((RD3C != 0x02))
                        {
                            ADBG (Concatenate ("Skiping D3 Flow as D3Cold support is Disable for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((Arg0 != 0x02))
                            {
                                If (CondRefOf (CEMP))
                                {
                                    CEMP (One)
                                }
                            }

                            Return (Zero)
                        }
                    }

                    If (CondRefOf (PRMV))
                    {
                        If ((PRMV == One))
                        {
                            ADBG (Concatenate ("Skiping D3 Flow for Storage Device Mapped under VMD connected to ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    Return (One)
                }

                Method (PSTA, 0, NotSerialized)
                {
                    If ((VDID == 0xFFFFFFFF))
                    {
                        Return (Zero)
                    }

                    If ((PWRS == One))
                    {
                        If ((\_SB.GGOV (PWRP) == PWRA))
                        {
                            Return (One)
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    If ((RSTH == One))
                    {
                        If ((\_SB.GGOV (RSTP) == !RSTA))
                        {
                            Return (One)
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    Return (Zero)
                }

                Method (HPON, 0, NotSerialized)
                {
                    ADBG (Concatenate ("PON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (CEMP))
                    {
                        CEMP (One)
                    }

                    If (CondRefOf (WAKG))
                    {
                        If ((WAKG != Zero))
                        {
                            \_SB.SHPO (WAKG, One)
                            \_SB.CAGS (WAKG)
                            ADBG (Concatenate ("WAKG: set GPIO mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                    {
                        \_SB.PSD0 (SLOT)
                    }

                    Local7 = Zero
                    If (CondRefOf (RTOH))
                    {
                        Local7 = RTOH (SLOT)
                    }

                    If ((Local7 == Zero))
                    {
                        If (CondRefOf (PWRG))
                        {
                            If (CondRefOf (WOFF))
                            {
                                If ((WOFF != Zero))
                                {
                                    Local0 = ((Timer - WOFF) / 0x2710)
                                    If ((Local0 < PDOD))
                                    {
                                        Sleep ((PDOD - Local0))
                                        ADBG (Concatenate ("Rtd3Pcie Generic _ON Sleep time : ", ToHexString ((PDOD - Local0))))
                                        ADBG (Concatenate ("Rtd3Pcie Generic _ON Local0 time : ", ToHexString (Local0)))
                                    }

                                    WOFF = Zero
                                }
                            }

                            ADBG (Concatenate ("Rtd3Pcie Generic _ON PDOD time : ", ToHexString (PDOD)))
                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Current time : ", ToHexString (Timer)))
                            \PIN.ON (PWRG)
                            Local0 = Zero
                            If (CondRefOf (\R3D0))
                            {
                                Local0 = \R3D0 (PRTP, SLOT)
                            }

                            If ((Local0 == Zero))
                            {
                                Sleep (PEP0)
                            }
                        }

                        If (CondRefOf (SCLK))
                        {
                            SPCO (SCLK, One)
                        }

                        If (CondRefOf (RSTG))
                        {
                            \PIN.OFF (RSTG)
                        }
                    }
                }

                Method (HPOF, 0, NotSerialized)
                {
                    ADBG (Concatenate ("POFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    Local1 = (LNRD / 0x03E8)
                    Sleep (Local1)
                    Local7 = Zero
                    If (CondRefOf (RTFH))
                    {
                        Local7 = RTFH (SLOT)
                    }

                    If ((Local7 == Zero))
                    {
                        If (CondRefOf (RSTG))
                        {
                            \PIN.ON (RSTG)
                        }

                        If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                        {
                            \_SB.PSD3 (SLOT)
                        }

                        If (CondRefOf (SCLK))
                        {
                            SPCO (SCLK, Zero)
                        }

                        If (CondRefOf (PWRG))
                        {
                            If ((GPPR () == One))
                            {
                                \PIN.OFF (PWRG)
                            }

                            If (CondRefOf (WOFF))
                            {
                                WOFF = Timer
                            }
                        }
                    }

                    If (CondRefOf (WAKG))
                    {
                        If (((WAKG != Zero) && WKEN))
                        {
                            \_SB.SHPO (WAKG, Zero)
                            ADBG (Concatenate ("WAKG: set ACPI mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    ADBG (Concatenate ("Rtd3Pcie _OFF TOFF time : ", ToHexString (WOFF)))
                    If (CondRefOf (CEMP))
                    {
                        CEMP (Zero)
                    }
                }

                Method (_PR0, 0, NotSerialized)  // _PR0: Power Resources for D0
                {
                    If (CondRefOf (RSTG)){}
                    If (CondRefOf (PWRG)){}
                    If (CondRefOf (WAKG)){}
                    If (CondRefOf (SCLK)){}
                    If (CondRefOf (HPR0))
                    {
                        Return (HPR0 ())
                    }

                    Return (Package (0x01)
                    {
                        RAPR, 
                    })
                }

                Method (_PR3, 0, NotSerialized)  // _PR3: Power Resources for D3hot
                {
                    If (CondRefOf (HPR3))
                    {
                        Return (HPR3 ())
                    }

                    Return (Package (0x01)
                    {
                        RAPR, 
                    })
                }

                Method (UPRD, 1, Serialized)
                {
                    If ((Arg0 <= 0x2710))
                    {
                        LNRD = Arg0
                    }

                    Return (LNRD) /* \_SB_.PC00.RP06.LNRD */
                }

                Method (XPEH, 0, NotSerialized)
                {
                    If (WKEN)
                    {
                        If ((WAKS == One))
                        {
                            \_SB.SHPO (WAKG, One)
                        }

                        Notify (THRP, 0x02) // Device Wake
                    }

                    Return (Zero)
                }

                Method (GP06, 0, NotSerialized)
                {
                    If (\_SB.ISME (WAKG))
                    {
                        XPEH ()
                        \_SB.CAGS (WAKG)
                    }

                    Return (Zero)
                }
            }

            Scope (\_GPE)
            {
                Method (XX06, 0, NotSerialized)
                {
                    \_SB.PC00.RP06.XPEH ()
                }
            }
        }
    }

    Scope (\_SB.PC00.RP07)
    {
        Field (R3NV, AnyAcc, NoLock, Preserve)
        {
            Offset (0x54), 
            RD3S,   1, 
            S0WS,   3, 
            RSTH,   1, 
            RSTA,   1, 
            PWRS,   1, 
            PWRA,   1, 
            WAKS,   1, 
            WAKA,   1, 
            CLQS,   1, 
            CLQN,   4, 
            DS4S,   1, 
            RSTP,   32, 
            PWRP,   32, 
            WAKH,   32
        }

        If ((RD3S == One))
        {
            Scope (\_SB.PC00.RP07)
            {
                Alias (\_SB.PC00.RP07, THRP)
                If ((CLQS == One))
                {
                    Name (SCLK, 0xFF)
                    SCLK = CLQN /* \_SB_.PC00.RP07.CLQN */
                }

                Name (WAKP, Zero)
                Name (WAKG, Zero)
                WAKG = WAKH /* \_SB_.PC00.RP07.WAKH */
                If ((RSTH == One))
                {
                    Name (RSTG, Package (0x02)
                    {
                        Zero, 
                        Zero
                    })
                    RSTG [Zero] = RSTP /* \_SB_.PC00.RP07.RSTP */
                    RSTG [One] = RSTA /* \_SB_.PC00.RP07.RSTA */
                }

                If ((PWRS == One))
                {
                    Name (PWRG, Package (0x02)
                    {
                        Zero, 
                        Zero
                    })
                    PWRG [Zero] = PWRP /* \_SB_.PC00.RP07.PWRP */
                    PWRG [One] = PWRA /* \_SB_.PC00.RP07.PWRA */
                }

                Name (WKEN, Zero)
                Name (WOFF, Zero)
                Name (LNRD, Zero)
                Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                {
                    If (CondRefOf (S0WS))
                    {
                        Return (S0WS) /* \_SB_.PC00.RP07.S0WS */
                    }

                    ADBG (Concatenate ("_S0W For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (RD3C))
                    {
                        If ((RD3C == 0x02))
                        {
                            ADBG (Concatenate ("_S0W - D3 Cold Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (0x04)
                        }
                        ElseIf ((RD3C == One))
                        {
                            ADBG (Concatenate ("_S0W - D3 Hot For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (0x03)
                        }
                    }

                    ADBG (Concatenate ("_S0W - D0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    Return (Zero)
                }

                Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                {
                    ADBG (Concatenate ("_DSW For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (Arg1)
                    {
                        WKEN = One
                        ADBG (Concatenate ("_DSW Sx Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                    ElseIf ((Arg0 && Arg2))
                    {
                        WKEN = One
                        ADBG (Concatenate ("_DSW D3 Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                    Else
                    {
                        WKEN = Zero
                        ADBG (Concatenate ("_DSW D0 Wake Disable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                }

                Method (PPS0, 0, Serialized)
                {
                    ADBG (Concatenate ("PPS0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                    ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                }

                Method (PPS3, 0, Serialized)
                {
                    ADBG (Concatenate ("PPS3 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                    ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                }

                PowerResource (RAPR, 0x00, 0x0000)
                {
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        ADBG (Concatenate ("PXP _STA Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_STA return 0 as VDID = 0xFFFFFFFF")
                            Return (Zero)
                        }

                        If ((GPRS (0x02) == Zero))
                        {
                            Return (Zero)
                        }

                        If (CondRefOf (HSTA))
                        {
                            Return (HSTA ())
                        }

                        Return (PSTA ())
                    }

                    Method (_ON, 0, NotSerialized)  // _ON_: Power On
                    {
                        ADBG (Concatenate ("PXP _ON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_ON return as VDID = 0xFFFFFFFF")
                        }
                        ElseIf ((GPRS (One) == Zero)){}
                        ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                        {
                            HPON ()
                            L23D ()
                        }
                    }

                    Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                    {
                        ADBG (Concatenate ("PXP _OFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_OFF return as VDID = 0xFFFFFFFF")
                        }
                        ElseIf ((GPRS (Zero) == Zero)){}
                        ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                        {
                            DL23 ()
                            HPOF ()
                        }
                    }
                }

                Method (GPPR, 0, NotSerialized)
                {
                    ADBG (Concatenate ("GPPR Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (WAKP))
                    {
                        If (((WAKP != Zero) && (WKEN == Zero)))
                        {
                            ADBG (Concatenate ("WAKE enable and keep CIO power on for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    If (CondRefOf (PCPB))
                    {
                        If ((PCPB != Zero))
                        {
                            ADBG (Concatenate ("PCIe core power veto bitmask is not Zero now, not allow for core power removal. For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    If (CondRefOf (DVES))
                    {
                        If ((DVES () == Zero))
                        {
                            ADBG (Concatenate ("DG Device core power removal is Denied for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    Return (One)
                }

                Method (GPRS, 1, Serialized)
                {
                    ADBG (Concatenate ("GPRS Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If ((PGRT == Zero))
                    {
                        Return (Zero)
                    }

                    If (CondRefOf (RD3C))
                    {
                        If ((RD3C != 0x02))
                        {
                            ADBG (Concatenate ("Skiping D3 Flow as D3Cold support is Disable for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((Arg0 != 0x02))
                            {
                                If (CondRefOf (CEMP))
                                {
                                    CEMP (One)
                                }
                            }

                            Return (Zero)
                        }
                    }

                    If (CondRefOf (PRMV))
                    {
                        If ((PRMV == One))
                        {
                            ADBG (Concatenate ("Skiping D3 Flow for Storage Device Mapped under VMD connected to ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    Return (One)
                }

                Method (PSTA, 0, NotSerialized)
                {
                    If ((VDID == 0xFFFFFFFF))
                    {
                        Return (Zero)
                    }

                    If ((PWRS == One))
                    {
                        If ((\_SB.GGOV (PWRP) == PWRA))
                        {
                            Return (One)
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    If ((RSTH == One))
                    {
                        If ((\_SB.GGOV (RSTP) == !RSTA))
                        {
                            Return (One)
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    Return (Zero)
                }

                Method (HPON, 0, NotSerialized)
                {
                    ADBG (Concatenate ("PON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (CEMP))
                    {
                        CEMP (One)
                    }

                    If (CondRefOf (WAKG))
                    {
                        If ((WAKG != Zero))
                        {
                            \_SB.SHPO (WAKG, One)
                            \_SB.CAGS (WAKG)
                            ADBG (Concatenate ("WAKG: set GPIO mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                    {
                        \_SB.PSD0 (SLOT)
                    }

                    Local7 = Zero
                    If (CondRefOf (RTOH))
                    {
                        Local7 = RTOH (SLOT)
                    }

                    If ((Local7 == Zero))
                    {
                        If (CondRefOf (PWRG))
                        {
                            If (CondRefOf (WOFF))
                            {
                                If ((WOFF != Zero))
                                {
                                    Local0 = ((Timer - WOFF) / 0x2710)
                                    If ((Local0 < PDOD))
                                    {
                                        Sleep ((PDOD - Local0))
                                        ADBG (Concatenate ("Rtd3Pcie Generic _ON Sleep time : ", ToHexString ((PDOD - Local0))))
                                        ADBG (Concatenate ("Rtd3Pcie Generic _ON Local0 time : ", ToHexString (Local0)))
                                    }

                                    WOFF = Zero
                                }
                            }

                            ADBG (Concatenate ("Rtd3Pcie Generic _ON PDOD time : ", ToHexString (PDOD)))
                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Current time : ", ToHexString (Timer)))
                            \PIN.ON (PWRG)
                            Local0 = Zero
                            If (CondRefOf (\R3D0))
                            {
                                Local0 = \R3D0 (PRTP, SLOT)
                            }

                            If ((Local0 == Zero))
                            {
                                Sleep (PEP0)
                            }
                        }

                        If (CondRefOf (SCLK))
                        {
                            SPCO (SCLK, One)
                        }

                        If (CondRefOf (RSTG))
                        {
                            \PIN.OFF (RSTG)
                        }
                    }
                }

                Method (HPOF, 0, NotSerialized)
                {
                    ADBG (Concatenate ("POFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    Local1 = (LNRD / 0x03E8)
                    Sleep (Local1)
                    Local7 = Zero
                    If (CondRefOf (RTFH))
                    {
                        Local7 = RTFH (SLOT)
                    }

                    If ((Local7 == Zero))
                    {
                        If (CondRefOf (RSTG))
                        {
                            \PIN.ON (RSTG)
                        }

                        If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                        {
                            \_SB.PSD3 (SLOT)
                        }

                        If (CondRefOf (SCLK))
                        {
                            SPCO (SCLK, Zero)
                        }

                        If (CondRefOf (PWRG))
                        {
                            If ((GPPR () == One))
                            {
                                \PIN.OFF (PWRG)
                            }

                            If (CondRefOf (WOFF))
                            {
                                WOFF = Timer
                            }
                        }
                    }

                    If (CondRefOf (WAKG))
                    {
                        If (((WAKG != Zero) && WKEN))
                        {
                            \_SB.SHPO (WAKG, Zero)
                            ADBG (Concatenate ("WAKG: set ACPI mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    ADBG (Concatenate ("Rtd3Pcie _OFF TOFF time : ", ToHexString (WOFF)))
                    If (CondRefOf (CEMP))
                    {
                        CEMP (Zero)
                    }
                }

                Method (_PR0, 0, NotSerialized)  // _PR0: Power Resources for D0
                {
                    If (CondRefOf (RSTG)){}
                    If (CondRefOf (PWRG)){}
                    If (CondRefOf (WAKG)){}
                    If (CondRefOf (SCLK)){}
                    If (CondRefOf (HPR0))
                    {
                        Return (HPR0 ())
                    }

                    Return (Package (0x01)
                    {
                        RAPR, 
                    })
                }

                Method (_PR3, 0, NotSerialized)  // _PR3: Power Resources for D3hot
                {
                    If (CondRefOf (HPR3))
                    {
                        Return (HPR3 ())
                    }

                    Return (Package (0x01)
                    {
                        RAPR, 
                    })
                }

                Method (UPRD, 1, Serialized)
                {
                    If ((Arg0 <= 0x2710))
                    {
                        LNRD = Arg0
                    }

                    Return (LNRD) /* \_SB_.PC00.RP07.LNRD */
                }

                Method (XPEH, 0, NotSerialized)
                {
                    If (WKEN)
                    {
                        If ((WAKS == One))
                        {
                            \_SB.SHPO (WAKG, One)
                        }

                        Notify (THRP, 0x02) // Device Wake
                    }

                    Return (Zero)
                }

                Method (GP07, 0, NotSerialized)
                {
                    If (\_SB.ISME (WAKG))
                    {
                        XPEH ()
                        \_SB.CAGS (WAKG)
                    }

                    Return (Zero)
                }
            }

            Scope (\_GPE)
            {
                Method (XX07, 0, NotSerialized)
                {
                    \_SB.PC00.RP07.XPEH ()
                }
            }
        }
    }

    Scope (\_SB.PC00.RP08)
    {
        Field (R3NV, AnyAcc, NoLock, Preserve)
        {
            Offset (0x62), 
            RD3S,   1, 
            S0WS,   3, 
            RSTH,   1, 
            RSTA,   1, 
            PWRS,   1, 
            PWRA,   1, 
            WAKS,   1, 
            WAKA,   1, 
            CLQS,   1, 
            CLQN,   4, 
            DS4S,   1, 
            RSTP,   32, 
            PWRP,   32, 
            WAKH,   32
        }

        If ((RD3S == One))
        {
            Scope (\_SB.PC00.RP08)
            {
                Alias (\_SB.PC00.RP08, THRP)
                If ((CLQS == One))
                {
                    Name (SCLK, 0xFF)
                    SCLK = CLQN /* \_SB_.PC00.RP08.CLQN */
                }

                Name (WAKP, Zero)
                Name (WAKG, Zero)
                WAKG = WAKH /* \_SB_.PC00.RP08.WAKH */
                If ((RSTH == One))
                {
                    Name (RSTG, Package (0x02)
                    {
                        Zero, 
                        Zero
                    })
                    RSTG [Zero] = RSTP /* \_SB_.PC00.RP08.RSTP */
                    RSTG [One] = RSTA /* \_SB_.PC00.RP08.RSTA */
                }

                If ((PWRS == One))
                {
                    Name (PWRG, Package (0x02)
                    {
                        Zero, 
                        Zero
                    })
                    PWRG [Zero] = PWRP /* \_SB_.PC00.RP08.PWRP */
                    PWRG [One] = PWRA /* \_SB_.PC00.RP08.PWRA */
                }

                Name (WKEN, Zero)
                Name (WOFF, Zero)
                Name (LNRD, Zero)
                Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                {
                    If (CondRefOf (S0WS))
                    {
                        Return (S0WS) /* \_SB_.PC00.RP08.S0WS */
                    }

                    ADBG (Concatenate ("_S0W For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (RD3C))
                    {
                        If ((RD3C == 0x02))
                        {
                            ADBG (Concatenate ("_S0W - D3 Cold Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (0x04)
                        }
                        ElseIf ((RD3C == One))
                        {
                            ADBG (Concatenate ("_S0W - D3 Hot For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (0x03)
                        }
                    }

                    ADBG (Concatenate ("_S0W - D0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    Return (Zero)
                }

                Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                {
                    ADBG (Concatenate ("_DSW For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (Arg1)
                    {
                        WKEN = One
                        ADBG (Concatenate ("_DSW Sx Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                    ElseIf ((Arg0 && Arg2))
                    {
                        WKEN = One
                        ADBG (Concatenate ("_DSW D3 Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                    Else
                    {
                        WKEN = Zero
                        ADBG (Concatenate ("_DSW D0 Wake Disable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                }

                Method (PPS0, 0, Serialized)
                {
                    ADBG (Concatenate ("PPS0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                    ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                }

                Method (PPS3, 0, Serialized)
                {
                    ADBG (Concatenate ("PPS3 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                    ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                }

                PowerResource (RAPR, 0x00, 0x0000)
                {
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        ADBG (Concatenate ("PXP _STA Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_STA return 0 as VDID = 0xFFFFFFFF")
                            Return (Zero)
                        }

                        If ((GPRS (0x02) == Zero))
                        {
                            Return (Zero)
                        }

                        If (CondRefOf (HSTA))
                        {
                            Return (HSTA ())
                        }

                        Return (PSTA ())
                    }

                    Method (_ON, 0, NotSerialized)  // _ON_: Power On
                    {
                        ADBG (Concatenate ("PXP _ON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_ON return as VDID = 0xFFFFFFFF")
                        }
                        ElseIf ((GPRS (One) == Zero)){}
                        ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                        {
                            HPON ()
                            L23D ()
                        }
                    }

                    Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                    {
                        ADBG (Concatenate ("PXP _OFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_OFF return as VDID = 0xFFFFFFFF")
                        }
                        ElseIf ((GPRS (Zero) == Zero)){}
                        ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                        {
                            DL23 ()
                            HPOF ()
                        }
                    }
                }

                Method (GPPR, 0, NotSerialized)
                {
                    ADBG (Concatenate ("GPPR Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (WAKP))
                    {
                        If (((WAKP != Zero) && (WKEN == Zero)))
                        {
                            ADBG (Concatenate ("WAKE enable and keep CIO power on for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    If (CondRefOf (PCPB))
                    {
                        If ((PCPB != Zero))
                        {
                            ADBG (Concatenate ("PCIe core power veto bitmask is not Zero now, not allow for core power removal. For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    If (CondRefOf (DVES))
                    {
                        If ((DVES () == Zero))
                        {
                            ADBG (Concatenate ("DG Device core power removal is Denied for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    Return (One)
                }

                Method (GPRS, 1, Serialized)
                {
                    ADBG (Concatenate ("GPRS Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If ((PGRT == Zero))
                    {
                        Return (Zero)
                    }

                    If (CondRefOf (RD3C))
                    {
                        If ((RD3C != 0x02))
                        {
                            ADBG (Concatenate ("Skiping D3 Flow as D3Cold support is Disable for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((Arg0 != 0x02))
                            {
                                If (CondRefOf (CEMP))
                                {
                                    CEMP (One)
                                }
                            }

                            Return (Zero)
                        }
                    }

                    If (CondRefOf (PRMV))
                    {
                        If ((PRMV == One))
                        {
                            ADBG (Concatenate ("Skiping D3 Flow for Storage Device Mapped under VMD connected to ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    Return (One)
                }

                Method (PSTA, 0, NotSerialized)
                {
                    If ((VDID == 0xFFFFFFFF))
                    {
                        Return (Zero)
                    }

                    If ((PWRS == One))
                    {
                        If ((\_SB.GGOV (PWRP) == PWRA))
                        {
                            Return (One)
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    If ((RSTH == One))
                    {
                        If ((\_SB.GGOV (RSTP) == !RSTA))
                        {
                            Return (One)
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    Return (Zero)
                }

                Method (HPON, 0, NotSerialized)
                {
                    ADBG (Concatenate ("PON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (CEMP))
                    {
                        CEMP (One)
                    }

                    If (CondRefOf (WAKG))
                    {
                        If ((WAKG != Zero))
                        {
                            \_SB.SHPO (WAKG, One)
                            \_SB.CAGS (WAKG)
                            ADBG (Concatenate ("WAKG: set GPIO mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                    {
                        \_SB.PSD0 (SLOT)
                    }

                    Local7 = Zero
                    If (CondRefOf (RTOH))
                    {
                        Local7 = RTOH (SLOT)
                    }

                    If ((Local7 == Zero))
                    {
                        If (CondRefOf (PWRG))
                        {
                            If (CondRefOf (WOFF))
                            {
                                If ((WOFF != Zero))
                                {
                                    Local0 = ((Timer - WOFF) / 0x2710)
                                    If ((Local0 < PDOD))
                                    {
                                        Sleep ((PDOD - Local0))
                                        ADBG (Concatenate ("Rtd3Pcie Generic _ON Sleep time : ", ToHexString ((PDOD - Local0))))
                                        ADBG (Concatenate ("Rtd3Pcie Generic _ON Local0 time : ", ToHexString (Local0)))
                                    }

                                    WOFF = Zero
                                }
                            }

                            ADBG (Concatenate ("Rtd3Pcie Generic _ON PDOD time : ", ToHexString (PDOD)))
                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Current time : ", ToHexString (Timer)))
                            \PIN.ON (PWRG)
                            Local0 = Zero
                            If (CondRefOf (\R3D0))
                            {
                                Local0 = \R3D0 (PRTP, SLOT)
                            }

                            If ((Local0 == Zero))
                            {
                                Sleep (PEP0)
                            }
                        }

                        If (CondRefOf (SCLK))
                        {
                            SPCO (SCLK, One)
                        }

                        If (CondRefOf (RSTG))
                        {
                            \PIN.OFF (RSTG)
                        }
                    }
                }

                Method (HPOF, 0, NotSerialized)
                {
                    ADBG (Concatenate ("POFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    Local1 = (LNRD / 0x03E8)
                    Sleep (Local1)
                    Local7 = Zero
                    If (CondRefOf (RTFH))
                    {
                        Local7 = RTFH (SLOT)
                    }

                    If ((Local7 == Zero))
                    {
                        If (CondRefOf (RSTG))
                        {
                            \PIN.ON (RSTG)
                        }

                        If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                        {
                            \_SB.PSD3 (SLOT)
                        }

                        If (CondRefOf (SCLK))
                        {
                            SPCO (SCLK, Zero)
                        }

                        If (CondRefOf (PWRG))
                        {
                            If ((GPPR () == One))
                            {
                                \PIN.OFF (PWRG)
                            }

                            If (CondRefOf (WOFF))
                            {
                                WOFF = Timer
                            }
                        }
                    }

                    If (CondRefOf (WAKG))
                    {
                        If (((WAKG != Zero) && WKEN))
                        {
                            \_SB.SHPO (WAKG, Zero)
                            ADBG (Concatenate ("WAKG: set ACPI mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    ADBG (Concatenate ("Rtd3Pcie _OFF TOFF time : ", ToHexString (WOFF)))
                    If (CondRefOf (CEMP))
                    {
                        CEMP (Zero)
                    }
                }

                Method (_PR0, 0, NotSerialized)  // _PR0: Power Resources for D0
                {
                    If (CondRefOf (RSTG)){}
                    If (CondRefOf (PWRG)){}
                    If (CondRefOf (WAKG)){}
                    If (CondRefOf (SCLK)){}
                    If (CondRefOf (HPR0))
                    {
                        Return (HPR0 ())
                    }

                    Return (Package (0x01)
                    {
                        RAPR, 
                    })
                }

                Method (_PR3, 0, NotSerialized)  // _PR3: Power Resources for D3hot
                {
                    If (CondRefOf (HPR3))
                    {
                        Return (HPR3 ())
                    }

                    Return (Package (0x01)
                    {
                        RAPR, 
                    })
                }

                Method (UPRD, 1, Serialized)
                {
                    If ((Arg0 <= 0x2710))
                    {
                        LNRD = Arg0
                    }

                    Return (LNRD) /* \_SB_.PC00.RP08.LNRD */
                }

                Method (XPEH, 0, NotSerialized)
                {
                    If (WKEN)
                    {
                        If ((WAKS == One))
                        {
                            \_SB.SHPO (WAKG, One)
                        }

                        Notify (THRP, 0x02) // Device Wake
                    }

                    Return (Zero)
                }

                Method (GP08, 0, NotSerialized)
                {
                    If (\_SB.ISME (WAKG))
                    {
                        XPEH ()
                        \_SB.CAGS (WAKG)
                    }

                    Return (Zero)
                }
            }

            Scope (\_GPE)
            {
                Method (XX08, 0, NotSerialized)
                {
                    \_SB.PC00.RP08.XPEH ()
                }
            }
        }
    }

    Scope (\_SB.PC00.RP09)
    {
        Field (R3NV, AnyAcc, NoLock, Preserve)
        {
            Offset (0x70), 
            RD3S,   1, 
            S0WS,   3, 
            RSTH,   1, 
            RSTA,   1, 
            PWRS,   1, 
            PWRA,   1, 
            WAKS,   1, 
            WAKA,   1, 
            CLQS,   1, 
            CLQN,   4, 
            DS4S,   1, 
            RSTP,   32, 
            PWRP,   32, 
            WAKH,   32
        }

        If ((RD3S == One))
        {
            Scope (\_SB.PC00.RP09)
            {
                Alias (\_SB.PC00.RP09, THRP)
                If ((CLQS == One))
                {
                    Name (SCLK, 0xFF)
                    SCLK = CLQN /* \_SB_.PC00.RP09.CLQN */
                }

                Name (WAKP, Zero)
                Name (WAKG, Zero)
                WAKG = WAKH /* \_SB_.PC00.RP09.WAKH */
                If ((RSTH == One))
                {
                    Name (RSTG, Package (0x02)
                    {
                        Zero, 
                        Zero
                    })
                    RSTG [Zero] = RSTP /* \_SB_.PC00.RP09.RSTP */
                    RSTG [One] = RSTA /* \_SB_.PC00.RP09.RSTA */
                }

                If ((PWRS == One))
                {
                    Name (PWRG, Package (0x02)
                    {
                        Zero, 
                        Zero
                    })
                    PWRG [Zero] = PWRP /* \_SB_.PC00.RP09.PWRP */
                    PWRG [One] = PWRA /* \_SB_.PC00.RP09.PWRA */
                }

                Name (WKEN, Zero)
                Name (WOFF, Zero)
                Name (LNRD, Zero)
                Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                {
                    If (CondRefOf (S0WS))
                    {
                        Return (S0WS) /* \_SB_.PC00.RP09.S0WS */
                    }

                    ADBG (Concatenate ("_S0W For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (RD3C))
                    {
                        If ((RD3C == 0x02))
                        {
                            ADBG (Concatenate ("_S0W - D3 Cold Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (0x04)
                        }
                        ElseIf ((RD3C == One))
                        {
                            ADBG (Concatenate ("_S0W - D3 Hot For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (0x03)
                        }
                    }

                    ADBG (Concatenate ("_S0W - D0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    Return (Zero)
                }

                Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                {
                    ADBG (Concatenate ("_DSW For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (Arg1)
                    {
                        WKEN = One
                        ADBG (Concatenate ("_DSW Sx Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                    ElseIf ((Arg0 && Arg2))
                    {
                        WKEN = One
                        ADBG (Concatenate ("_DSW D3 Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                    Else
                    {
                        WKEN = Zero
                        ADBG (Concatenate ("_DSW D0 Wake Disable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                }

                Method (PPS0, 0, Serialized)
                {
                    ADBG (Concatenate ("PPS0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                    ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                }

                Method (PPS3, 0, Serialized)
                {
                    ADBG (Concatenate ("PPS3 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                    ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                }

                PowerResource (RAPR, 0x00, 0x0000)
                {
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        ADBG (Concatenate ("PXP _STA Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_STA return 0 as VDID = 0xFFFFFFFF")
                            Return (Zero)
                        }

                        If ((GPRS (0x02) == Zero))
                        {
                            Return (Zero)
                        }

                        If (CondRefOf (HSTA))
                        {
                            Return (HSTA ())
                        }

                        Return (PSTA ())
                    }

                    Method (_ON, 0, NotSerialized)  // _ON_: Power On
                    {
                        ADBG (Concatenate ("PXP _ON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_ON return as VDID = 0xFFFFFFFF")
                        }
                        ElseIf ((GPRS (One) == Zero)){}
                        ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                        {
                            HPON ()
                            L23D ()
                        }
                    }

                    Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                    {
                        ADBG (Concatenate ("PXP _OFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_OFF return as VDID = 0xFFFFFFFF")
                        }
                        ElseIf ((GPRS (Zero) == Zero)){}
                        ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                        {
                            DL23 ()
                            HPOF ()
                        }
                    }
                }

                Method (GPPR, 0, NotSerialized)
                {
                    ADBG (Concatenate ("GPPR Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (WAKP))
                    {
                        If (((WAKP != Zero) && (WKEN == Zero)))
                        {
                            ADBG (Concatenate ("WAKE enable and keep CIO power on for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    If (CondRefOf (PCPB))
                    {
                        If ((PCPB != Zero))
                        {
                            ADBG (Concatenate ("PCIe core power veto bitmask is not Zero now, not allow for core power removal. For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    If (CondRefOf (DVES))
                    {
                        If ((DVES () == Zero))
                        {
                            ADBG (Concatenate ("DG Device core power removal is Denied for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    Return (One)
                }

                Method (GPRS, 1, Serialized)
                {
                    ADBG (Concatenate ("GPRS Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If ((PGRT == Zero))
                    {
                        Return (Zero)
                    }

                    If (CondRefOf (RD3C))
                    {
                        If ((RD3C != 0x02))
                        {
                            ADBG (Concatenate ("Skiping D3 Flow as D3Cold support is Disable for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((Arg0 != 0x02))
                            {
                                If (CondRefOf (CEMP))
                                {
                                    CEMP (One)
                                }
                            }

                            Return (Zero)
                        }
                    }

                    If (CondRefOf (PRMV))
                    {
                        If ((PRMV == One))
                        {
                            ADBG (Concatenate ("Skiping D3 Flow for Storage Device Mapped under VMD connected to ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    Return (One)
                }

                Method (PSTA, 0, NotSerialized)
                {
                    If ((VDID == 0xFFFFFFFF))
                    {
                        Return (Zero)
                    }

                    If ((PWRS == One))
                    {
                        If ((\_SB.GGOV (PWRP) == PWRA))
                        {
                            Return (One)
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    If ((RSTH == One))
                    {
                        If ((\_SB.GGOV (RSTP) == !RSTA))
                        {
                            Return (One)
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    Return (Zero)
                }

                Method (HPON, 0, NotSerialized)
                {
                    ADBG (Concatenate ("PON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (CEMP))
                    {
                        CEMP (One)
                    }

                    If (CondRefOf (WAKG))
                    {
                        If ((WAKG != Zero))
                        {
                            \_SB.SHPO (WAKG, One)
                            \_SB.CAGS (WAKG)
                            ADBG (Concatenate ("WAKG: set GPIO mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                    {
                        \_SB.PSD0 (SLOT)
                    }

                    Local7 = Zero
                    If (CondRefOf (RTOH))
                    {
                        Local7 = RTOH (SLOT)
                    }

                    If ((Local7 == Zero))
                    {
                        If (CondRefOf (PWRG))
                        {
                            If (CondRefOf (WOFF))
                            {
                                If ((WOFF != Zero))
                                {
                                    Local0 = ((Timer - WOFF) / 0x2710)
                                    If ((Local0 < PDOD))
                                    {
                                        Sleep ((PDOD - Local0))
                                        ADBG (Concatenate ("Rtd3Pcie Generic _ON Sleep time : ", ToHexString ((PDOD - Local0))))
                                        ADBG (Concatenate ("Rtd3Pcie Generic _ON Local0 time : ", ToHexString (Local0)))
                                    }

                                    WOFF = Zero
                                }
                            }

                            ADBG (Concatenate ("Rtd3Pcie Generic _ON PDOD time : ", ToHexString (PDOD)))
                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Current time : ", ToHexString (Timer)))
                            \PIN.ON (PWRG)
                            Local0 = Zero
                            If (CondRefOf (\R3D0))
                            {
                                Local0 = \R3D0 (PRTP, SLOT)
                            }

                            If ((Local0 == Zero))
                            {
                                Sleep (PEP0)
                            }
                        }

                        If (CondRefOf (SCLK))
                        {
                            SPCO (SCLK, One)
                        }

                        If (CondRefOf (RSTG))
                        {
                            \PIN.OFF (RSTG)
                        }
                    }
                }

                Method (HPOF, 0, NotSerialized)
                {
                    ADBG (Concatenate ("POFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    Local1 = (LNRD / 0x03E8)
                    Sleep (Local1)
                    Local7 = Zero
                    If (CondRefOf (RTFH))
                    {
                        Local7 = RTFH (SLOT)
                    }

                    If ((Local7 == Zero))
                    {
                        If (CondRefOf (RSTG))
                        {
                            \PIN.ON (RSTG)
                        }

                        If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                        {
                            \_SB.PSD3 (SLOT)
                        }

                        If (CondRefOf (SCLK))
                        {
                            SPCO (SCLK, Zero)
                        }

                        If (CondRefOf (PWRG))
                        {
                            If ((GPPR () == One))
                            {
                                \PIN.OFF (PWRG)
                            }

                            If (CondRefOf (WOFF))
                            {
                                WOFF = Timer
                            }
                        }
                    }

                    If (CondRefOf (WAKG))
                    {
                        If (((WAKG != Zero) && WKEN))
                        {
                            \_SB.SHPO (WAKG, Zero)
                            ADBG (Concatenate ("WAKG: set ACPI mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    ADBG (Concatenate ("Rtd3Pcie _OFF TOFF time : ", ToHexString (WOFF)))
                    If (CondRefOf (CEMP))
                    {
                        CEMP (Zero)
                    }
                }

                Method (_PR0, 0, NotSerialized)  // _PR0: Power Resources for D0
                {
                    If (CondRefOf (RSTG)){}
                    If (CondRefOf (PWRG)){}
                    If (CondRefOf (WAKG)){}
                    If (CondRefOf (SCLK)){}
                    If (CondRefOf (HPR0))
                    {
                        Return (HPR0 ())
                    }

                    Return (Package (0x01)
                    {
                        RAPR, 
                    })
                }

                Method (_PR3, 0, NotSerialized)  // _PR3: Power Resources for D3hot
                {
                    If (CondRefOf (HPR3))
                    {
                        Return (HPR3 ())
                    }

                    Return (Package (0x01)
                    {
                        RAPR, 
                    })
                }

                Method (UPRD, 1, Serialized)
                {
                    If ((Arg0 <= 0x2710))
                    {
                        LNRD = Arg0
                    }

                    Return (LNRD) /* \_SB_.PC00.RP09.LNRD */
                }

                Method (XPEH, 0, NotSerialized)
                {
                    If (WKEN)
                    {
                        If ((WAKS == One))
                        {
                            \_SB.SHPO (WAKG, One)
                        }

                        Notify (THRP, 0x02) // Device Wake
                    }

                    Return (Zero)
                }

                Method (GP09, 0, NotSerialized)
                {
                    If (\_SB.ISME (WAKG))
                    {
                        XPEH ()
                        \_SB.CAGS (WAKG)
                    }

                    Return (Zero)
                }
            }

            Scope (\_GPE)
            {
                Method (XX09, 0, NotSerialized)
                {
                    \_SB.PC00.RP09.XPEH ()
                }
            }
        }
    }

    Scope (\_SB.PC00.RP10)
    {
        Field (R3NV, AnyAcc, NoLock, Preserve)
        {
            Offset (0x7E), 
            RD3S,   1, 
            S0WS,   3, 
            RSTH,   1, 
            RSTA,   1, 
            PWRS,   1, 
            PWRA,   1, 
            WAKS,   1, 
            WAKA,   1, 
            CLQS,   1, 
            CLQN,   4, 
            DS4S,   1, 
            RSTP,   32, 
            PWRP,   32, 
            WAKH,   32
        }

        If ((RD3S == One))
        {
            Scope (\_SB.PC00.RP10)
            {
                Alias (\_SB.PC00.RP10, THRP)
                If ((CLQS == One))
                {
                    Name (SCLK, 0xFF)
                    SCLK = CLQN /* \_SB_.PC00.RP10.CLQN */
                }

                Name (WAKP, Zero)
                Name (WAKG, Zero)
                WAKG = WAKH /* \_SB_.PC00.RP10.WAKH */
                If ((RSTH == One))
                {
                    Name (RSTG, Package (0x02)
                    {
                        Zero, 
                        Zero
                    })
                    RSTG [Zero] = RSTP /* \_SB_.PC00.RP10.RSTP */
                    RSTG [One] = RSTA /* \_SB_.PC00.RP10.RSTA */
                }

                If ((PWRS == One))
                {
                    Name (PWRG, Package (0x02)
                    {
                        Zero, 
                        Zero
                    })
                    PWRG [Zero] = PWRP /* \_SB_.PC00.RP10.PWRP */
                    PWRG [One] = PWRA /* \_SB_.PC00.RP10.PWRA */
                }

                Name (WKEN, Zero)
                Name (WOFF, Zero)
                Name (LNRD, Zero)
                Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                {
                    If (CondRefOf (S0WS))
                    {
                        Return (S0WS) /* \_SB_.PC00.RP10.S0WS */
                    }

                    ADBG (Concatenate ("_S0W For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (RD3C))
                    {
                        If ((RD3C == 0x02))
                        {
                            ADBG (Concatenate ("_S0W - D3 Cold Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (0x04)
                        }
                        ElseIf ((RD3C == One))
                        {
                            ADBG (Concatenate ("_S0W - D3 Hot For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (0x03)
                        }
                    }

                    ADBG (Concatenate ("_S0W - D0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    Return (Zero)
                }

                Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                {
                    ADBG (Concatenate ("_DSW For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (Arg1)
                    {
                        WKEN = One
                        ADBG (Concatenate ("_DSW Sx Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                    ElseIf ((Arg0 && Arg2))
                    {
                        WKEN = One
                        ADBG (Concatenate ("_DSW D3 Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                    Else
                    {
                        WKEN = Zero
                        ADBG (Concatenate ("_DSW D0 Wake Disable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                }

                Method (PPS0, 0, Serialized)
                {
                    ADBG (Concatenate ("PPS0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                    ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                }

                Method (PPS3, 0, Serialized)
                {
                    ADBG (Concatenate ("PPS3 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                    ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                }

                PowerResource (RAPR, 0x00, 0x0000)
                {
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        ADBG (Concatenate ("PXP _STA Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_STA return 0 as VDID = 0xFFFFFFFF")
                            Return (Zero)
                        }

                        If ((GPRS (0x02) == Zero))
                        {
                            Return (Zero)
                        }

                        If (CondRefOf (HSTA))
                        {
                            Return (HSTA ())
                        }

                        Return (PSTA ())
                    }

                    Method (_ON, 0, NotSerialized)  // _ON_: Power On
                    {
                        ADBG (Concatenate ("PXP _ON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_ON return as VDID = 0xFFFFFFFF")
                        }
                        ElseIf ((GPRS (One) == Zero)){}
                        ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                        {
                            HPON ()
                            L23D ()
                        }
                    }

                    Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                    {
                        ADBG (Concatenate ("PXP _OFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_OFF return as VDID = 0xFFFFFFFF")
                        }
                        ElseIf ((GPRS (Zero) == Zero)){}
                        ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                        {
                            DL23 ()
                            HPOF ()
                        }
                    }
                }

                Method (GPPR, 0, NotSerialized)
                {
                    ADBG (Concatenate ("GPPR Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (WAKP))
                    {
                        If (((WAKP != Zero) && (WKEN == Zero)))
                        {
                            ADBG (Concatenate ("WAKE enable and keep CIO power on for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    If (CondRefOf (PCPB))
                    {
                        If ((PCPB != Zero))
                        {
                            ADBG (Concatenate ("PCIe core power veto bitmask is not Zero now, not allow for core power removal. For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    If (CondRefOf (DVES))
                    {
                        If ((DVES () == Zero))
                        {
                            ADBG (Concatenate ("DG Device core power removal is Denied for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    Return (One)
                }

                Method (GPRS, 1, Serialized)
                {
                    ADBG (Concatenate ("GPRS Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If ((PGRT == Zero))
                    {
                        Return (Zero)
                    }

                    If (CondRefOf (RD3C))
                    {
                        If ((RD3C != 0x02))
                        {
                            ADBG (Concatenate ("Skiping D3 Flow as D3Cold support is Disable for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((Arg0 != 0x02))
                            {
                                If (CondRefOf (CEMP))
                                {
                                    CEMP (One)
                                }
                            }

                            Return (Zero)
                        }
                    }

                    If (CondRefOf (PRMV))
                    {
                        If ((PRMV == One))
                        {
                            ADBG (Concatenate ("Skiping D3 Flow for Storage Device Mapped under VMD connected to ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    Return (One)
                }

                Method (PSTA, 0, NotSerialized)
                {
                    If ((VDID == 0xFFFFFFFF))
                    {
                        Return (Zero)
                    }

                    If ((PWRS == One))
                    {
                        If ((\_SB.GGOV (PWRP) == PWRA))
                        {
                            Return (One)
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    If ((RSTH == One))
                    {
                        If ((\_SB.GGOV (RSTP) == !RSTA))
                        {
                            Return (One)
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    Return (Zero)
                }

                Method (HPON, 0, NotSerialized)
                {
                    ADBG (Concatenate ("PON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (CEMP))
                    {
                        CEMP (One)
                    }

                    If (CondRefOf (WAKG))
                    {
                        If ((WAKG != Zero))
                        {
                            \_SB.SHPO (WAKG, One)
                            \_SB.CAGS (WAKG)
                            ADBG (Concatenate ("WAKG: set GPIO mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                    {
                        \_SB.PSD0 (SLOT)
                    }

                    Local7 = Zero
                    If (CondRefOf (RTOH))
                    {
                        Local7 = RTOH (SLOT)
                    }

                    If ((Local7 == Zero))
                    {
                        If (CondRefOf (PWRG))
                        {
                            If (CondRefOf (WOFF))
                            {
                                If ((WOFF != Zero))
                                {
                                    Local0 = ((Timer - WOFF) / 0x2710)
                                    If ((Local0 < PDOD))
                                    {
                                        Sleep ((PDOD - Local0))
                                        ADBG (Concatenate ("Rtd3Pcie Generic _ON Sleep time : ", ToHexString ((PDOD - Local0))))
                                        ADBG (Concatenate ("Rtd3Pcie Generic _ON Local0 time : ", ToHexString (Local0)))
                                    }

                                    WOFF = Zero
                                }
                            }

                            ADBG (Concatenate ("Rtd3Pcie Generic _ON PDOD time : ", ToHexString (PDOD)))
                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Current time : ", ToHexString (Timer)))
                            \PIN.ON (PWRG)
                            Local0 = Zero
                            If (CondRefOf (\R3D0))
                            {
                                Local0 = \R3D0 (PRTP, SLOT)
                            }

                            If ((Local0 == Zero))
                            {
                                Sleep (PEP0)
                            }
                        }

                        If (CondRefOf (SCLK))
                        {
                            SPCO (SCLK, One)
                        }

                        If (CondRefOf (RSTG))
                        {
                            \PIN.OFF (RSTG)
                        }
                    }
                }

                Method (HPOF, 0, NotSerialized)
                {
                    ADBG (Concatenate ("POFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    Local1 = (LNRD / 0x03E8)
                    Sleep (Local1)
                    Local7 = Zero
                    If (CondRefOf (RTFH))
                    {
                        Local7 = RTFH (SLOT)
                    }

                    If ((Local7 == Zero))
                    {
                        If (CondRefOf (RSTG))
                        {
                            \PIN.ON (RSTG)
                        }

                        If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                        {
                            \_SB.PSD3 (SLOT)
                        }

                        If (CondRefOf (SCLK))
                        {
                            SPCO (SCLK, Zero)
                        }

                        If (CondRefOf (PWRG))
                        {
                            If ((GPPR () == One))
                            {
                                \PIN.OFF (PWRG)
                            }

                            If (CondRefOf (WOFF))
                            {
                                WOFF = Timer
                            }
                        }
                    }

                    If (CondRefOf (WAKG))
                    {
                        If (((WAKG != Zero) && WKEN))
                        {
                            \_SB.SHPO (WAKG, Zero)
                            ADBG (Concatenate ("WAKG: set ACPI mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    ADBG (Concatenate ("Rtd3Pcie _OFF TOFF time : ", ToHexString (WOFF)))
                    If (CondRefOf (CEMP))
                    {
                        CEMP (Zero)
                    }
                }

                Method (_PR0, 0, NotSerialized)  // _PR0: Power Resources for D0
                {
                    If (CondRefOf (RSTG)){}
                    If (CondRefOf (PWRG)){}
                    If (CondRefOf (WAKG)){}
                    If (CondRefOf (SCLK)){}
                    If (CondRefOf (HPR0))
                    {
                        Return (HPR0 ())
                    }

                    Return (Package (0x01)
                    {
                        RAPR, 
                    })
                }

                Method (_PR3, 0, NotSerialized)  // _PR3: Power Resources for D3hot
                {
                    If (CondRefOf (HPR3))
                    {
                        Return (HPR3 ())
                    }

                    Return (Package (0x01)
                    {
                        RAPR, 
                    })
                }

                Method (UPRD, 1, Serialized)
                {
                    If ((Arg0 <= 0x2710))
                    {
                        LNRD = Arg0
                    }

                    Return (LNRD) /* \_SB_.PC00.RP10.LNRD */
                }

                Method (XPEH, 0, NotSerialized)
                {
                    If (WKEN)
                    {
                        If ((WAKS == One))
                        {
                            \_SB.SHPO (WAKG, One)
                        }

                        Notify (THRP, 0x02) // Device Wake
                    }

                    Return (Zero)
                }

                Method (GP10, 0, NotSerialized)
                {
                    If (\_SB.ISME (WAKG))
                    {
                        XPEH ()
                        \_SB.CAGS (WAKG)
                    }

                    Return (Zero)
                }
            }

            Scope (\_GPE)
            {
                Method (XX10, 0, NotSerialized)
                {
                    \_SB.PC00.RP10.XPEH ()
                }
            }
        }
    }

    Scope (\_SB.PC00.RP11)
    {
        Field (R3NV, AnyAcc, NoLock, Preserve)
        {
            Offset (0x8C), 
            RD3S,   1, 
            S0WS,   3, 
            RSTH,   1, 
            RSTA,   1, 
            PWRS,   1, 
            PWRA,   1, 
            WAKS,   1, 
            WAKA,   1, 
            CLQS,   1, 
            CLQN,   4, 
            DS4S,   1, 
            RSTP,   32, 
            PWRP,   32, 
            WAKH,   32
        }

        If ((RD3S == One))
        {
            Scope (\_SB.PC00.RP11)
            {
                Alias (\_SB.PC00.RP11, THRP)
                If ((CLQS == One))
                {
                    Name (SCLK, 0xFF)
                    SCLK = CLQN /* \_SB_.PC00.RP11.CLQN */
                }

                Name (WAKP, Zero)
                Name (WAKG, Zero)
                WAKG = WAKH /* \_SB_.PC00.RP11.WAKH */
                If ((RSTH == One))
                {
                    Name (RSTG, Package (0x02)
                    {
                        Zero, 
                        Zero
                    })
                    RSTG [Zero] = RSTP /* \_SB_.PC00.RP11.RSTP */
                    RSTG [One] = RSTA /* \_SB_.PC00.RP11.RSTA */
                }

                If ((PWRS == One))
                {
                    Name (PWRG, Package (0x02)
                    {
                        Zero, 
                        Zero
                    })
                    PWRG [Zero] = PWRP /* \_SB_.PC00.RP11.PWRP */
                    PWRG [One] = PWRA /* \_SB_.PC00.RP11.PWRA */
                }

                Name (WKEN, Zero)
                Name (WOFF, Zero)
                Name (LNRD, Zero)
                Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                {
                    If (CondRefOf (S0WS))
                    {
                        Return (S0WS) /* \_SB_.PC00.RP11.S0WS */
                    }

                    ADBG (Concatenate ("_S0W For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (RD3C))
                    {
                        If ((RD3C == 0x02))
                        {
                            ADBG (Concatenate ("_S0W - D3 Cold Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (0x04)
                        }
                        ElseIf ((RD3C == One))
                        {
                            ADBG (Concatenate ("_S0W - D3 Hot For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (0x03)
                        }
                    }

                    ADBG (Concatenate ("_S0W - D0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    Return (Zero)
                }

                Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                {
                    ADBG (Concatenate ("_DSW For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (Arg1)
                    {
                        WKEN = One
                        ADBG (Concatenate ("_DSW Sx Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                    ElseIf ((Arg0 && Arg2))
                    {
                        WKEN = One
                        ADBG (Concatenate ("_DSW D3 Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                    Else
                    {
                        WKEN = Zero
                        ADBG (Concatenate ("_DSW D0 Wake Disable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                }

                Method (PPS0, 0, Serialized)
                {
                    ADBG (Concatenate ("PPS0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                    ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                }

                Method (PPS3, 0, Serialized)
                {
                    ADBG (Concatenate ("PPS3 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                    ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                }

                PowerResource (RAPR, 0x00, 0x0000)
                {
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        ADBG (Concatenate ("PXP _STA Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_STA return 0 as VDID = 0xFFFFFFFF")
                            Return (Zero)
                        }

                        If ((GPRS (0x02) == Zero))
                        {
                            Return (Zero)
                        }

                        If (CondRefOf (HSTA))
                        {
                            Return (HSTA ())
                        }

                        Return (PSTA ())
                    }

                    Method (_ON, 0, NotSerialized)  // _ON_: Power On
                    {
                        ADBG (Concatenate ("PXP _ON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_ON return as VDID = 0xFFFFFFFF")
                        }
                        ElseIf ((GPRS (One) == Zero)){}
                        ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                        {
                            HPON ()
                            L23D ()
                        }
                    }

                    Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                    {
                        ADBG (Concatenate ("PXP _OFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_OFF return as VDID = 0xFFFFFFFF")
                        }
                        ElseIf ((GPRS (Zero) == Zero)){}
                        ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                        {
                            DL23 ()
                            HPOF ()
                        }
                    }
                }

                Method (GPPR, 0, NotSerialized)
                {
                    ADBG (Concatenate ("GPPR Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (WAKP))
                    {
                        If (((WAKP != Zero) && (WKEN == Zero)))
                        {
                            ADBG (Concatenate ("WAKE enable and keep CIO power on for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    If (CondRefOf (PCPB))
                    {
                        If ((PCPB != Zero))
                        {
                            ADBG (Concatenate ("PCIe core power veto bitmask is not Zero now, not allow for core power removal. For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    If (CondRefOf (DVES))
                    {
                        If ((DVES () == Zero))
                        {
                            ADBG (Concatenate ("DG Device core power removal is Denied for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    Return (One)
                }

                Method (GPRS, 1, Serialized)
                {
                    ADBG (Concatenate ("GPRS Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If ((PGRT == Zero))
                    {
                        Return (Zero)
                    }

                    If (CondRefOf (RD3C))
                    {
                        If ((RD3C != 0x02))
                        {
                            ADBG (Concatenate ("Skiping D3 Flow as D3Cold support is Disable for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((Arg0 != 0x02))
                            {
                                If (CondRefOf (CEMP))
                                {
                                    CEMP (One)
                                }
                            }

                            Return (Zero)
                        }
                    }

                    If (CondRefOf (PRMV))
                    {
                        If ((PRMV == One))
                        {
                            ADBG (Concatenate ("Skiping D3 Flow for Storage Device Mapped under VMD connected to ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    Return (One)
                }

                Method (PSTA, 0, NotSerialized)
                {
                    If ((VDID == 0xFFFFFFFF))
                    {
                        Return (Zero)
                    }

                    If ((PWRS == One))
                    {
                        If ((\_SB.GGOV (PWRP) == PWRA))
                        {
                            Return (One)
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    If ((RSTH == One))
                    {
                        If ((\_SB.GGOV (RSTP) == !RSTA))
                        {
                            Return (One)
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    Return (Zero)
                }

                Method (HPON, 0, NotSerialized)
                {
                    ADBG (Concatenate ("PON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (CEMP))
                    {
                        CEMP (One)
                    }

                    If (CondRefOf (WAKG))
                    {
                        If ((WAKG != Zero))
                        {
                            \_SB.SHPO (WAKG, One)
                            \_SB.CAGS (WAKG)
                            ADBG (Concatenate ("WAKG: set GPIO mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                    {
                        \_SB.PSD0 (SLOT)
                    }

                    Local7 = Zero
                    If (CondRefOf (RTOH))
                    {
                        Local7 = RTOH (SLOT)
                    }

                    If ((Local7 == Zero))
                    {
                        If (CondRefOf (PWRG))
                        {
                            If (CondRefOf (WOFF))
                            {
                                If ((WOFF != Zero))
                                {
                                    Local0 = ((Timer - WOFF) / 0x2710)
                                    If ((Local0 < PDOD))
                                    {
                                        Sleep ((PDOD - Local0))
                                        ADBG (Concatenate ("Rtd3Pcie Generic _ON Sleep time : ", ToHexString ((PDOD - Local0))))
                                        ADBG (Concatenate ("Rtd3Pcie Generic _ON Local0 time : ", ToHexString (Local0)))
                                    }

                                    WOFF = Zero
                                }
                            }

                            ADBG (Concatenate ("Rtd3Pcie Generic _ON PDOD time : ", ToHexString (PDOD)))
                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Current time : ", ToHexString (Timer)))
                            \PIN.ON (PWRG)
                            Local0 = Zero
                            If (CondRefOf (\R3D0))
                            {
                                Local0 = \R3D0 (PRTP, SLOT)
                            }

                            If ((Local0 == Zero))
                            {
                                Sleep (PEP0)
                            }
                        }

                        If (CondRefOf (SCLK))
                        {
                            SPCO (SCLK, One)
                        }

                        If (CondRefOf (RSTG))
                        {
                            \PIN.OFF (RSTG)
                        }
                    }
                }

                Method (HPOF, 0, NotSerialized)
                {
                    ADBG (Concatenate ("POFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    Local1 = (LNRD / 0x03E8)
                    Sleep (Local1)
                    Local7 = Zero
                    If (CondRefOf (RTFH))
                    {
                        Local7 = RTFH (SLOT)
                    }

                    If ((Local7 == Zero))
                    {
                        If (CondRefOf (RSTG))
                        {
                            \PIN.ON (RSTG)
                        }

                        If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                        {
                            \_SB.PSD3 (SLOT)
                        }

                        If (CondRefOf (SCLK))
                        {
                            SPCO (SCLK, Zero)
                        }

                        If (CondRefOf (PWRG))
                        {
                            If ((GPPR () == One))
                            {
                                \PIN.OFF (PWRG)
                            }

                            If (CondRefOf (WOFF))
                            {
                                WOFF = Timer
                            }
                        }
                    }

                    If (CondRefOf (WAKG))
                    {
                        If (((WAKG != Zero) && WKEN))
                        {
                            \_SB.SHPO (WAKG, Zero)
                            ADBG (Concatenate ("WAKG: set ACPI mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    ADBG (Concatenate ("Rtd3Pcie _OFF TOFF time : ", ToHexString (WOFF)))
                    If (CondRefOf (CEMP))
                    {
                        CEMP (Zero)
                    }
                }

                Method (_PR0, 0, NotSerialized)  // _PR0: Power Resources for D0
                {
                    If (CondRefOf (RSTG)){}
                    If (CondRefOf (PWRG)){}
                    If (CondRefOf (WAKG)){}
                    If (CondRefOf (SCLK)){}
                    If (CondRefOf (HPR0))
                    {
                        Return (HPR0 ())
                    }

                    Return (Package (0x01)
                    {
                        RAPR, 
                    })
                }

                Method (_PR3, 0, NotSerialized)  // _PR3: Power Resources for D3hot
                {
                    If (CondRefOf (HPR3))
                    {
                        Return (HPR3 ())
                    }

                    Return (Package (0x01)
                    {
                        RAPR, 
                    })
                }

                Method (UPRD, 1, Serialized)
                {
                    If ((Arg0 <= 0x2710))
                    {
                        LNRD = Arg0
                    }

                    Return (LNRD) /* \_SB_.PC00.RP11.LNRD */
                }

                Method (XPEH, 0, NotSerialized)
                {
                    If (WKEN)
                    {
                        If ((WAKS == One))
                        {
                            \_SB.SHPO (WAKG, One)
                        }

                        Notify (THRP, 0x02) // Device Wake
                    }

                    Return (Zero)
                }

                Method (GP11, 0, NotSerialized)
                {
                    If (\_SB.ISME (WAKG))
                    {
                        XPEH ()
                        \_SB.CAGS (WAKG)
                    }

                    Return (Zero)
                }
            }

            Scope (\_GPE)
            {
                Method (XX11, 0, NotSerialized)
                {
                    \_SB.PC00.RP11.XPEH ()
                }
            }
        }
    }

    Scope (\_SB.PC00.RP12)
    {
        Field (R3NV, AnyAcc, NoLock, Preserve)
        {
            Offset (0x9A), 
            RD3S,   1, 
            S0WS,   3, 
            RSTH,   1, 
            RSTA,   1, 
            PWRS,   1, 
            PWRA,   1, 
            WAKS,   1, 
            WAKA,   1, 
            CLQS,   1, 
            CLQN,   4, 
            DS4S,   1, 
            RSTP,   32, 
            PWRP,   32, 
            WAKH,   32
        }

        If ((RD3S == One))
        {
            Scope (\_SB.PC00.RP12)
            {
                Alias (\_SB.PC00.RP12, THRP)
                If ((CLQS == One))
                {
                    Name (SCLK, 0xFF)
                    SCLK = CLQN /* \_SB_.PC00.RP12.CLQN */
                }

                Name (WAKP, Zero)
                Name (WAKG, Zero)
                WAKG = WAKH /* \_SB_.PC00.RP12.WAKH */
                If ((RSTH == One))
                {
                    Name (RSTG, Package (0x02)
                    {
                        Zero, 
                        Zero
                    })
                    RSTG [Zero] = RSTP /* \_SB_.PC00.RP12.RSTP */
                    RSTG [One] = RSTA /* \_SB_.PC00.RP12.RSTA */
                }

                If ((PWRS == One))
                {
                    Name (PWRG, Package (0x02)
                    {
                        Zero, 
                        Zero
                    })
                    PWRG [Zero] = PWRP /* \_SB_.PC00.RP12.PWRP */
                    PWRG [One] = PWRA /* \_SB_.PC00.RP12.PWRA */
                }

                Name (WKEN, Zero)
                Name (WOFF, Zero)
                Name (LNRD, Zero)
                Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                {
                    If (CondRefOf (S0WS))
                    {
                        Return (S0WS) /* \_SB_.PC00.RP12.S0WS */
                    }

                    ADBG (Concatenate ("_S0W For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (RD3C))
                    {
                        If ((RD3C == 0x02))
                        {
                            ADBG (Concatenate ("_S0W - D3 Cold Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (0x04)
                        }
                        ElseIf ((RD3C == One))
                        {
                            ADBG (Concatenate ("_S0W - D3 Hot For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (0x03)
                        }
                    }

                    ADBG (Concatenate ("_S0W - D0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    Return (Zero)
                }

                Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                {
                    ADBG (Concatenate ("_DSW For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (Arg1)
                    {
                        WKEN = One
                        ADBG (Concatenate ("_DSW Sx Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                    ElseIf ((Arg0 && Arg2))
                    {
                        WKEN = One
                        ADBG (Concatenate ("_DSW D3 Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                    Else
                    {
                        WKEN = Zero
                        ADBG (Concatenate ("_DSW D0 Wake Disable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                    }
                }

                Method (PPS0, 0, Serialized)
                {
                    ADBG (Concatenate ("PPS0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                    ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                }

                Method (PPS3, 0, Serialized)
                {
                    ADBG (Concatenate ("PPS3 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                    ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                }

                PowerResource (RAPR, 0x00, 0x0000)
                {
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        ADBG (Concatenate ("PXP _STA Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_STA return 0 as VDID = 0xFFFFFFFF")
                            Return (Zero)
                        }

                        If ((GPRS (0x02) == Zero))
                        {
                            Return (Zero)
                        }

                        If (CondRefOf (HSTA))
                        {
                            Return (HSTA ())
                        }

                        Return (PSTA ())
                    }

                    Method (_ON, 0, NotSerialized)  // _ON_: Power On
                    {
                        ADBG (Concatenate ("PXP _ON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_ON return as VDID = 0xFFFFFFFF")
                        }
                        ElseIf ((GPRS (One) == Zero)){}
                        ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                        {
                            HPON ()
                            L23D ()
                        }
                    }

                    Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                    {
                        ADBG (Concatenate ("PXP _OFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((VDID == 0xFFFFFFFF))
                        {
                            ADBG ("_OFF return as VDID = 0xFFFFFFFF")
                        }
                        ElseIf ((GPRS (Zero) == Zero)){}
                        ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                        {
                            DL23 ()
                            HPOF ()
                        }
                    }
                }

                Method (GPPR, 0, NotSerialized)
                {
                    ADBG (Concatenate ("GPPR Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (WAKP))
                    {
                        If (((WAKP != Zero) && (WKEN == Zero)))
                        {
                            ADBG (Concatenate ("WAKE enable and keep CIO power on for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    If (CondRefOf (PCPB))
                    {
                        If ((PCPB != Zero))
                        {
                            ADBG (Concatenate ("PCIe core power veto bitmask is not Zero now, not allow for core power removal. For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    If (CondRefOf (DVES))
                    {
                        If ((DVES () == Zero))
                        {
                            ADBG (Concatenate ("DG Device core power removal is Denied for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    Return (One)
                }

                Method (GPRS, 1, Serialized)
                {
                    ADBG (Concatenate ("GPRS Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If ((PGRT == Zero))
                    {
                        Return (Zero)
                    }

                    If (CondRefOf (RD3C))
                    {
                        If ((RD3C != 0x02))
                        {
                            ADBG (Concatenate ("Skiping D3 Flow as D3Cold support is Disable for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((Arg0 != 0x02))
                            {
                                If (CondRefOf (CEMP))
                                {
                                    CEMP (One)
                                }
                            }

                            Return (Zero)
                        }
                    }

                    If (CondRefOf (PRMV))
                    {
                        If ((PRMV == One))
                        {
                            ADBG (Concatenate ("Skiping D3 Flow for Storage Device Mapped under VMD connected to ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            Return (Zero)
                        }
                    }

                    Return (One)
                }

                Method (PSTA, 0, NotSerialized)
                {
                    If ((VDID == 0xFFFFFFFF))
                    {
                        Return (Zero)
                    }

                    If ((PWRS == One))
                    {
                        If ((\_SB.GGOV (PWRP) == PWRA))
                        {
                            Return (One)
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    If ((RSTH == One))
                    {
                        If ((\_SB.GGOV (RSTP) == !RSTA))
                        {
                            Return (One)
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    Return (Zero)
                }

                Method (HPON, 0, NotSerialized)
                {
                    ADBG (Concatenate ("PON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    If (CondRefOf (CEMP))
                    {
                        CEMP (One)
                    }

                    If (CondRefOf (WAKG))
                    {
                        If ((WAKG != Zero))
                        {
                            \_SB.SHPO (WAKG, One)
                            \_SB.CAGS (WAKG)
                            ADBG (Concatenate ("WAKG: set GPIO mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                    {
                        \_SB.PSD0 (SLOT)
                    }

                    Local7 = Zero
                    If (CondRefOf (RTOH))
                    {
                        Local7 = RTOH (SLOT)
                    }

                    If ((Local7 == Zero))
                    {
                        If (CondRefOf (PWRG))
                        {
                            If (CondRefOf (WOFF))
                            {
                                If ((WOFF != Zero))
                                {
                                    Local0 = ((Timer - WOFF) / 0x2710)
                                    If ((Local0 < PDOD))
                                    {
                                        Sleep ((PDOD - Local0))
                                        ADBG (Concatenate ("Rtd3Pcie Generic _ON Sleep time : ", ToHexString ((PDOD - Local0))))
                                        ADBG (Concatenate ("Rtd3Pcie Generic _ON Local0 time : ", ToHexString (Local0)))
                                    }

                                    WOFF = Zero
                                }
                            }

                            ADBG (Concatenate ("Rtd3Pcie Generic _ON PDOD time : ", ToHexString (PDOD)))
                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Current time : ", ToHexString (Timer)))
                            \PIN.ON (PWRG)
                            Local0 = Zero
                            If (CondRefOf (\R3D0))
                            {
                                Local0 = \R3D0 (PRTP, SLOT)
                            }

                            If ((Local0 == Zero))
                            {
                                Sleep (PEP0)
                            }
                        }

                        If (CondRefOf (SCLK))
                        {
                            SPCO (SCLK, One)
                        }

                        If (CondRefOf (RSTG))
                        {
                            \PIN.OFF (RSTG)
                        }
                    }
                }

                Method (HPOF, 0, NotSerialized)
                {
                    ADBG (Concatenate ("POFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                        Concatenate (" Index:", ToHexString (SLOT))))))
                    Local1 = (LNRD / 0x03E8)
                    Sleep (Local1)
                    Local7 = Zero
                    If (CondRefOf (RTFH))
                    {
                        Local7 = RTFH (SLOT)
                    }

                    If ((Local7 == Zero))
                    {
                        If (CondRefOf (RSTG))
                        {
                            \PIN.ON (RSTG)
                        }

                        If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                        {
                            \_SB.PSD3 (SLOT)
                        }

                        If (CondRefOf (SCLK))
                        {
                            SPCO (SCLK, Zero)
                        }

                        If (CondRefOf (PWRG))
                        {
                            If ((GPPR () == One))
                            {
                                \PIN.OFF (PWRG)
                            }

                            If (CondRefOf (WOFF))
                            {
                                WOFF = Timer
                            }
                        }
                    }

                    If (CondRefOf (WAKG))
                    {
                        If (((WAKG != Zero) && WKEN))
                        {
                            \_SB.SHPO (WAKG, Zero)
                            ADBG (Concatenate ("WAKG: set ACPI mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    ADBG (Concatenate ("Rtd3Pcie _OFF TOFF time : ", ToHexString (WOFF)))
                    If (CondRefOf (CEMP))
                    {
                        CEMP (Zero)
                    }
                }

                Method (_PR0, 0, NotSerialized)  // _PR0: Power Resources for D0
                {
                    If (CondRefOf (RSTG)){}
                    If (CondRefOf (PWRG)){}
                    If (CondRefOf (WAKG)){}
                    If (CondRefOf (SCLK)){}
                    If (CondRefOf (HPR0))
                    {
                        Return (HPR0 ())
                    }

                    Return (Package (0x01)
                    {
                        RAPR, 
                    })
                }

                Method (_PR3, 0, NotSerialized)  // _PR3: Power Resources for D3hot
                {
                    If (CondRefOf (HPR3))
                    {
                        Return (HPR3 ())
                    }

                    Return (Package (0x01)
                    {
                        RAPR, 
                    })
                }

                Method (UPRD, 1, Serialized)
                {
                    If ((Arg0 <= 0x2710))
                    {
                        LNRD = Arg0
                    }

                    Return (LNRD) /* \_SB_.PC00.RP12.LNRD */
                }

                Method (XPEH, 0, NotSerialized)
                {
                    If (WKEN)
                    {
                        If ((WAKS == One))
                        {
                            \_SB.SHPO (WAKG, One)
                        }

                        Notify (THRP, 0x02) // Device Wake
                    }

                    Return (Zero)
                }

                Method (GP12, 0, NotSerialized)
                {
                    If (\_SB.ISME (WAKG))
                    {
                        XPEH ()
                        \_SB.CAGS (WAKG)
                    }

                    Return (Zero)
                }
            }

            Scope (\_GPE)
            {
                Method (XX12, 0, NotSerialized)
                {
                    \_SB.PC00.RP12.XPEH ()
                }
            }
        }
    }

    If (CondRefOf (\_SB.PC00.RP13))
    {
        Scope (\_SB.PC00.RP13)
        {
            Field (R3NV, AnyAcc, NoLock, Preserve)
            {
                Offset (0xA8), 
                RD3S,   1, 
                S0WS,   3, 
                RSTH,   1, 
                RSTA,   1, 
                PWRS,   1, 
                PWRA,   1, 
                WAKS,   1, 
                WAKA,   1, 
                CLQS,   1, 
                CLQN,   4, 
                DS4S,   1, 
                RSTP,   32, 
                PWRP,   32, 
                WAKH,   32
            }

            If ((RD3S == One))
            {
                Scope (\_SB.PC00.RP13)
                {
                    Alias (\_SB.PC00.RP13, THRP)
                    If ((CLQS == One))
                    {
                        Name (SCLK, 0xFF)
                        SCLK = CLQN /* \_SB_.PC00.RP13.CLQN */
                    }

                    Name (WAKP, Zero)
                    Name (WAKG, Zero)
                    WAKG = WAKH /* \_SB_.PC00.RP13.WAKH */
                    If ((RSTH == One))
                    {
                        Name (RSTG, Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                        RSTG [Zero] = RSTP /* \_SB_.PC00.RP13.RSTP */
                        RSTG [One] = RSTA /* \_SB_.PC00.RP13.RSTA */
                    }

                    If ((PWRS == One))
                    {
                        Name (PWRG, Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                        PWRG [Zero] = PWRP /* \_SB_.PC00.RP13.PWRP */
                        PWRG [One] = PWRA /* \_SB_.PC00.RP13.PWRA */
                    }

                    Name (WKEN, Zero)
                    Name (WOFF, Zero)
                    Name (LNRD, Zero)
                    Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                    {
                        If (CondRefOf (S0WS))
                        {
                            Return (S0WS) /* \_SB_.PC00.RP13.S0WS */
                        }

                        ADBG (Concatenate ("_S0W For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (RD3C))
                        {
                            If ((RD3C == 0x02))
                            {
                                ADBG (Concatenate ("_S0W - D3 Cold Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (0x04)
                            }
                            ElseIf ((RD3C == One))
                            {
                                ADBG (Concatenate ("_S0W - D3 Hot For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (0x03)
                            }
                        }

                        ADBG (Concatenate ("_S0W - D0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        Return (Zero)
                    }

                    Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                    {
                        ADBG (Concatenate ("_DSW For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (Arg1)
                        {
                            WKEN = One
                            ADBG (Concatenate ("_DSW Sx Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                        ElseIf ((Arg0 && Arg2))
                        {
                            WKEN = One
                            ADBG (Concatenate ("_DSW D3 Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                        Else
                        {
                            WKEN = Zero
                            ADBG (Concatenate ("_DSW D0 Wake Disable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    Method (PPS0, 0, Serialized)
                    {
                        ADBG (Concatenate ("PPS0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                        ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                    }

                    Method (PPS3, 0, Serialized)
                    {
                        ADBG (Concatenate ("PPS3 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                        ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                    }

                    PowerResource (RAPR, 0x00, 0x0000)
                    {
                        Method (_STA, 0, NotSerialized)  // _STA: Status
                        {
                            ADBG (Concatenate ("PXP _STA Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_STA return 0 as VDID = 0xFFFFFFFF")
                                Return (Zero)
                            }

                            If ((GPRS (0x02) == Zero))
                            {
                                Return (Zero)
                            }

                            If (CondRefOf (HSTA))
                            {
                                Return (HSTA ())
                            }

                            Return (PSTA ())
                        }

                        Method (_ON, 0, NotSerialized)  // _ON_: Power On
                        {
                            ADBG (Concatenate ("PXP _ON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_ON return as VDID = 0xFFFFFFFF")
                            }
                            ElseIf ((GPRS (One) == Zero)){}
                            ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                            {
                                HPON ()
                                L23D ()
                            }
                        }

                        Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                        {
                            ADBG (Concatenate ("PXP _OFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_OFF return as VDID = 0xFFFFFFFF")
                            }
                            ElseIf ((GPRS (Zero) == Zero)){}
                            ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                            {
                                DL23 ()
                                HPOF ()
                            }
                        }
                    }

                    Method (GPPR, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("GPPR Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (WAKP))
                        {
                            If (((WAKP != Zero) && (WKEN == Zero)))
                            {
                                ADBG (Concatenate ("WAKE enable and keep CIO power on for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        If (CondRefOf (PCPB))
                        {
                            If ((PCPB != Zero))
                            {
                                ADBG (Concatenate ("PCIe core power veto bitmask is not Zero now, not allow for core power removal. For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        If (CondRefOf (DVES))
                        {
                            If ((DVES () == Zero))
                            {
                                ADBG (Concatenate ("DG Device core power removal is Denied for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        Return (One)
                    }

                    Method (GPRS, 1, Serialized)
                    {
                        ADBG (Concatenate ("GPRS Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((PGRT == Zero))
                        {
                            Return (Zero)
                        }

                        If (CondRefOf (RD3C))
                        {
                            If ((RD3C != 0x02))
                            {
                                ADBG (Concatenate ("Skiping D3 Flow as D3Cold support is Disable for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                If ((Arg0 != 0x02))
                                {
                                    If (CondRefOf (CEMP))
                                    {
                                        CEMP (One)
                                    }
                                }

                                Return (Zero)
                            }
                        }

                        If (CondRefOf (PRMV))
                        {
                            If ((PRMV == One))
                            {
                                ADBG (Concatenate ("Skiping D3 Flow for Storage Device Mapped under VMD connected to ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        Return (One)
                    }

                    Method (PSTA, 0, NotSerialized)
                    {
                        If ((VDID == 0xFFFFFFFF))
                        {
                            Return (Zero)
                        }

                        If ((PWRS == One))
                        {
                            If ((\_SB.GGOV (PWRP) == PWRA))
                            {
                                Return (One)
                            }
                            Else
                            {
                                Return (Zero)
                            }
                        }

                        If ((RSTH == One))
                        {
                            If ((\_SB.GGOV (RSTP) == !RSTA))
                            {
                                Return (One)
                            }
                            Else
                            {
                                Return (Zero)
                            }
                        }

                        Return (Zero)
                    }

                    Method (HPON, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("PON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (CEMP))
                        {
                            CEMP (One)
                        }

                        If (CondRefOf (WAKG))
                        {
                            If ((WAKG != Zero))
                            {
                                \_SB.SHPO (WAKG, One)
                                \_SB.CAGS (WAKG)
                                ADBG (Concatenate ("WAKG: set GPIO mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                            }
                        }

                        If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                        {
                            \_SB.PSD0 (SLOT)
                        }

                        Local7 = Zero
                        If (CondRefOf (RTOH))
                        {
                            Local7 = RTOH (SLOT)
                        }

                        If ((Local7 == Zero))
                        {
                            If (CondRefOf (PWRG))
                            {
                                If (CondRefOf (WOFF))
                                {
                                    If ((WOFF != Zero))
                                    {
                                        Local0 = ((Timer - WOFF) / 0x2710)
                                        If ((Local0 < PDOD))
                                        {
                                            Sleep ((PDOD - Local0))
                                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Sleep time : ", ToHexString ((PDOD - Local0))))
                                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Local0 time : ", ToHexString (Local0)))
                                        }

                                        WOFF = Zero
                                    }
                                }

                                ADBG (Concatenate ("Rtd3Pcie Generic _ON PDOD time : ", ToHexString (PDOD)))
                                ADBG (Concatenate ("Rtd3Pcie Generic _ON Current time : ", ToHexString (Timer)))
                                \PIN.ON (PWRG)
                                Local0 = Zero
                                If (CondRefOf (\R3D0))
                                {
                                    Local0 = \R3D0 (PRTP, SLOT)
                                }

                                If ((Local0 == Zero))
                                {
                                    Sleep (PEP0)
                                }
                            }

                            If (CondRefOf (SCLK))
                            {
                                SPCO (SCLK, One)
                            }

                            If (CondRefOf (RSTG))
                            {
                                \PIN.OFF (RSTG)
                            }
                        }
                    }

                    Method (HPOF, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("POFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        Local1 = (LNRD / 0x03E8)
                        Sleep (Local1)
                        Local7 = Zero
                        If (CondRefOf (RTFH))
                        {
                            Local7 = RTFH (SLOT)
                        }

                        If ((Local7 == Zero))
                        {
                            If (CondRefOf (RSTG))
                            {
                                \PIN.ON (RSTG)
                            }

                            If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                            {
                                \_SB.PSD3 (SLOT)
                            }

                            If (CondRefOf (SCLK))
                            {
                                SPCO (SCLK, Zero)
                            }

                            If (CondRefOf (PWRG))
                            {
                                If ((GPPR () == One))
                                {
                                    \PIN.OFF (PWRG)
                                }

                                If (CondRefOf (WOFF))
                                {
                                    WOFF = Timer
                                }
                            }
                        }

                        If (CondRefOf (WAKG))
                        {
                            If (((WAKG != Zero) && WKEN))
                            {
                                \_SB.SHPO (WAKG, Zero)
                                ADBG (Concatenate ("WAKG: set ACPI mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                            }
                        }

                        ADBG (Concatenate ("Rtd3Pcie _OFF TOFF time : ", ToHexString (WOFF)))
                        If (CondRefOf (CEMP))
                        {
                            CEMP (Zero)
                        }
                    }

                    Method (_PR0, 0, NotSerialized)  // _PR0: Power Resources for D0
                    {
                        If (CondRefOf (RSTG)){}
                        If (CondRefOf (PWRG)){}
                        If (CondRefOf (WAKG)){}
                        If (CondRefOf (SCLK)){}
                        If (CondRefOf (HPR0))
                        {
                            Return (HPR0 ())
                        }

                        Return (Package (0x01)
                        {
                            RAPR, 
                        })
                    }

                    Method (_PR3, 0, NotSerialized)  // _PR3: Power Resources for D3hot
                    {
                        If (CondRefOf (HPR3))
                        {
                            Return (HPR3 ())
                        }

                        Return (Package (0x01)
                        {
                            RAPR, 
                        })
                    }

                    Method (UPRD, 1, Serialized)
                    {
                        If ((Arg0 <= 0x2710))
                        {
                            LNRD = Arg0
                        }

                        Return (LNRD) /* \_SB_.PC00.RP13.LNRD */
                    }

                    Method (XPEH, 0, NotSerialized)
                    {
                        If (WKEN)
                        {
                            If ((WAKS == One))
                            {
                                \_SB.SHPO (WAKG, One)
                            }

                            Notify (THRP, 0x02) // Device Wake
                        }

                        Return (Zero)
                    }

                    Method (GP13, 0, NotSerialized)
                    {
                        If (\_SB.ISME (WAKG))
                        {
                            XPEH ()
                            \_SB.CAGS (WAKG)
                        }

                        Return (Zero)
                    }
                }

                Scope (\_GPE)
                {
                    Method (XX13, 0, NotSerialized)
                    {
                        \_SB.PC00.RP13.XPEH ()
                    }
                }
            }
        }
    }

    If (CondRefOf (\_SB.PC00.RP14))
    {
        Scope (\_SB.PC00.RP14)
        {
            Field (R3NV, AnyAcc, NoLock, Preserve)
            {
                Offset (0xB6), 
                RD3S,   1, 
                S0WS,   3, 
                RSTH,   1, 
                RSTA,   1, 
                PWRS,   1, 
                PWRA,   1, 
                WAKS,   1, 
                WAKA,   1, 
                CLQS,   1, 
                CLQN,   4, 
                DS4S,   1, 
                RSTP,   32, 
                PWRP,   32, 
                WAKH,   32
            }

            If ((RD3S == One))
            {
                Scope (\_SB.PC00.RP14)
                {
                    Alias (\_SB.PC00.RP14, THRP)
                    If ((CLQS == One))
                    {
                        Name (SCLK, 0xFF)
                        SCLK = CLQN /* \_SB_.PC00.RP14.CLQN */
                    }

                    Name (WAKP, Zero)
                    Name (WAKG, Zero)
                    WAKG = WAKH /* \_SB_.PC00.RP14.WAKH */
                    If ((RSTH == One))
                    {
                        Name (RSTG, Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                        RSTG [Zero] = RSTP /* \_SB_.PC00.RP14.RSTP */
                        RSTG [One] = RSTA /* \_SB_.PC00.RP14.RSTA */
                    }

                    If ((PWRS == One))
                    {
                        Name (PWRG, Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                        PWRG [Zero] = PWRP /* \_SB_.PC00.RP14.PWRP */
                        PWRG [One] = PWRA /* \_SB_.PC00.RP14.PWRA */
                    }

                    Name (WKEN, Zero)
                    Name (WOFF, Zero)
                    Name (LNRD, Zero)
                    Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                    {
                        If (CondRefOf (S0WS))
                        {
                            Return (S0WS) /* \_SB_.PC00.RP14.S0WS */
                        }

                        ADBG (Concatenate ("_S0W For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (RD3C))
                        {
                            If ((RD3C == 0x02))
                            {
                                ADBG (Concatenate ("_S0W - D3 Cold Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (0x04)
                            }
                            ElseIf ((RD3C == One))
                            {
                                ADBG (Concatenate ("_S0W - D3 Hot For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (0x03)
                            }
                        }

                        ADBG (Concatenate ("_S0W - D0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        Return (Zero)
                    }

                    Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                    {
                        ADBG (Concatenate ("_DSW For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (Arg1)
                        {
                            WKEN = One
                            ADBG (Concatenate ("_DSW Sx Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                        ElseIf ((Arg0 && Arg2))
                        {
                            WKEN = One
                            ADBG (Concatenate ("_DSW D3 Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                        Else
                        {
                            WKEN = Zero
                            ADBG (Concatenate ("_DSW D0 Wake Disable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    Method (PPS0, 0, Serialized)
                    {
                        ADBG (Concatenate ("PPS0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                        ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                    }

                    Method (PPS3, 0, Serialized)
                    {
                        ADBG (Concatenate ("PPS3 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                        ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                    }

                    PowerResource (RAPR, 0x00, 0x0000)
                    {
                        Method (_STA, 0, NotSerialized)  // _STA: Status
                        {
                            ADBG (Concatenate ("PXP _STA Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_STA return 0 as VDID = 0xFFFFFFFF")
                                Return (Zero)
                            }

                            If ((GPRS (0x02) == Zero))
                            {
                                Return (Zero)
                            }

                            If (CondRefOf (HSTA))
                            {
                                Return (HSTA ())
                            }

                            Return (PSTA ())
                        }

                        Method (_ON, 0, NotSerialized)  // _ON_: Power On
                        {
                            ADBG (Concatenate ("PXP _ON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_ON return as VDID = 0xFFFFFFFF")
                            }
                            ElseIf ((GPRS (One) == Zero)){}
                            ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                            {
                                HPON ()
                                L23D ()
                            }
                        }

                        Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                        {
                            ADBG (Concatenate ("PXP _OFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_OFF return as VDID = 0xFFFFFFFF")
                            }
                            ElseIf ((GPRS (Zero) == Zero)){}
                            ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                            {
                                DL23 ()
                                HPOF ()
                            }
                        }
                    }

                    Method (GPPR, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("GPPR Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (WAKP))
                        {
                            If (((WAKP != Zero) && (WKEN == Zero)))
                            {
                                ADBG (Concatenate ("WAKE enable and keep CIO power on for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        If (CondRefOf (PCPB))
                        {
                            If ((PCPB != Zero))
                            {
                                ADBG (Concatenate ("PCIe core power veto bitmask is not Zero now, not allow for core power removal. For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        If (CondRefOf (DVES))
                        {
                            If ((DVES () == Zero))
                            {
                                ADBG (Concatenate ("DG Device core power removal is Denied for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        Return (One)
                    }

                    Method (GPRS, 1, Serialized)
                    {
                        ADBG (Concatenate ("GPRS Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((PGRT == Zero))
                        {
                            Return (Zero)
                        }

                        If (CondRefOf (RD3C))
                        {
                            If ((RD3C != 0x02))
                            {
                                ADBG (Concatenate ("Skiping D3 Flow as D3Cold support is Disable for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                If ((Arg0 != 0x02))
                                {
                                    If (CondRefOf (CEMP))
                                    {
                                        CEMP (One)
                                    }
                                }

                                Return (Zero)
                            }
                        }

                        If (CondRefOf (PRMV))
                        {
                            If ((PRMV == One))
                            {
                                ADBG (Concatenate ("Skiping D3 Flow for Storage Device Mapped under VMD connected to ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        Return (One)
                    }

                    Method (PSTA, 0, NotSerialized)
                    {
                        If ((VDID == 0xFFFFFFFF))
                        {
                            Return (Zero)
                        }

                        If ((PWRS == One))
                        {
                            If ((\_SB.GGOV (PWRP) == PWRA))
                            {
                                Return (One)
                            }
                            Else
                            {
                                Return (Zero)
                            }
                        }

                        If ((RSTH == One))
                        {
                            If ((\_SB.GGOV (RSTP) == !RSTA))
                            {
                                Return (One)
                            }
                            Else
                            {
                                Return (Zero)
                            }
                        }

                        Return (Zero)
                    }

                    Method (HPON, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("PON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (CEMP))
                        {
                            CEMP (One)
                        }

                        If (CondRefOf (WAKG))
                        {
                            If ((WAKG != Zero))
                            {
                                \_SB.SHPO (WAKG, One)
                                \_SB.CAGS (WAKG)
                                ADBG (Concatenate ("WAKG: set GPIO mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                            }
                        }

                        If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                        {
                            \_SB.PSD0 (SLOT)
                        }

                        Local7 = Zero
                        If (CondRefOf (RTOH))
                        {
                            Local7 = RTOH (SLOT)
                        }

                        If ((Local7 == Zero))
                        {
                            If (CondRefOf (PWRG))
                            {
                                If (CondRefOf (WOFF))
                                {
                                    If ((WOFF != Zero))
                                    {
                                        Local0 = ((Timer - WOFF) / 0x2710)
                                        If ((Local0 < PDOD))
                                        {
                                            Sleep ((PDOD - Local0))
                                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Sleep time : ", ToHexString ((PDOD - Local0))))
                                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Local0 time : ", ToHexString (Local0)))
                                        }

                                        WOFF = Zero
                                    }
                                }

                                ADBG (Concatenate ("Rtd3Pcie Generic _ON PDOD time : ", ToHexString (PDOD)))
                                ADBG (Concatenate ("Rtd3Pcie Generic _ON Current time : ", ToHexString (Timer)))
                                \PIN.ON (PWRG)
                                Local0 = Zero
                                If (CondRefOf (\R3D0))
                                {
                                    Local0 = \R3D0 (PRTP, SLOT)
                                }

                                If ((Local0 == Zero))
                                {
                                    Sleep (PEP0)
                                }
                            }

                            If (CondRefOf (SCLK))
                            {
                                SPCO (SCLK, One)
                            }

                            If (CondRefOf (RSTG))
                            {
                                \PIN.OFF (RSTG)
                            }
                        }
                    }

                    Method (HPOF, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("POFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        Local1 = (LNRD / 0x03E8)
                        Sleep (Local1)
                        Local7 = Zero
                        If (CondRefOf (RTFH))
                        {
                            Local7 = RTFH (SLOT)
                        }

                        If ((Local7 == Zero))
                        {
                            If (CondRefOf (RSTG))
                            {
                                \PIN.ON (RSTG)
                            }

                            If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                            {
                                \_SB.PSD3 (SLOT)
                            }

                            If (CondRefOf (SCLK))
                            {
                                SPCO (SCLK, Zero)
                            }

                            If (CondRefOf (PWRG))
                            {
                                If ((GPPR () == One))
                                {
                                    \PIN.OFF (PWRG)
                                }

                                If (CondRefOf (WOFF))
                                {
                                    WOFF = Timer
                                }
                            }
                        }

                        If (CondRefOf (WAKG))
                        {
                            If (((WAKG != Zero) && WKEN))
                            {
                                \_SB.SHPO (WAKG, Zero)
                                ADBG (Concatenate ("WAKG: set ACPI mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                            }
                        }

                        ADBG (Concatenate ("Rtd3Pcie _OFF TOFF time : ", ToHexString (WOFF)))
                        If (CondRefOf (CEMP))
                        {
                            CEMP (Zero)
                        }
                    }

                    Method (_PR0, 0, NotSerialized)  // _PR0: Power Resources for D0
                    {
                        If (CondRefOf (RSTG)){}
                        If (CondRefOf (PWRG)){}
                        If (CondRefOf (WAKG)){}
                        If (CondRefOf (SCLK)){}
                        If (CondRefOf (HPR0))
                        {
                            Return (HPR0 ())
                        }

                        Return (Package (0x01)
                        {
                            RAPR, 
                        })
                    }

                    Method (_PR3, 0, NotSerialized)  // _PR3: Power Resources for D3hot
                    {
                        If (CondRefOf (HPR3))
                        {
                            Return (HPR3 ())
                        }

                        Return (Package (0x01)
                        {
                            RAPR, 
                        })
                    }

                    Method (UPRD, 1, Serialized)
                    {
                        If ((Arg0 <= 0x2710))
                        {
                            LNRD = Arg0
                        }

                        Return (LNRD) /* \_SB_.PC00.RP14.LNRD */
                    }

                    Method (XPEH, 0, NotSerialized)
                    {
                        If (WKEN)
                        {
                            If ((WAKS == One))
                            {
                                \_SB.SHPO (WAKG, One)
                            }

                            Notify (THRP, 0x02) // Device Wake
                        }

                        Return (Zero)
                    }

                    Method (GP14, 0, NotSerialized)
                    {
                        If (\_SB.ISME (WAKG))
                        {
                            XPEH ()
                            \_SB.CAGS (WAKG)
                        }

                        Return (Zero)
                    }
                }

                Scope (\_GPE)
                {
                    Method (XX14, 0, NotSerialized)
                    {
                        \_SB.PC00.RP14.XPEH ()
                    }
                }
            }
        }
    }

    If (CondRefOf (\_SB.PC00.RP15))
    {
        Scope (\_SB.PC00.RP15)
        {
            Field (R3NV, AnyAcc, NoLock, Preserve)
            {
                Offset (0xC4), 
                RD3S,   1, 
                S0WS,   3, 
                RSTH,   1, 
                RSTA,   1, 
                PWRS,   1, 
                PWRA,   1, 
                WAKS,   1, 
                WAKA,   1, 
                CLQS,   1, 
                CLQN,   4, 
                DS4S,   1, 
                RSTP,   32, 
                PWRP,   32, 
                WAKH,   32
            }

            If ((RD3S == One))
            {
                Scope (\_SB.PC00.RP15)
                {
                    Alias (\_SB.PC00.RP15, THRP)
                    If ((CLQS == One))
                    {
                        Name (SCLK, 0xFF)
                        SCLK = CLQN /* \_SB_.PC00.RP15.CLQN */
                    }

                    Name (WAKP, Zero)
                    Name (WAKG, Zero)
                    WAKG = WAKH /* \_SB_.PC00.RP15.WAKH */
                    If ((RSTH == One))
                    {
                        Name (RSTG, Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                        RSTG [Zero] = RSTP /* \_SB_.PC00.RP15.RSTP */
                        RSTG [One] = RSTA /* \_SB_.PC00.RP15.RSTA */
                    }

                    If ((PWRS == One))
                    {
                        Name (PWRG, Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                        PWRG [Zero] = PWRP /* \_SB_.PC00.RP15.PWRP */
                        PWRG [One] = PWRA /* \_SB_.PC00.RP15.PWRA */
                    }

                    Name (WKEN, Zero)
                    Name (WOFF, Zero)
                    Name (LNRD, Zero)
                    Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                    {
                        If (CondRefOf (S0WS))
                        {
                            Return (S0WS) /* \_SB_.PC00.RP15.S0WS */
                        }

                        ADBG (Concatenate ("_S0W For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (RD3C))
                        {
                            If ((RD3C == 0x02))
                            {
                                ADBG (Concatenate ("_S0W - D3 Cold Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (0x04)
                            }
                            ElseIf ((RD3C == One))
                            {
                                ADBG (Concatenate ("_S0W - D3 Hot For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (0x03)
                            }
                        }

                        ADBG (Concatenate ("_S0W - D0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        Return (Zero)
                    }

                    Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                    {
                        ADBG (Concatenate ("_DSW For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (Arg1)
                        {
                            WKEN = One
                            ADBG (Concatenate ("_DSW Sx Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                        ElseIf ((Arg0 && Arg2))
                        {
                            WKEN = One
                            ADBG (Concatenate ("_DSW D3 Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                        Else
                        {
                            WKEN = Zero
                            ADBG (Concatenate ("_DSW D0 Wake Disable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    Method (PPS0, 0, Serialized)
                    {
                        ADBG (Concatenate ("PPS0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                        ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                    }

                    Method (PPS3, 0, Serialized)
                    {
                        ADBG (Concatenate ("PPS3 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                        ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                    }

                    PowerResource (RAPR, 0x00, 0x0000)
                    {
                        Method (_STA, 0, NotSerialized)  // _STA: Status
                        {
                            ADBG (Concatenate ("PXP _STA Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_STA return 0 as VDID = 0xFFFFFFFF")
                                Return (Zero)
                            }

                            If ((GPRS (0x02) == Zero))
                            {
                                Return (Zero)
                            }

                            If (CondRefOf (HSTA))
                            {
                                Return (HSTA ())
                            }

                            Return (PSTA ())
                        }

                        Method (_ON, 0, NotSerialized)  // _ON_: Power On
                        {
                            ADBG (Concatenate ("PXP _ON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_ON return as VDID = 0xFFFFFFFF")
                            }
                            ElseIf ((GPRS (One) == Zero)){}
                            ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                            {
                                HPON ()
                                L23D ()
                            }
                        }

                        Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                        {
                            ADBG (Concatenate ("PXP _OFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_OFF return as VDID = 0xFFFFFFFF")
                            }
                            ElseIf ((GPRS (Zero) == Zero)){}
                            ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                            {
                                DL23 ()
                                HPOF ()
                            }
                        }
                    }

                    Method (GPPR, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("GPPR Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (WAKP))
                        {
                            If (((WAKP != Zero) && (WKEN == Zero)))
                            {
                                ADBG (Concatenate ("WAKE enable and keep CIO power on for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        If (CondRefOf (PCPB))
                        {
                            If ((PCPB != Zero))
                            {
                                ADBG (Concatenate ("PCIe core power veto bitmask is not Zero now, not allow for core power removal. For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        If (CondRefOf (DVES))
                        {
                            If ((DVES () == Zero))
                            {
                                ADBG (Concatenate ("DG Device core power removal is Denied for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        Return (One)
                    }

                    Method (GPRS, 1, Serialized)
                    {
                        ADBG (Concatenate ("GPRS Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((PGRT == Zero))
                        {
                            Return (Zero)
                        }

                        If (CondRefOf (RD3C))
                        {
                            If ((RD3C != 0x02))
                            {
                                ADBG (Concatenate ("Skiping D3 Flow as D3Cold support is Disable for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                If ((Arg0 != 0x02))
                                {
                                    If (CondRefOf (CEMP))
                                    {
                                        CEMP (One)
                                    }
                                }

                                Return (Zero)
                            }
                        }

                        If (CondRefOf (PRMV))
                        {
                            If ((PRMV == One))
                            {
                                ADBG (Concatenate ("Skiping D3 Flow for Storage Device Mapped under VMD connected to ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        Return (One)
                    }

                    Method (PSTA, 0, NotSerialized)
                    {
                        If ((VDID == 0xFFFFFFFF))
                        {
                            Return (Zero)
                        }

                        If ((PWRS == One))
                        {
                            If ((\_SB.GGOV (PWRP) == PWRA))
                            {
                                Return (One)
                            }
                            Else
                            {
                                Return (Zero)
                            }
                        }

                        If ((RSTH == One))
                        {
                            If ((\_SB.GGOV (RSTP) == !RSTA))
                            {
                                Return (One)
                            }
                            Else
                            {
                                Return (Zero)
                            }
                        }

                        Return (Zero)
                    }

                    Method (HPON, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("PON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (CEMP))
                        {
                            CEMP (One)
                        }

                        If (CondRefOf (WAKG))
                        {
                            If ((WAKG != Zero))
                            {
                                \_SB.SHPO (WAKG, One)
                                \_SB.CAGS (WAKG)
                                ADBG (Concatenate ("WAKG: set GPIO mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                            }
                        }

                        If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                        {
                            \_SB.PSD0 (SLOT)
                        }

                        Local7 = Zero
                        If (CondRefOf (RTOH))
                        {
                            Local7 = RTOH (SLOT)
                        }

                        If ((Local7 == Zero))
                        {
                            If (CondRefOf (PWRG))
                            {
                                If (CondRefOf (WOFF))
                                {
                                    If ((WOFF != Zero))
                                    {
                                        Local0 = ((Timer - WOFF) / 0x2710)
                                        If ((Local0 < PDOD))
                                        {
                                            Sleep ((PDOD - Local0))
                                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Sleep time : ", ToHexString ((PDOD - Local0))))
                                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Local0 time : ", ToHexString (Local0)))
                                        }

                                        WOFF = Zero
                                    }
                                }

                                ADBG (Concatenate ("Rtd3Pcie Generic _ON PDOD time : ", ToHexString (PDOD)))
                                ADBG (Concatenate ("Rtd3Pcie Generic _ON Current time : ", ToHexString (Timer)))
                                \PIN.ON (PWRG)
                                Local0 = Zero
                                If (CondRefOf (\R3D0))
                                {
                                    Local0 = \R3D0 (PRTP, SLOT)
                                }

                                If ((Local0 == Zero))
                                {
                                    Sleep (PEP0)
                                }
                            }

                            If (CondRefOf (SCLK))
                            {
                                SPCO (SCLK, One)
                            }

                            If (CondRefOf (RSTG))
                            {
                                \PIN.OFF (RSTG)
                            }
                        }
                    }

                    Method (HPOF, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("POFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        Local1 = (LNRD / 0x03E8)
                        Sleep (Local1)
                        Local7 = Zero
                        If (CondRefOf (RTFH))
                        {
                            Local7 = RTFH (SLOT)
                        }

                        If ((Local7 == Zero))
                        {
                            If (CondRefOf (RSTG))
                            {
                                \PIN.ON (RSTG)
                            }

                            If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                            {
                                \_SB.PSD3 (SLOT)
                            }

                            If (CondRefOf (SCLK))
                            {
                                SPCO (SCLK, Zero)
                            }

                            If (CondRefOf (PWRG))
                            {
                                If ((GPPR () == One))
                                {
                                    \PIN.OFF (PWRG)
                                }

                                If (CondRefOf (WOFF))
                                {
                                    WOFF = Timer
                                }
                            }
                        }

                        If (CondRefOf (WAKG))
                        {
                            If (((WAKG != Zero) && WKEN))
                            {
                                \_SB.SHPO (WAKG, Zero)
                                ADBG (Concatenate ("WAKG: set ACPI mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                            }
                        }

                        ADBG (Concatenate ("Rtd3Pcie _OFF TOFF time : ", ToHexString (WOFF)))
                        If (CondRefOf (CEMP))
                        {
                            CEMP (Zero)
                        }
                    }

                    Method (_PR0, 0, NotSerialized)  // _PR0: Power Resources for D0
                    {
                        If (CondRefOf (RSTG)){}
                        If (CondRefOf (PWRG)){}
                        If (CondRefOf (WAKG)){}
                        If (CondRefOf (SCLK)){}
                        If (CondRefOf (HPR0))
                        {
                            Return (HPR0 ())
                        }

                        Return (Package (0x01)
                        {
                            RAPR, 
                        })
                    }

                    Method (_PR3, 0, NotSerialized)  // _PR3: Power Resources for D3hot
                    {
                        If (CondRefOf (HPR3))
                        {
                            Return (HPR3 ())
                        }

                        Return (Package (0x01)
                        {
                            RAPR, 
                        })
                    }

                    Method (UPRD, 1, Serialized)
                    {
                        If ((Arg0 <= 0x2710))
                        {
                            LNRD = Arg0
                        }

                        Return (LNRD) /* \_SB_.PC00.RP15.LNRD */
                    }

                    Method (XPEH, 0, NotSerialized)
                    {
                        If (WKEN)
                        {
                            If ((WAKS == One))
                            {
                                \_SB.SHPO (WAKG, One)
                            }

                            Notify (THRP, 0x02) // Device Wake
                        }

                        Return (Zero)
                    }

                    Method (GP15, 0, NotSerialized)
                    {
                        If (\_SB.ISME (WAKG))
                        {
                            XPEH ()
                            \_SB.CAGS (WAKG)
                        }

                        Return (Zero)
                    }
                }

                Scope (\_GPE)
                {
                    Method (XX15, 0, NotSerialized)
                    {
                        \_SB.PC00.RP15.XPEH ()
                    }
                }
            }
        }
    }

    If (CondRefOf (\_SB.PC00.RP16))
    {
        Scope (\_SB.PC00.RP16)
        {
            Field (R3NV, AnyAcc, NoLock, Preserve)
            {
                Offset (0xD2), 
                RD3S,   1, 
                S0WS,   3, 
                RSTH,   1, 
                RSTA,   1, 
                PWRS,   1, 
                PWRA,   1, 
                WAKS,   1, 
                WAKA,   1, 
                CLQS,   1, 
                CLQN,   4, 
                DS4S,   1, 
                RSTP,   32, 
                PWRP,   32, 
                WAKH,   32
            }

            If ((RD3S == One))
            {
                Scope (\_SB.PC00.RP16)
                {
                    Alias (\_SB.PC00.RP16, THRP)
                    If ((CLQS == One))
                    {
                        Name (SCLK, 0xFF)
                        SCLK = CLQN /* \_SB_.PC00.RP16.CLQN */
                    }

                    Name (WAKP, Zero)
                    Name (WAKG, Zero)
                    WAKG = WAKH /* \_SB_.PC00.RP16.WAKH */
                    If ((RSTH == One))
                    {
                        Name (RSTG, Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                        RSTG [Zero] = RSTP /* \_SB_.PC00.RP16.RSTP */
                        RSTG [One] = RSTA /* \_SB_.PC00.RP16.RSTA */
                    }

                    If ((PWRS == One))
                    {
                        Name (PWRG, Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                        PWRG [Zero] = PWRP /* \_SB_.PC00.RP16.PWRP */
                        PWRG [One] = PWRA /* \_SB_.PC00.RP16.PWRA */
                    }

                    Name (WKEN, Zero)
                    Name (WOFF, Zero)
                    Name (LNRD, Zero)
                    Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                    {
                        If (CondRefOf (S0WS))
                        {
                            Return (S0WS) /* \_SB_.PC00.RP16.S0WS */
                        }

                        ADBG (Concatenate ("_S0W For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (RD3C))
                        {
                            If ((RD3C == 0x02))
                            {
                                ADBG (Concatenate ("_S0W - D3 Cold Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (0x04)
                            }
                            ElseIf ((RD3C == One))
                            {
                                ADBG (Concatenate ("_S0W - D3 Hot For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (0x03)
                            }
                        }

                        ADBG (Concatenate ("_S0W - D0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        Return (Zero)
                    }

                    Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                    {
                        ADBG (Concatenate ("_DSW For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (Arg1)
                        {
                            WKEN = One
                            ADBG (Concatenate ("_DSW Sx Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                        ElseIf ((Arg0 && Arg2))
                        {
                            WKEN = One
                            ADBG (Concatenate ("_DSW D3 Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                        Else
                        {
                            WKEN = Zero
                            ADBG (Concatenate ("_DSW D0 Wake Disable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    Method (PPS0, 0, Serialized)
                    {
                        ADBG (Concatenate ("PPS0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                        ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                    }

                    Method (PPS3, 0, Serialized)
                    {
                        ADBG (Concatenate ("PPS3 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                        ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                    }

                    PowerResource (RAPR, 0x00, 0x0000)
                    {
                        Method (_STA, 0, NotSerialized)  // _STA: Status
                        {
                            ADBG (Concatenate ("PXP _STA Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_STA return 0 as VDID = 0xFFFFFFFF")
                                Return (Zero)
                            }

                            If ((GPRS (0x02) == Zero))
                            {
                                Return (Zero)
                            }

                            If (CondRefOf (HSTA))
                            {
                                Return (HSTA ())
                            }

                            Return (PSTA ())
                        }

                        Method (_ON, 0, NotSerialized)  // _ON_: Power On
                        {
                            ADBG (Concatenate ("PXP _ON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_ON return as VDID = 0xFFFFFFFF")
                            }
                            ElseIf ((GPRS (One) == Zero)){}
                            ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                            {
                                HPON ()
                                L23D ()
                            }
                        }

                        Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                        {
                            ADBG (Concatenate ("PXP _OFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_OFF return as VDID = 0xFFFFFFFF")
                            }
                            ElseIf ((GPRS (Zero) == Zero)){}
                            ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                            {
                                DL23 ()
                                HPOF ()
                            }
                        }
                    }

                    Method (GPPR, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("GPPR Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (WAKP))
                        {
                            If (((WAKP != Zero) && (WKEN == Zero)))
                            {
                                ADBG (Concatenate ("WAKE enable and keep CIO power on for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        If (CondRefOf (PCPB))
                        {
                            If ((PCPB != Zero))
                            {
                                ADBG (Concatenate ("PCIe core power veto bitmask is not Zero now, not allow for core power removal. For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        If (CondRefOf (DVES))
                        {
                            If ((DVES () == Zero))
                            {
                                ADBG (Concatenate ("DG Device core power removal is Denied for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        Return (One)
                    }

                    Method (GPRS, 1, Serialized)
                    {
                        ADBG (Concatenate ("GPRS Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((PGRT == Zero))
                        {
                            Return (Zero)
                        }

                        If (CondRefOf (RD3C))
                        {
                            If ((RD3C != 0x02))
                            {
                                ADBG (Concatenate ("Skiping D3 Flow as D3Cold support is Disable for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                If ((Arg0 != 0x02))
                                {
                                    If (CondRefOf (CEMP))
                                    {
                                        CEMP (One)
                                    }
                                }

                                Return (Zero)
                            }
                        }

                        If (CondRefOf (PRMV))
                        {
                            If ((PRMV == One))
                            {
                                ADBG (Concatenate ("Skiping D3 Flow for Storage Device Mapped under VMD connected to ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        Return (One)
                    }

                    Method (PSTA, 0, NotSerialized)
                    {
                        If ((VDID == 0xFFFFFFFF))
                        {
                            Return (Zero)
                        }

                        If ((PWRS == One))
                        {
                            If ((\_SB.GGOV (PWRP) == PWRA))
                            {
                                Return (One)
                            }
                            Else
                            {
                                Return (Zero)
                            }
                        }

                        If ((RSTH == One))
                        {
                            If ((\_SB.GGOV (RSTP) == !RSTA))
                            {
                                Return (One)
                            }
                            Else
                            {
                                Return (Zero)
                            }
                        }

                        Return (Zero)
                    }

                    Method (HPON, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("PON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (CEMP))
                        {
                            CEMP (One)
                        }

                        If (CondRefOf (WAKG))
                        {
                            If ((WAKG != Zero))
                            {
                                \_SB.SHPO (WAKG, One)
                                \_SB.CAGS (WAKG)
                                ADBG (Concatenate ("WAKG: set GPIO mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                            }
                        }

                        If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                        {
                            \_SB.PSD0 (SLOT)
                        }

                        Local7 = Zero
                        If (CondRefOf (RTOH))
                        {
                            Local7 = RTOH (SLOT)
                        }

                        If ((Local7 == Zero))
                        {
                            If (CondRefOf (PWRG))
                            {
                                If (CondRefOf (WOFF))
                                {
                                    If ((WOFF != Zero))
                                    {
                                        Local0 = ((Timer - WOFF) / 0x2710)
                                        If ((Local0 < PDOD))
                                        {
                                            Sleep ((PDOD - Local0))
                                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Sleep time : ", ToHexString ((PDOD - Local0))))
                                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Local0 time : ", ToHexString (Local0)))
                                        }

                                        WOFF = Zero
                                    }
                                }

                                ADBG (Concatenate ("Rtd3Pcie Generic _ON PDOD time : ", ToHexString (PDOD)))
                                ADBG (Concatenate ("Rtd3Pcie Generic _ON Current time : ", ToHexString (Timer)))
                                \PIN.ON (PWRG)
                                Local0 = Zero
                                If (CondRefOf (\R3D0))
                                {
                                    Local0 = \R3D0 (PRTP, SLOT)
                                }

                                If ((Local0 == Zero))
                                {
                                    Sleep (PEP0)
                                }
                            }

                            If (CondRefOf (SCLK))
                            {
                                SPCO (SCLK, One)
                            }

                            If (CondRefOf (RSTG))
                            {
                                \PIN.OFF (RSTG)
                            }
                        }
                    }

                    Method (HPOF, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("POFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        Local1 = (LNRD / 0x03E8)
                        Sleep (Local1)
                        Local7 = Zero
                        If (CondRefOf (RTFH))
                        {
                            Local7 = RTFH (SLOT)
                        }

                        If ((Local7 == Zero))
                        {
                            If (CondRefOf (RSTG))
                            {
                                \PIN.ON (RSTG)
                            }

                            If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                            {
                                \_SB.PSD3 (SLOT)
                            }

                            If (CondRefOf (SCLK))
                            {
                                SPCO (SCLK, Zero)
                            }

                            If (CondRefOf (PWRG))
                            {
                                If ((GPPR () == One))
                                {
                                    \PIN.OFF (PWRG)
                                }

                                If (CondRefOf (WOFF))
                                {
                                    WOFF = Timer
                                }
                            }
                        }

                        If (CondRefOf (WAKG))
                        {
                            If (((WAKG != Zero) && WKEN))
                            {
                                \_SB.SHPO (WAKG, Zero)
                                ADBG (Concatenate ("WAKG: set ACPI mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                            }
                        }

                        ADBG (Concatenate ("Rtd3Pcie _OFF TOFF time : ", ToHexString (WOFF)))
                        If (CondRefOf (CEMP))
                        {
                            CEMP (Zero)
                        }
                    }

                    Method (_PR0, 0, NotSerialized)  // _PR0: Power Resources for D0
                    {
                        If (CondRefOf (RSTG)){}
                        If (CondRefOf (PWRG)){}
                        If (CondRefOf (WAKG)){}
                        If (CondRefOf (SCLK)){}
                        If (CondRefOf (HPR0))
                        {
                            Return (HPR0 ())
                        }

                        Return (Package (0x01)
                        {
                            RAPR, 
                        })
                    }

                    Method (_PR3, 0, NotSerialized)  // _PR3: Power Resources for D3hot
                    {
                        If (CondRefOf (HPR3))
                        {
                            Return (HPR3 ())
                        }

                        Return (Package (0x01)
                        {
                            RAPR, 
                        })
                    }

                    Method (UPRD, 1, Serialized)
                    {
                        If ((Arg0 <= 0x2710))
                        {
                            LNRD = Arg0
                        }

                        Return (LNRD) /* \_SB_.PC00.RP16.LNRD */
                    }

                    Method (XPEH, 0, NotSerialized)
                    {
                        If (WKEN)
                        {
                            If ((WAKS == One))
                            {
                                \_SB.SHPO (WAKG, One)
                            }

                            Notify (THRP, 0x02) // Device Wake
                        }

                        Return (Zero)
                    }

                    Method (GP16, 0, NotSerialized)
                    {
                        If (\_SB.ISME (WAKG))
                        {
                            XPEH ()
                            \_SB.CAGS (WAKG)
                        }

                        Return (Zero)
                    }
                }

                Scope (\_GPE)
                {
                    Method (XX16, 0, NotSerialized)
                    {
                        \_SB.PC00.RP16.XPEH ()
                    }
                }
            }
        }
    }

    If (CondRefOf (\_SB.PC00.RP17))
    {
        Scope (\_SB.PC00.RP17)
        {
            Field (R3NV, AnyAcc, NoLock, Preserve)
            {
                Offset (0xE0), 
                RD3S,   1, 
                S0WS,   3, 
                RSTH,   1, 
                RSTA,   1, 
                PWRS,   1, 
                PWRA,   1, 
                WAKS,   1, 
                WAKA,   1, 
                CLQS,   1, 
                CLQN,   4, 
                DS4S,   1, 
                RSTP,   32, 
                PWRP,   32, 
                WAKH,   32
            }

            If ((RD3S == One))
            {
                Scope (\_SB.PC00.RP17)
                {
                    Alias (\_SB.PC00.RP17, THRP)
                    If ((CLQS == One))
                    {
                        Name (SCLK, 0xFF)
                        SCLK = CLQN /* \_SB_.PC00.RP17.CLQN */
                    }

                    Name (WAKP, Zero)
                    Name (WAKG, Zero)
                    WAKG = WAKH /* \_SB_.PC00.RP17.WAKH */
                    If ((RSTH == One))
                    {
                        Name (RSTG, Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                        RSTG [Zero] = RSTP /* \_SB_.PC00.RP17.RSTP */
                        RSTG [One] = RSTA /* \_SB_.PC00.RP17.RSTA */
                    }

                    If ((PWRS == One))
                    {
                        Name (PWRG, Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                        PWRG [Zero] = PWRP /* \_SB_.PC00.RP17.PWRP */
                        PWRG [One] = PWRA /* \_SB_.PC00.RP17.PWRA */
                    }

                    Name (WKEN, Zero)
                    Name (WOFF, Zero)
                    Name (LNRD, Zero)
                    Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                    {
                        If (CondRefOf (S0WS))
                        {
                            Return (S0WS) /* \_SB_.PC00.RP17.S0WS */
                        }

                        ADBG (Concatenate ("_S0W For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (RD3C))
                        {
                            If ((RD3C == 0x02))
                            {
                                ADBG (Concatenate ("_S0W - D3 Cold Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (0x04)
                            }
                            ElseIf ((RD3C == One))
                            {
                                ADBG (Concatenate ("_S0W - D3 Hot For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (0x03)
                            }
                        }

                        ADBG (Concatenate ("_S0W - D0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        Return (Zero)
                    }

                    Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                    {
                        ADBG (Concatenate ("_DSW For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (Arg1)
                        {
                            WKEN = One
                            ADBG (Concatenate ("_DSW Sx Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                        ElseIf ((Arg0 && Arg2))
                        {
                            WKEN = One
                            ADBG (Concatenate ("_DSW D3 Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                        Else
                        {
                            WKEN = Zero
                            ADBG (Concatenate ("_DSW D0 Wake Disable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    Method (PPS0, 0, Serialized)
                    {
                        ADBG (Concatenate ("PPS0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                        ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                    }

                    Method (PPS3, 0, Serialized)
                    {
                        ADBG (Concatenate ("PPS3 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                        ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                    }

                    PowerResource (RAPR, 0x00, 0x0000)
                    {
                        Method (_STA, 0, NotSerialized)  // _STA: Status
                        {
                            ADBG (Concatenate ("PXP _STA Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_STA return 0 as VDID = 0xFFFFFFFF")
                                Return (Zero)
                            }

                            If ((GPRS (0x02) == Zero))
                            {
                                Return (Zero)
                            }

                            If (CondRefOf (HSTA))
                            {
                                Return (HSTA ())
                            }

                            Return (PSTA ())
                        }

                        Method (_ON, 0, NotSerialized)  // _ON_: Power On
                        {
                            ADBG (Concatenate ("PXP _ON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_ON return as VDID = 0xFFFFFFFF")
                            }
                            ElseIf ((GPRS (One) == Zero)){}
                            ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                            {
                                HPON ()
                                L23D ()
                            }
                        }

                        Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                        {
                            ADBG (Concatenate ("PXP _OFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_OFF return as VDID = 0xFFFFFFFF")
                            }
                            ElseIf ((GPRS (Zero) == Zero)){}
                            ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                            {
                                DL23 ()
                                HPOF ()
                            }
                        }
                    }

                    Method (GPPR, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("GPPR Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (WAKP))
                        {
                            If (((WAKP != Zero) && (WKEN == Zero)))
                            {
                                ADBG (Concatenate ("WAKE enable and keep CIO power on for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        If (CondRefOf (PCPB))
                        {
                            If ((PCPB != Zero))
                            {
                                ADBG (Concatenate ("PCIe core power veto bitmask is not Zero now, not allow for core power removal. For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        If (CondRefOf (DVES))
                        {
                            If ((DVES () == Zero))
                            {
                                ADBG (Concatenate ("DG Device core power removal is Denied for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        Return (One)
                    }

                    Method (GPRS, 1, Serialized)
                    {
                        ADBG (Concatenate ("GPRS Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((PGRT == Zero))
                        {
                            Return (Zero)
                        }

                        If (CondRefOf (RD3C))
                        {
                            If ((RD3C != 0x02))
                            {
                                ADBG (Concatenate ("Skiping D3 Flow as D3Cold support is Disable for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                If ((Arg0 != 0x02))
                                {
                                    If (CondRefOf (CEMP))
                                    {
                                        CEMP (One)
                                    }
                                }

                                Return (Zero)
                            }
                        }

                        If (CondRefOf (PRMV))
                        {
                            If ((PRMV == One))
                            {
                                ADBG (Concatenate ("Skiping D3 Flow for Storage Device Mapped under VMD connected to ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        Return (One)
                    }

                    Method (PSTA, 0, NotSerialized)
                    {
                        If ((VDID == 0xFFFFFFFF))
                        {
                            Return (Zero)
                        }

                        If ((PWRS == One))
                        {
                            If ((\_SB.GGOV (PWRP) == PWRA))
                            {
                                Return (One)
                            }
                            Else
                            {
                                Return (Zero)
                            }
                        }

                        If ((RSTH == One))
                        {
                            If ((\_SB.GGOV (RSTP) == !RSTA))
                            {
                                Return (One)
                            }
                            Else
                            {
                                Return (Zero)
                            }
                        }

                        Return (Zero)
                    }

                    Method (HPON, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("PON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (CEMP))
                        {
                            CEMP (One)
                        }

                        If (CondRefOf (WAKG))
                        {
                            If ((WAKG != Zero))
                            {
                                \_SB.SHPO (WAKG, One)
                                \_SB.CAGS (WAKG)
                                ADBG (Concatenate ("WAKG: set GPIO mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                            }
                        }

                        If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                        {
                            \_SB.PSD0 (SLOT)
                        }

                        Local7 = Zero
                        If (CondRefOf (RTOH))
                        {
                            Local7 = RTOH (SLOT)
                        }

                        If ((Local7 == Zero))
                        {
                            If (CondRefOf (PWRG))
                            {
                                If (CondRefOf (WOFF))
                                {
                                    If ((WOFF != Zero))
                                    {
                                        Local0 = ((Timer - WOFF) / 0x2710)
                                        If ((Local0 < PDOD))
                                        {
                                            Sleep ((PDOD - Local0))
                                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Sleep time : ", ToHexString ((PDOD - Local0))))
                                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Local0 time : ", ToHexString (Local0)))
                                        }

                                        WOFF = Zero
                                    }
                                }

                                ADBG (Concatenate ("Rtd3Pcie Generic _ON PDOD time : ", ToHexString (PDOD)))
                                ADBG (Concatenate ("Rtd3Pcie Generic _ON Current time : ", ToHexString (Timer)))
                                \PIN.ON (PWRG)
                                Local0 = Zero
                                If (CondRefOf (\R3D0))
                                {
                                    Local0 = \R3D0 (PRTP, SLOT)
                                }

                                If ((Local0 == Zero))
                                {
                                    Sleep (PEP0)
                                }
                            }

                            If (CondRefOf (SCLK))
                            {
                                SPCO (SCLK, One)
                            }

                            If (CondRefOf (RSTG))
                            {
                                \PIN.OFF (RSTG)
                            }
                        }
                    }

                    Method (HPOF, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("POFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        Local1 = (LNRD / 0x03E8)
                        Sleep (Local1)
                        Local7 = Zero
                        If (CondRefOf (RTFH))
                        {
                            Local7 = RTFH (SLOT)
                        }

                        If ((Local7 == Zero))
                        {
                            If (CondRefOf (RSTG))
                            {
                                \PIN.ON (RSTG)
                            }

                            If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                            {
                                \_SB.PSD3 (SLOT)
                            }

                            If (CondRefOf (SCLK))
                            {
                                SPCO (SCLK, Zero)
                            }

                            If (CondRefOf (PWRG))
                            {
                                If ((GPPR () == One))
                                {
                                    \PIN.OFF (PWRG)
                                }

                                If (CondRefOf (WOFF))
                                {
                                    WOFF = Timer
                                }
                            }
                        }

                        If (CondRefOf (WAKG))
                        {
                            If (((WAKG != Zero) && WKEN))
                            {
                                \_SB.SHPO (WAKG, Zero)
                                ADBG (Concatenate ("WAKG: set ACPI mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                            }
                        }

                        ADBG (Concatenate ("Rtd3Pcie _OFF TOFF time : ", ToHexString (WOFF)))
                        If (CondRefOf (CEMP))
                        {
                            CEMP (Zero)
                        }
                    }

                    Method (_PR0, 0, NotSerialized)  // _PR0: Power Resources for D0
                    {
                        If (CondRefOf (RSTG)){}
                        If (CondRefOf (PWRG)){}
                        If (CondRefOf (WAKG)){}
                        If (CondRefOf (SCLK)){}
                        If (CondRefOf (HPR0))
                        {
                            Return (HPR0 ())
                        }

                        Return (Package (0x01)
                        {
                            RAPR, 
                        })
                    }

                    Method (_PR3, 0, NotSerialized)  // _PR3: Power Resources for D3hot
                    {
                        If (CondRefOf (HPR3))
                        {
                            Return (HPR3 ())
                        }

                        Return (Package (0x01)
                        {
                            RAPR, 
                        })
                    }

                    Method (UPRD, 1, Serialized)
                    {
                        If ((Arg0 <= 0x2710))
                        {
                            LNRD = Arg0
                        }

                        Return (LNRD) /* \_SB_.PC00.RP17.LNRD */
                    }

                    Method (XPEH, 0, NotSerialized)
                    {
                        If (WKEN)
                        {
                            If ((WAKS == One))
                            {
                                \_SB.SHPO (WAKG, One)
                            }

                            Notify (THRP, 0x02) // Device Wake
                        }

                        Return (Zero)
                    }

                    Method (GP17, 0, NotSerialized)
                    {
                        If (\_SB.ISME (WAKG))
                        {
                            XPEH ()
                            \_SB.CAGS (WAKG)
                        }

                        Return (Zero)
                    }
                }

                Scope (\_GPE)
                {
                    Method (XX17, 0, NotSerialized)
                    {
                        \_SB.PC00.RP17.XPEH ()
                    }
                }
            }
        }
    }

    If (CondRefOf (\_SB.PC00.RP18))
    {
        Scope (\_SB.PC00.RP18)
        {
            Field (R3NV, AnyAcc, NoLock, Preserve)
            {
                Offset (0xEE), 
                RD3S,   1, 
                S0WS,   3, 
                RSTH,   1, 
                RSTA,   1, 
                PWRS,   1, 
                PWRA,   1, 
                WAKS,   1, 
                WAKA,   1, 
                CLQS,   1, 
                CLQN,   4, 
                DS4S,   1, 
                RSTP,   32, 
                PWRP,   32, 
                WAKH,   32
            }

            If ((RD3S == One))
            {
                Scope (\_SB.PC00.RP18)
                {
                    Alias (\_SB.PC00.RP18, THRP)
                    If ((CLQS == One))
                    {
                        Name (SCLK, 0xFF)
                        SCLK = CLQN /* \_SB_.PC00.RP18.CLQN */
                    }

                    Name (WAKP, Zero)
                    Name (WAKG, Zero)
                    WAKG = WAKH /* \_SB_.PC00.RP18.WAKH */
                    If ((RSTH == One))
                    {
                        Name (RSTG, Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                        RSTG [Zero] = RSTP /* \_SB_.PC00.RP18.RSTP */
                        RSTG [One] = RSTA /* \_SB_.PC00.RP18.RSTA */
                    }

                    If ((PWRS == One))
                    {
                        Name (PWRG, Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                        PWRG [Zero] = PWRP /* \_SB_.PC00.RP18.PWRP */
                        PWRG [One] = PWRA /* \_SB_.PC00.RP18.PWRA */
                    }

                    Name (WKEN, Zero)
                    Name (WOFF, Zero)
                    Name (LNRD, Zero)
                    Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                    {
                        If (CondRefOf (S0WS))
                        {
                            Return (S0WS) /* \_SB_.PC00.RP18.S0WS */
                        }

                        ADBG (Concatenate ("_S0W For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (RD3C))
                        {
                            If ((RD3C == 0x02))
                            {
                                ADBG (Concatenate ("_S0W - D3 Cold Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (0x04)
                            }
                            ElseIf ((RD3C == One))
                            {
                                ADBG (Concatenate ("_S0W - D3 Hot For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (0x03)
                            }
                        }

                        ADBG (Concatenate ("_S0W - D0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        Return (Zero)
                    }

                    Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                    {
                        ADBG (Concatenate ("_DSW For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (Arg1)
                        {
                            WKEN = One
                            ADBG (Concatenate ("_DSW Sx Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                        ElseIf ((Arg0 && Arg2))
                        {
                            WKEN = One
                            ADBG (Concatenate ("_DSW D3 Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                        Else
                        {
                            WKEN = Zero
                            ADBG (Concatenate ("_DSW D0 Wake Disable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    Method (PPS0, 0, Serialized)
                    {
                        ADBG (Concatenate ("PPS0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                        ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                    }

                    Method (PPS3, 0, Serialized)
                    {
                        ADBG (Concatenate ("PPS3 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                        ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                    }

                    PowerResource (RAPR, 0x00, 0x0000)
                    {
                        Method (_STA, 0, NotSerialized)  // _STA: Status
                        {
                            ADBG (Concatenate ("PXP _STA Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_STA return 0 as VDID = 0xFFFFFFFF")
                                Return (Zero)
                            }

                            If ((GPRS (0x02) == Zero))
                            {
                                Return (Zero)
                            }

                            If (CondRefOf (HSTA))
                            {
                                Return (HSTA ())
                            }

                            Return (PSTA ())
                        }

                        Method (_ON, 0, NotSerialized)  // _ON_: Power On
                        {
                            ADBG (Concatenate ("PXP _ON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_ON return as VDID = 0xFFFFFFFF")
                            }
                            ElseIf ((GPRS (One) == Zero)){}
                            ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                            {
                                HPON ()
                                L23D ()
                            }
                        }

                        Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                        {
                            ADBG (Concatenate ("PXP _OFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_OFF return as VDID = 0xFFFFFFFF")
                            }
                            ElseIf ((GPRS (Zero) == Zero)){}
                            ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                            {
                                DL23 ()
                                HPOF ()
                            }
                        }
                    }

                    Method (GPPR, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("GPPR Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (WAKP))
                        {
                            If (((WAKP != Zero) && (WKEN == Zero)))
                            {
                                ADBG (Concatenate ("WAKE enable and keep CIO power on for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        If (CondRefOf (PCPB))
                        {
                            If ((PCPB != Zero))
                            {
                                ADBG (Concatenate ("PCIe core power veto bitmask is not Zero now, not allow for core power removal. For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        If (CondRefOf (DVES))
                        {
                            If ((DVES () == Zero))
                            {
                                ADBG (Concatenate ("DG Device core power removal is Denied for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        Return (One)
                    }

                    Method (GPRS, 1, Serialized)
                    {
                        ADBG (Concatenate ("GPRS Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((PGRT == Zero))
                        {
                            Return (Zero)
                        }

                        If (CondRefOf (RD3C))
                        {
                            If ((RD3C != 0x02))
                            {
                                ADBG (Concatenate ("Skiping D3 Flow as D3Cold support is Disable for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                If ((Arg0 != 0x02))
                                {
                                    If (CondRefOf (CEMP))
                                    {
                                        CEMP (One)
                                    }
                                }

                                Return (Zero)
                            }
                        }

                        If (CondRefOf (PRMV))
                        {
                            If ((PRMV == One))
                            {
                                ADBG (Concatenate ("Skiping D3 Flow for Storage Device Mapped under VMD connected to ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        Return (One)
                    }

                    Method (PSTA, 0, NotSerialized)
                    {
                        If ((VDID == 0xFFFFFFFF))
                        {
                            Return (Zero)
                        }

                        If ((PWRS == One))
                        {
                            If ((\_SB.GGOV (PWRP) == PWRA))
                            {
                                Return (One)
                            }
                            Else
                            {
                                Return (Zero)
                            }
                        }

                        If ((RSTH == One))
                        {
                            If ((\_SB.GGOV (RSTP) == !RSTA))
                            {
                                Return (One)
                            }
                            Else
                            {
                                Return (Zero)
                            }
                        }

                        Return (Zero)
                    }

                    Method (HPON, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("PON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (CEMP))
                        {
                            CEMP (One)
                        }

                        If (CondRefOf (WAKG))
                        {
                            If ((WAKG != Zero))
                            {
                                \_SB.SHPO (WAKG, One)
                                \_SB.CAGS (WAKG)
                                ADBG (Concatenate ("WAKG: set GPIO mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                            }
                        }

                        If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                        {
                            \_SB.PSD0 (SLOT)
                        }

                        Local7 = Zero
                        If (CondRefOf (RTOH))
                        {
                            Local7 = RTOH (SLOT)
                        }

                        If ((Local7 == Zero))
                        {
                            If (CondRefOf (PWRG))
                            {
                                If (CondRefOf (WOFF))
                                {
                                    If ((WOFF != Zero))
                                    {
                                        Local0 = ((Timer - WOFF) / 0x2710)
                                        If ((Local0 < PDOD))
                                        {
                                            Sleep ((PDOD - Local0))
                                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Sleep time : ", ToHexString ((PDOD - Local0))))
                                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Local0 time : ", ToHexString (Local0)))
                                        }

                                        WOFF = Zero
                                    }
                                }

                                ADBG (Concatenate ("Rtd3Pcie Generic _ON PDOD time : ", ToHexString (PDOD)))
                                ADBG (Concatenate ("Rtd3Pcie Generic _ON Current time : ", ToHexString (Timer)))
                                \PIN.ON (PWRG)
                                Local0 = Zero
                                If (CondRefOf (\R3D0))
                                {
                                    Local0 = \R3D0 (PRTP, SLOT)
                                }

                                If ((Local0 == Zero))
                                {
                                    Sleep (PEP0)
                                }
                            }

                            If (CondRefOf (SCLK))
                            {
                                SPCO (SCLK, One)
                            }

                            If (CondRefOf (RSTG))
                            {
                                \PIN.OFF (RSTG)
                            }
                        }
                    }

                    Method (HPOF, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("POFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        Local1 = (LNRD / 0x03E8)
                        Sleep (Local1)
                        Local7 = Zero
                        If (CondRefOf (RTFH))
                        {
                            Local7 = RTFH (SLOT)
                        }

                        If ((Local7 == Zero))
                        {
                            If (CondRefOf (RSTG))
                            {
                                \PIN.ON (RSTG)
                            }

                            If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                            {
                                \_SB.PSD3 (SLOT)
                            }

                            If (CondRefOf (SCLK))
                            {
                                SPCO (SCLK, Zero)
                            }

                            If (CondRefOf (PWRG))
                            {
                                If ((GPPR () == One))
                                {
                                    \PIN.OFF (PWRG)
                                }

                                If (CondRefOf (WOFF))
                                {
                                    WOFF = Timer
                                }
                            }
                        }

                        If (CondRefOf (WAKG))
                        {
                            If (((WAKG != Zero) && WKEN))
                            {
                                \_SB.SHPO (WAKG, Zero)
                                ADBG (Concatenate ("WAKG: set ACPI mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                            }
                        }

                        ADBG (Concatenate ("Rtd3Pcie _OFF TOFF time : ", ToHexString (WOFF)))
                        If (CondRefOf (CEMP))
                        {
                            CEMP (Zero)
                        }
                    }

                    Method (_PR0, 0, NotSerialized)  // _PR0: Power Resources for D0
                    {
                        If (CondRefOf (RSTG)){}
                        If (CondRefOf (PWRG)){}
                        If (CondRefOf (WAKG)){}
                        If (CondRefOf (SCLK)){}
                        If (CondRefOf (HPR0))
                        {
                            Return (HPR0 ())
                        }

                        Return (Package (0x01)
                        {
                            RAPR, 
                        })
                    }

                    Method (_PR3, 0, NotSerialized)  // _PR3: Power Resources for D3hot
                    {
                        If (CondRefOf (HPR3))
                        {
                            Return (HPR3 ())
                        }

                        Return (Package (0x01)
                        {
                            RAPR, 
                        })
                    }

                    Method (UPRD, 1, Serialized)
                    {
                        If ((Arg0 <= 0x2710))
                        {
                            LNRD = Arg0
                        }

                        Return (LNRD) /* \_SB_.PC00.RP18.LNRD */
                    }

                    Method (XPEH, 0, NotSerialized)
                    {
                        If (WKEN)
                        {
                            If ((WAKS == One))
                            {
                                \_SB.SHPO (WAKG, One)
                            }

                            Notify (THRP, 0x02) // Device Wake
                        }

                        Return (Zero)
                    }

                    Method (GP18, 0, NotSerialized)
                    {
                        If (\_SB.ISME (WAKG))
                        {
                            XPEH ()
                            \_SB.CAGS (WAKG)
                        }

                        Return (Zero)
                    }
                }

                Scope (\_GPE)
                {
                    Method (XX18, 0, NotSerialized)
                    {
                        \_SB.PC00.RP18.XPEH ()
                    }
                }
            }
        }
    }

    If (CondRefOf (\_SB.PC00.RP19))
    {
        Scope (\_SB.PC00.RP19)
        {
            Field (R3NV, AnyAcc, NoLock, Preserve)
            {
                Offset (0xFC), 
                RD3S,   1, 
                S0WS,   3, 
                RSTH,   1, 
                RSTA,   1, 
                PWRS,   1, 
                PWRA,   1, 
                WAKS,   1, 
                WAKA,   1, 
                CLQS,   1, 
                CLQN,   4, 
                DS4S,   1, 
                RSTP,   32, 
                PWRP,   32, 
                WAKH,   32
            }

            If ((RD3S == One))
            {
                Scope (\_SB.PC00.RP19)
                {
                    Alias (\_SB.PC00.RP19, THRP)
                    If ((CLQS == One))
                    {
                        Name (SCLK, 0xFF)
                        SCLK = CLQN /* \_SB_.PC00.RP19.CLQN */
                    }

                    Name (WAKP, Zero)
                    Name (WAKG, Zero)
                    WAKG = WAKH /* \_SB_.PC00.RP19.WAKH */
                    If ((RSTH == One))
                    {
                        Name (RSTG, Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                        RSTG [Zero] = RSTP /* \_SB_.PC00.RP19.RSTP */
                        RSTG [One] = RSTA /* \_SB_.PC00.RP19.RSTA */
                    }

                    If ((PWRS == One))
                    {
                        Name (PWRG, Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                        PWRG [Zero] = PWRP /* \_SB_.PC00.RP19.PWRP */
                        PWRG [One] = PWRA /* \_SB_.PC00.RP19.PWRA */
                    }

                    Name (WKEN, Zero)
                    Name (WOFF, Zero)
                    Name (LNRD, Zero)
                    Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                    {
                        If (CondRefOf (S0WS))
                        {
                            Return (S0WS) /* \_SB_.PC00.RP19.S0WS */
                        }

                        ADBG (Concatenate ("_S0W For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (RD3C))
                        {
                            If ((RD3C == 0x02))
                            {
                                ADBG (Concatenate ("_S0W - D3 Cold Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (0x04)
                            }
                            ElseIf ((RD3C == One))
                            {
                                ADBG (Concatenate ("_S0W - D3 Hot For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (0x03)
                            }
                        }

                        ADBG (Concatenate ("_S0W - D0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        Return (Zero)
                    }

                    Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                    {
                        ADBG (Concatenate ("_DSW For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (Arg1)
                        {
                            WKEN = One
                            ADBG (Concatenate ("_DSW Sx Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                        ElseIf ((Arg0 && Arg2))
                        {
                            WKEN = One
                            ADBG (Concatenate ("_DSW D3 Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                        Else
                        {
                            WKEN = Zero
                            ADBG (Concatenate ("_DSW D0 Wake Disable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    Method (PPS0, 0, Serialized)
                    {
                        ADBG (Concatenate ("PPS0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                        ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                    }

                    Method (PPS3, 0, Serialized)
                    {
                        ADBG (Concatenate ("PPS3 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                        ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                    }

                    PowerResource (RAPR, 0x00, 0x0000)
                    {
                        Method (_STA, 0, NotSerialized)  // _STA: Status
                        {
                            ADBG (Concatenate ("PXP _STA Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_STA return 0 as VDID = 0xFFFFFFFF")
                                Return (Zero)
                            }

                            If ((GPRS (0x02) == Zero))
                            {
                                Return (Zero)
                            }

                            If (CondRefOf (HSTA))
                            {
                                Return (HSTA ())
                            }

                            Return (PSTA ())
                        }

                        Method (_ON, 0, NotSerialized)  // _ON_: Power On
                        {
                            ADBG (Concatenate ("PXP _ON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_ON return as VDID = 0xFFFFFFFF")
                            }
                            ElseIf ((GPRS (One) == Zero)){}
                            ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                            {
                                HPON ()
                                L23D ()
                            }
                        }

                        Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                        {
                            ADBG (Concatenate ("PXP _OFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_OFF return as VDID = 0xFFFFFFFF")
                            }
                            ElseIf ((GPRS (Zero) == Zero)){}
                            ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                            {
                                DL23 ()
                                HPOF ()
                            }
                        }
                    }

                    Method (GPPR, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("GPPR Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (WAKP))
                        {
                            If (((WAKP != Zero) && (WKEN == Zero)))
                            {
                                ADBG (Concatenate ("WAKE enable and keep CIO power on for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        If (CondRefOf (PCPB))
                        {
                            If ((PCPB != Zero))
                            {
                                ADBG (Concatenate ("PCIe core power veto bitmask is not Zero now, not allow for core power removal. For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        If (CondRefOf (DVES))
                        {
                            If ((DVES () == Zero))
                            {
                                ADBG (Concatenate ("DG Device core power removal is Denied for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        Return (One)
                    }

                    Method (GPRS, 1, Serialized)
                    {
                        ADBG (Concatenate ("GPRS Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((PGRT == Zero))
                        {
                            Return (Zero)
                        }

                        If (CondRefOf (RD3C))
                        {
                            If ((RD3C != 0x02))
                            {
                                ADBG (Concatenate ("Skiping D3 Flow as D3Cold support is Disable for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                If ((Arg0 != 0x02))
                                {
                                    If (CondRefOf (CEMP))
                                    {
                                        CEMP (One)
                                    }
                                }

                                Return (Zero)
                            }
                        }

                        If (CondRefOf (PRMV))
                        {
                            If ((PRMV == One))
                            {
                                ADBG (Concatenate ("Skiping D3 Flow for Storage Device Mapped under VMD connected to ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        Return (One)
                    }

                    Method (PSTA, 0, NotSerialized)
                    {
                        If ((VDID == 0xFFFFFFFF))
                        {
                            Return (Zero)
                        }

                        If ((PWRS == One))
                        {
                            If ((\_SB.GGOV (PWRP) == PWRA))
                            {
                                Return (One)
                            }
                            Else
                            {
                                Return (Zero)
                            }
                        }

                        If ((RSTH == One))
                        {
                            If ((\_SB.GGOV (RSTP) == !RSTA))
                            {
                                Return (One)
                            }
                            Else
                            {
                                Return (Zero)
                            }
                        }

                        Return (Zero)
                    }

                    Method (HPON, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("PON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (CEMP))
                        {
                            CEMP (One)
                        }

                        If (CondRefOf (WAKG))
                        {
                            If ((WAKG != Zero))
                            {
                                \_SB.SHPO (WAKG, One)
                                \_SB.CAGS (WAKG)
                                ADBG (Concatenate ("WAKG: set GPIO mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                            }
                        }

                        If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                        {
                            \_SB.PSD0 (SLOT)
                        }

                        Local7 = Zero
                        If (CondRefOf (RTOH))
                        {
                            Local7 = RTOH (SLOT)
                        }

                        If ((Local7 == Zero))
                        {
                            If (CondRefOf (PWRG))
                            {
                                If (CondRefOf (WOFF))
                                {
                                    If ((WOFF != Zero))
                                    {
                                        Local0 = ((Timer - WOFF) / 0x2710)
                                        If ((Local0 < PDOD))
                                        {
                                            Sleep ((PDOD - Local0))
                                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Sleep time : ", ToHexString ((PDOD - Local0))))
                                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Local0 time : ", ToHexString (Local0)))
                                        }

                                        WOFF = Zero
                                    }
                                }

                                ADBG (Concatenate ("Rtd3Pcie Generic _ON PDOD time : ", ToHexString (PDOD)))
                                ADBG (Concatenate ("Rtd3Pcie Generic _ON Current time : ", ToHexString (Timer)))
                                \PIN.ON (PWRG)
                                Local0 = Zero
                                If (CondRefOf (\R3D0))
                                {
                                    Local0 = \R3D0 (PRTP, SLOT)
                                }

                                If ((Local0 == Zero))
                                {
                                    Sleep (PEP0)
                                }
                            }

                            If (CondRefOf (SCLK))
                            {
                                SPCO (SCLK, One)
                            }

                            If (CondRefOf (RSTG))
                            {
                                \PIN.OFF (RSTG)
                            }
                        }
                    }

                    Method (HPOF, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("POFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        Local1 = (LNRD / 0x03E8)
                        Sleep (Local1)
                        Local7 = Zero
                        If (CondRefOf (RTFH))
                        {
                            Local7 = RTFH (SLOT)
                        }

                        If ((Local7 == Zero))
                        {
                            If (CondRefOf (RSTG))
                            {
                                \PIN.ON (RSTG)
                            }

                            If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                            {
                                \_SB.PSD3 (SLOT)
                            }

                            If (CondRefOf (SCLK))
                            {
                                SPCO (SCLK, Zero)
                            }

                            If (CondRefOf (PWRG))
                            {
                                If ((GPPR () == One))
                                {
                                    \PIN.OFF (PWRG)
                                }

                                If (CondRefOf (WOFF))
                                {
                                    WOFF = Timer
                                }
                            }
                        }

                        If (CondRefOf (WAKG))
                        {
                            If (((WAKG != Zero) && WKEN))
                            {
                                \_SB.SHPO (WAKG, Zero)
                                ADBG (Concatenate ("WAKG: set ACPI mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                            }
                        }

                        ADBG (Concatenate ("Rtd3Pcie _OFF TOFF time : ", ToHexString (WOFF)))
                        If (CondRefOf (CEMP))
                        {
                            CEMP (Zero)
                        }
                    }

                    Method (_PR0, 0, NotSerialized)  // _PR0: Power Resources for D0
                    {
                        If (CondRefOf (RSTG)){}
                        If (CondRefOf (PWRG)){}
                        If (CondRefOf (WAKG)){}
                        If (CondRefOf (SCLK)){}
                        If (CondRefOf (HPR0))
                        {
                            Return (HPR0 ())
                        }

                        Return (Package (0x01)
                        {
                            RAPR, 
                        })
                    }

                    Method (_PR3, 0, NotSerialized)  // _PR3: Power Resources for D3hot
                    {
                        If (CondRefOf (HPR3))
                        {
                            Return (HPR3 ())
                        }

                        Return (Package (0x01)
                        {
                            RAPR, 
                        })
                    }

                    Method (UPRD, 1, Serialized)
                    {
                        If ((Arg0 <= 0x2710))
                        {
                            LNRD = Arg0
                        }

                        Return (LNRD) /* \_SB_.PC00.RP19.LNRD */
                    }

                    Method (XPEH, 0, NotSerialized)
                    {
                        If (WKEN)
                        {
                            If ((WAKS == One))
                            {
                                \_SB.SHPO (WAKG, One)
                            }

                            Notify (THRP, 0x02) // Device Wake
                        }

                        Return (Zero)
                    }

                    Method (GP19, 0, NotSerialized)
                    {
                        If (\_SB.ISME (WAKG))
                        {
                            XPEH ()
                            \_SB.CAGS (WAKG)
                        }

                        Return (Zero)
                    }
                }

                Scope (\_GPE)
                {
                    Method (XX19, 0, NotSerialized)
                    {
                        \_SB.PC00.RP19.XPEH ()
                    }
                }
            }
        }
    }

    If (CondRefOf (\_SB.PC00.RP20))
    {
        Scope (\_SB.PC00.RP20)
        {
            Field (R3NV, AnyAcc, NoLock, Preserve)
            {
                Offset (0x10A), 
                RD3S,   1, 
                S0WS,   3, 
                RSTH,   1, 
                RSTA,   1, 
                PWRS,   1, 
                PWRA,   1, 
                WAKS,   1, 
                WAKA,   1, 
                CLQS,   1, 
                CLQN,   4, 
                DS4S,   1, 
                RSTP,   32, 
                PWRP,   32, 
                WAKH,   32
            }

            If ((RD3S == One))
            {
                Scope (\_SB.PC00.RP20)
                {
                    Alias (\_SB.PC00.RP20, THRP)
                    If ((CLQS == One))
                    {
                        Name (SCLK, 0xFF)
                        SCLK = CLQN /* \_SB_.PC00.RP20.CLQN */
                    }

                    Name (WAKP, Zero)
                    Name (WAKG, Zero)
                    WAKG = WAKH /* \_SB_.PC00.RP20.WAKH */
                    If ((RSTH == One))
                    {
                        Name (RSTG, Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                        RSTG [Zero] = RSTP /* \_SB_.PC00.RP20.RSTP */
                        RSTG [One] = RSTA /* \_SB_.PC00.RP20.RSTA */
                    }

                    If ((PWRS == One))
                    {
                        Name (PWRG, Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                        PWRG [Zero] = PWRP /* \_SB_.PC00.RP20.PWRP */
                        PWRG [One] = PWRA /* \_SB_.PC00.RP20.PWRA */
                    }

                    Name (WKEN, Zero)
                    Name (WOFF, Zero)
                    Name (LNRD, Zero)
                    Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                    {
                        If (CondRefOf (S0WS))
                        {
                            Return (S0WS) /* \_SB_.PC00.RP20.S0WS */
                        }

                        ADBG (Concatenate ("_S0W For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (RD3C))
                        {
                            If ((RD3C == 0x02))
                            {
                                ADBG (Concatenate ("_S0W - D3 Cold Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (0x04)
                            }
                            ElseIf ((RD3C == One))
                            {
                                ADBG (Concatenate ("_S0W - D3 Hot For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (0x03)
                            }
                        }

                        ADBG (Concatenate ("_S0W - D0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        Return (Zero)
                    }

                    Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                    {
                        ADBG (Concatenate ("_DSW For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (Arg1)
                        {
                            WKEN = One
                            ADBG (Concatenate ("_DSW Sx Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                        ElseIf ((Arg0 && Arg2))
                        {
                            WKEN = One
                            ADBG (Concatenate ("_DSW D3 Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                        Else
                        {
                            WKEN = Zero
                            ADBG (Concatenate ("_DSW D0 Wake Disable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    Method (PPS0, 0, Serialized)
                    {
                        ADBG (Concatenate ("PPS0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                        ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                    }

                    Method (PPS3, 0, Serialized)
                    {
                        ADBG (Concatenate ("PPS3 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                        ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                    }

                    PowerResource (RAPR, 0x00, 0x0000)
                    {
                        Method (_STA, 0, NotSerialized)  // _STA: Status
                        {
                            ADBG (Concatenate ("PXP _STA Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_STA return 0 as VDID = 0xFFFFFFFF")
                                Return (Zero)
                            }

                            If ((GPRS (0x02) == Zero))
                            {
                                Return (Zero)
                            }

                            If (CondRefOf (HSTA))
                            {
                                Return (HSTA ())
                            }

                            Return (PSTA ())
                        }

                        Method (_ON, 0, NotSerialized)  // _ON_: Power On
                        {
                            ADBG (Concatenate ("PXP _ON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_ON return as VDID = 0xFFFFFFFF")
                            }
                            ElseIf ((GPRS (One) == Zero)){}
                            ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                            {
                                HPON ()
                                L23D ()
                            }
                        }

                        Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                        {
                            ADBG (Concatenate ("PXP _OFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_OFF return as VDID = 0xFFFFFFFF")
                            }
                            ElseIf ((GPRS (Zero) == Zero)){}
                            ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                            {
                                DL23 ()
                                HPOF ()
                            }
                        }
                    }

                    Method (GPPR, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("GPPR Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (WAKP))
                        {
                            If (((WAKP != Zero) && (WKEN == Zero)))
                            {
                                ADBG (Concatenate ("WAKE enable and keep CIO power on for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        If (CondRefOf (PCPB))
                        {
                            If ((PCPB != Zero))
                            {
                                ADBG (Concatenate ("PCIe core power veto bitmask is not Zero now, not allow for core power removal. For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        If (CondRefOf (DVES))
                        {
                            If ((DVES () == Zero))
                            {
                                ADBG (Concatenate ("DG Device core power removal is Denied for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        Return (One)
                    }

                    Method (GPRS, 1, Serialized)
                    {
                        ADBG (Concatenate ("GPRS Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((PGRT == Zero))
                        {
                            Return (Zero)
                        }

                        If (CondRefOf (RD3C))
                        {
                            If ((RD3C != 0x02))
                            {
                                ADBG (Concatenate ("Skiping D3 Flow as D3Cold support is Disable for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                If ((Arg0 != 0x02))
                                {
                                    If (CondRefOf (CEMP))
                                    {
                                        CEMP (One)
                                    }
                                }

                                Return (Zero)
                            }
                        }

                        If (CondRefOf (PRMV))
                        {
                            If ((PRMV == One))
                            {
                                ADBG (Concatenate ("Skiping D3 Flow for Storage Device Mapped under VMD connected to ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        Return (One)
                    }

                    Method (PSTA, 0, NotSerialized)
                    {
                        If ((VDID == 0xFFFFFFFF))
                        {
                            Return (Zero)
                        }

                        If ((PWRS == One))
                        {
                            If ((\_SB.GGOV (PWRP) == PWRA))
                            {
                                Return (One)
                            }
                            Else
                            {
                                Return (Zero)
                            }
                        }

                        If ((RSTH == One))
                        {
                            If ((\_SB.GGOV (RSTP) == !RSTA))
                            {
                                Return (One)
                            }
                            Else
                            {
                                Return (Zero)
                            }
                        }

                        Return (Zero)
                    }

                    Method (HPON, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("PON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (CEMP))
                        {
                            CEMP (One)
                        }

                        If (CondRefOf (WAKG))
                        {
                            If ((WAKG != Zero))
                            {
                                \_SB.SHPO (WAKG, One)
                                \_SB.CAGS (WAKG)
                                ADBG (Concatenate ("WAKG: set GPIO mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                            }
                        }

                        If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                        {
                            \_SB.PSD0 (SLOT)
                        }

                        Local7 = Zero
                        If (CondRefOf (RTOH))
                        {
                            Local7 = RTOH (SLOT)
                        }

                        If ((Local7 == Zero))
                        {
                            If (CondRefOf (PWRG))
                            {
                                If (CondRefOf (WOFF))
                                {
                                    If ((WOFF != Zero))
                                    {
                                        Local0 = ((Timer - WOFF) / 0x2710)
                                        If ((Local0 < PDOD))
                                        {
                                            Sleep ((PDOD - Local0))
                                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Sleep time : ", ToHexString ((PDOD - Local0))))
                                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Local0 time : ", ToHexString (Local0)))
                                        }

                                        WOFF = Zero
                                    }
                                }

                                ADBG (Concatenate ("Rtd3Pcie Generic _ON PDOD time : ", ToHexString (PDOD)))
                                ADBG (Concatenate ("Rtd3Pcie Generic _ON Current time : ", ToHexString (Timer)))
                                \PIN.ON (PWRG)
                                Local0 = Zero
                                If (CondRefOf (\R3D0))
                                {
                                    Local0 = \R3D0 (PRTP, SLOT)
                                }

                                If ((Local0 == Zero))
                                {
                                    Sleep (PEP0)
                                }
                            }

                            If (CondRefOf (SCLK))
                            {
                                SPCO (SCLK, One)
                            }

                            If (CondRefOf (RSTG))
                            {
                                \PIN.OFF (RSTG)
                            }
                        }
                    }

                    Method (HPOF, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("POFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        Local1 = (LNRD / 0x03E8)
                        Sleep (Local1)
                        Local7 = Zero
                        If (CondRefOf (RTFH))
                        {
                            Local7 = RTFH (SLOT)
                        }

                        If ((Local7 == Zero))
                        {
                            If (CondRefOf (RSTG))
                            {
                                \PIN.ON (RSTG)
                            }

                            If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                            {
                                \_SB.PSD3 (SLOT)
                            }

                            If (CondRefOf (SCLK))
                            {
                                SPCO (SCLK, Zero)
                            }

                            If (CondRefOf (PWRG))
                            {
                                If ((GPPR () == One))
                                {
                                    \PIN.OFF (PWRG)
                                }

                                If (CondRefOf (WOFF))
                                {
                                    WOFF = Timer
                                }
                            }
                        }

                        If (CondRefOf (WAKG))
                        {
                            If (((WAKG != Zero) && WKEN))
                            {
                                \_SB.SHPO (WAKG, Zero)
                                ADBG (Concatenate ("WAKG: set ACPI mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                            }
                        }

                        ADBG (Concatenate ("Rtd3Pcie _OFF TOFF time : ", ToHexString (WOFF)))
                        If (CondRefOf (CEMP))
                        {
                            CEMP (Zero)
                        }
                    }

                    Method (_PR0, 0, NotSerialized)  // _PR0: Power Resources for D0
                    {
                        If (CondRefOf (RSTG)){}
                        If (CondRefOf (PWRG)){}
                        If (CondRefOf (WAKG)){}
                        If (CondRefOf (SCLK)){}
                        If (CondRefOf (HPR0))
                        {
                            Return (HPR0 ())
                        }

                        Return (Package (0x01)
                        {
                            RAPR, 
                        })
                    }

                    Method (_PR3, 0, NotSerialized)  // _PR3: Power Resources for D3hot
                    {
                        If (CondRefOf (HPR3))
                        {
                            Return (HPR3 ())
                        }

                        Return (Package (0x01)
                        {
                            RAPR, 
                        })
                    }

                    Method (UPRD, 1, Serialized)
                    {
                        If ((Arg0 <= 0x2710))
                        {
                            LNRD = Arg0
                        }

                        Return (LNRD) /* \_SB_.PC00.RP20.LNRD */
                    }

                    Method (XPEH, 0, NotSerialized)
                    {
                        If (WKEN)
                        {
                            If ((WAKS == One))
                            {
                                \_SB.SHPO (WAKG, One)
                            }

                            Notify (THRP, 0x02) // Device Wake
                        }

                        Return (Zero)
                    }

                    Method (GP20, 0, NotSerialized)
                    {
                        If (\_SB.ISME (WAKG))
                        {
                            XPEH ()
                            \_SB.CAGS (WAKG)
                        }

                        Return (Zero)
                    }
                }

                Scope (\_GPE)
                {
                    Method (XX20, 0, NotSerialized)
                    {
                        \_SB.PC00.RP20.XPEH ()
                    }
                }
            }
        }
    }

    If (CondRefOf (\_SB.PC00.RP21))
    {
        Scope (\_SB.PC00.RP21)
        {
            Field (R3NV, AnyAcc, NoLock, Preserve)
            {
                Offset (0x118), 
                RD3S,   1, 
                S0WS,   3, 
                RSTH,   1, 
                RSTA,   1, 
                PWRS,   1, 
                PWRA,   1, 
                WAKS,   1, 
                WAKA,   1, 
                CLQS,   1, 
                CLQN,   4, 
                DS4S,   1, 
                RSTP,   32, 
                PWRP,   32, 
                WAKH,   32
            }

            If ((RD3S == One))
            {
                Scope (\_SB.PC00.RP21)
                {
                    Alias (\_SB.PC00.RP21, THRP)
                    If ((CLQS == One))
                    {
                        Name (SCLK, 0xFF)
                        SCLK = CLQN /* \_SB_.PC00.RP21.CLQN */
                    }

                    Name (WAKP, Zero)
                    Name (WAKG, Zero)
                    WAKG = WAKH /* \_SB_.PC00.RP21.WAKH */
                    If ((RSTH == One))
                    {
                        Name (RSTG, Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                        RSTG [Zero] = RSTP /* \_SB_.PC00.RP21.RSTP */
                        RSTG [One] = RSTA /* \_SB_.PC00.RP21.RSTA */
                    }

                    If ((PWRS == One))
                    {
                        Name (PWRG, Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                        PWRG [Zero] = PWRP /* \_SB_.PC00.RP21.PWRP */
                        PWRG [One] = PWRA /* \_SB_.PC00.RP21.PWRA */
                    }

                    Name (WKEN, Zero)
                    Name (WOFF, Zero)
                    Name (LNRD, Zero)
                    Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                    {
                        If (CondRefOf (S0WS))
                        {
                            Return (S0WS) /* \_SB_.PC00.RP21.S0WS */
                        }

                        ADBG (Concatenate ("_S0W For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (RD3C))
                        {
                            If ((RD3C == 0x02))
                            {
                                ADBG (Concatenate ("_S0W - D3 Cold Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (0x04)
                            }
                            ElseIf ((RD3C == One))
                            {
                                ADBG (Concatenate ("_S0W - D3 Hot For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (0x03)
                            }
                        }

                        ADBG (Concatenate ("_S0W - D0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        Return (Zero)
                    }

                    Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                    {
                        ADBG (Concatenate ("_DSW For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (Arg1)
                        {
                            WKEN = One
                            ADBG (Concatenate ("_DSW Sx Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                        ElseIf ((Arg0 && Arg2))
                        {
                            WKEN = One
                            ADBG (Concatenate ("_DSW D3 Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                        Else
                        {
                            WKEN = Zero
                            ADBG (Concatenate ("_DSW D0 Wake Disable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    Method (PPS0, 0, Serialized)
                    {
                        ADBG (Concatenate ("PPS0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                        ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                    }

                    Method (PPS3, 0, Serialized)
                    {
                        ADBG (Concatenate ("PPS3 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                        ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                    }

                    PowerResource (RAPR, 0x00, 0x0000)
                    {
                        Method (_STA, 0, NotSerialized)  // _STA: Status
                        {
                            ADBG (Concatenate ("PXP _STA Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_STA return 0 as VDID = 0xFFFFFFFF")
                                Return (Zero)
                            }

                            If ((GPRS (0x02) == Zero))
                            {
                                Return (Zero)
                            }

                            If (CondRefOf (HSTA))
                            {
                                Return (HSTA ())
                            }

                            Return (PSTA ())
                        }

                        Method (_ON, 0, NotSerialized)  // _ON_: Power On
                        {
                            ADBG (Concatenate ("PXP _ON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_ON return as VDID = 0xFFFFFFFF")
                            }
                            ElseIf ((GPRS (One) == Zero)){}
                            ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                            {
                                HPON ()
                                L23D ()
                            }
                        }

                        Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                        {
                            ADBG (Concatenate ("PXP _OFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_OFF return as VDID = 0xFFFFFFFF")
                            }
                            ElseIf ((GPRS (Zero) == Zero)){}
                            ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                            {
                                DL23 ()
                                HPOF ()
                            }
                        }
                    }

                    Method (GPPR, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("GPPR Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (WAKP))
                        {
                            If (((WAKP != Zero) && (WKEN == Zero)))
                            {
                                ADBG (Concatenate ("WAKE enable and keep CIO power on for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        If (CondRefOf (PCPB))
                        {
                            If ((PCPB != Zero))
                            {
                                ADBG (Concatenate ("PCIe core power veto bitmask is not Zero now, not allow for core power removal. For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        If (CondRefOf (DVES))
                        {
                            If ((DVES () == Zero))
                            {
                                ADBG (Concatenate ("DG Device core power removal is Denied for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        Return (One)
                    }

                    Method (GPRS, 1, Serialized)
                    {
                        ADBG (Concatenate ("GPRS Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((PGRT == Zero))
                        {
                            Return (Zero)
                        }

                        If (CondRefOf (RD3C))
                        {
                            If ((RD3C != 0x02))
                            {
                                ADBG (Concatenate ("Skiping D3 Flow as D3Cold support is Disable for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                If ((Arg0 != 0x02))
                                {
                                    If (CondRefOf (CEMP))
                                    {
                                        CEMP (One)
                                    }
                                }

                                Return (Zero)
                            }
                        }

                        If (CondRefOf (PRMV))
                        {
                            If ((PRMV == One))
                            {
                                ADBG (Concatenate ("Skiping D3 Flow for Storage Device Mapped under VMD connected to ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        Return (One)
                    }

                    Method (PSTA, 0, NotSerialized)
                    {
                        If ((VDID == 0xFFFFFFFF))
                        {
                            Return (Zero)
                        }

                        If ((PWRS == One))
                        {
                            If ((\_SB.GGOV (PWRP) == PWRA))
                            {
                                Return (One)
                            }
                            Else
                            {
                                Return (Zero)
                            }
                        }

                        If ((RSTH == One))
                        {
                            If ((\_SB.GGOV (RSTP) == !RSTA))
                            {
                                Return (One)
                            }
                            Else
                            {
                                Return (Zero)
                            }
                        }

                        Return (Zero)
                    }

                    Method (HPON, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("PON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (CEMP))
                        {
                            CEMP (One)
                        }

                        If (CondRefOf (WAKG))
                        {
                            If ((WAKG != Zero))
                            {
                                \_SB.SHPO (WAKG, One)
                                \_SB.CAGS (WAKG)
                                ADBG (Concatenate ("WAKG: set GPIO mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                            }
                        }

                        If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                        {
                            \_SB.PSD0 (SLOT)
                        }

                        Local7 = Zero
                        If (CondRefOf (RTOH))
                        {
                            Local7 = RTOH (SLOT)
                        }

                        If ((Local7 == Zero))
                        {
                            If (CondRefOf (PWRG))
                            {
                                If (CondRefOf (WOFF))
                                {
                                    If ((WOFF != Zero))
                                    {
                                        Local0 = ((Timer - WOFF) / 0x2710)
                                        If ((Local0 < PDOD))
                                        {
                                            Sleep ((PDOD - Local0))
                                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Sleep time : ", ToHexString ((PDOD - Local0))))
                                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Local0 time : ", ToHexString (Local0)))
                                        }

                                        WOFF = Zero
                                    }
                                }

                                ADBG (Concatenate ("Rtd3Pcie Generic _ON PDOD time : ", ToHexString (PDOD)))
                                ADBG (Concatenate ("Rtd3Pcie Generic _ON Current time : ", ToHexString (Timer)))
                                \PIN.ON (PWRG)
                                Local0 = Zero
                                If (CondRefOf (\R3D0))
                                {
                                    Local0 = \R3D0 (PRTP, SLOT)
                                }

                                If ((Local0 == Zero))
                                {
                                    Sleep (PEP0)
                                }
                            }

                            If (CondRefOf (SCLK))
                            {
                                SPCO (SCLK, One)
                            }

                            If (CondRefOf (RSTG))
                            {
                                \PIN.OFF (RSTG)
                            }
                        }
                    }

                    Method (HPOF, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("POFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        Local1 = (LNRD / 0x03E8)
                        Sleep (Local1)
                        Local7 = Zero
                        If (CondRefOf (RTFH))
                        {
                            Local7 = RTFH (SLOT)
                        }

                        If ((Local7 == Zero))
                        {
                            If (CondRefOf (RSTG))
                            {
                                \PIN.ON (RSTG)
                            }

                            If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                            {
                                \_SB.PSD3 (SLOT)
                            }

                            If (CondRefOf (SCLK))
                            {
                                SPCO (SCLK, Zero)
                            }

                            If (CondRefOf (PWRG))
                            {
                                If ((GPPR () == One))
                                {
                                    \PIN.OFF (PWRG)
                                }

                                If (CondRefOf (WOFF))
                                {
                                    WOFF = Timer
                                }
                            }
                        }

                        If (CondRefOf (WAKG))
                        {
                            If (((WAKG != Zero) && WKEN))
                            {
                                \_SB.SHPO (WAKG, Zero)
                                ADBG (Concatenate ("WAKG: set ACPI mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                            }
                        }

                        ADBG (Concatenate ("Rtd3Pcie _OFF TOFF time : ", ToHexString (WOFF)))
                        If (CondRefOf (CEMP))
                        {
                            CEMP (Zero)
                        }
                    }

                    Method (_PR0, 0, NotSerialized)  // _PR0: Power Resources for D0
                    {
                        If (CondRefOf (RSTG)){}
                        If (CondRefOf (PWRG)){}
                        If (CondRefOf (WAKG)){}
                        If (CondRefOf (SCLK)){}
                        If (CondRefOf (HPR0))
                        {
                            Return (HPR0 ())
                        }

                        Return (Package (0x01)
                        {
                            RAPR, 
                        })
                    }

                    Method (_PR3, 0, NotSerialized)  // _PR3: Power Resources for D3hot
                    {
                        If (CondRefOf (HPR3))
                        {
                            Return (HPR3 ())
                        }

                        Return (Package (0x01)
                        {
                            RAPR, 
                        })
                    }

                    Method (UPRD, 1, Serialized)
                    {
                        If ((Arg0 <= 0x2710))
                        {
                            LNRD = Arg0
                        }

                        Return (LNRD) /* \_SB_.PC00.RP21.LNRD */
                    }

                    Method (XPEH, 0, NotSerialized)
                    {
                        If (WKEN)
                        {
                            If ((WAKS == One))
                            {
                                \_SB.SHPO (WAKG, One)
                            }

                            Notify (THRP, 0x02) // Device Wake
                        }

                        Return (Zero)
                    }

                    Method (GP21, 0, NotSerialized)
                    {
                        If (\_SB.ISME (WAKG))
                        {
                            XPEH ()
                            \_SB.CAGS (WAKG)
                        }

                        Return (Zero)
                    }
                }

                Scope (\_GPE)
                {
                    Method (XX21, 0, NotSerialized)
                    {
                        \_SB.PC00.RP21.XPEH ()
                    }
                }
            }
        }
    }

    If (CondRefOf (\_SB.PC00.RP22))
    {
        Scope (\_SB.PC00.RP22)
        {
            Field (R3NV, AnyAcc, NoLock, Preserve)
            {
                Offset (0x126), 
                RD3S,   1, 
                S0WS,   3, 
                RSTH,   1, 
                RSTA,   1, 
                PWRS,   1, 
                PWRA,   1, 
                WAKS,   1, 
                WAKA,   1, 
                CLQS,   1, 
                CLQN,   4, 
                DS4S,   1, 
                RSTP,   32, 
                PWRP,   32, 
                WAKH,   32
            }

            If ((RD3S == One))
            {
                Scope (\_SB.PC00.RP22)
                {
                    Alias (\_SB.PC00.RP22, THRP)
                    If ((CLQS == One))
                    {
                        Name (SCLK, 0xFF)
                        SCLK = CLQN /* \_SB_.PC00.RP22.CLQN */
                    }

                    Name (WAKP, Zero)
                    Name (WAKG, Zero)
                    WAKG = WAKH /* \_SB_.PC00.RP22.WAKH */
                    If ((RSTH == One))
                    {
                        Name (RSTG, Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                        RSTG [Zero] = RSTP /* \_SB_.PC00.RP22.RSTP */
                        RSTG [One] = RSTA /* \_SB_.PC00.RP22.RSTA */
                    }

                    If ((PWRS == One))
                    {
                        Name (PWRG, Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                        PWRG [Zero] = PWRP /* \_SB_.PC00.RP22.PWRP */
                        PWRG [One] = PWRA /* \_SB_.PC00.RP22.PWRA */
                    }

                    Name (WKEN, Zero)
                    Name (WOFF, Zero)
                    Name (LNRD, Zero)
                    Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                    {
                        If (CondRefOf (S0WS))
                        {
                            Return (S0WS) /* \_SB_.PC00.RP22.S0WS */
                        }

                        ADBG (Concatenate ("_S0W For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (RD3C))
                        {
                            If ((RD3C == 0x02))
                            {
                                ADBG (Concatenate ("_S0W - D3 Cold Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (0x04)
                            }
                            ElseIf ((RD3C == One))
                            {
                                ADBG (Concatenate ("_S0W - D3 Hot For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (0x03)
                            }
                        }

                        ADBG (Concatenate ("_S0W - D0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        Return (Zero)
                    }

                    Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                    {
                        ADBG (Concatenate ("_DSW For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (Arg1)
                        {
                            WKEN = One
                            ADBG (Concatenate ("_DSW Sx Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                        ElseIf ((Arg0 && Arg2))
                        {
                            WKEN = One
                            ADBG (Concatenate ("_DSW D3 Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                        Else
                        {
                            WKEN = Zero
                            ADBG (Concatenate ("_DSW D0 Wake Disable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    Method (PPS0, 0, Serialized)
                    {
                        ADBG (Concatenate ("PPS0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                        ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                    }

                    Method (PPS3, 0, Serialized)
                    {
                        ADBG (Concatenate ("PPS3 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                        ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                    }

                    PowerResource (RAPR, 0x00, 0x0000)
                    {
                        Method (_STA, 0, NotSerialized)  // _STA: Status
                        {
                            ADBG (Concatenate ("PXP _STA Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_STA return 0 as VDID = 0xFFFFFFFF")
                                Return (Zero)
                            }

                            If ((GPRS (0x02) == Zero))
                            {
                                Return (Zero)
                            }

                            If (CondRefOf (HSTA))
                            {
                                Return (HSTA ())
                            }

                            Return (PSTA ())
                        }

                        Method (_ON, 0, NotSerialized)  // _ON_: Power On
                        {
                            ADBG (Concatenate ("PXP _ON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_ON return as VDID = 0xFFFFFFFF")
                            }
                            ElseIf ((GPRS (One) == Zero)){}
                            ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                            {
                                HPON ()
                                L23D ()
                            }
                        }

                        Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                        {
                            ADBG (Concatenate ("PXP _OFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_OFF return as VDID = 0xFFFFFFFF")
                            }
                            ElseIf ((GPRS (Zero) == Zero)){}
                            ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                            {
                                DL23 ()
                                HPOF ()
                            }
                        }
                    }

                    Method (GPPR, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("GPPR Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (WAKP))
                        {
                            If (((WAKP != Zero) && (WKEN == Zero)))
                            {
                                ADBG (Concatenate ("WAKE enable and keep CIO power on for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        If (CondRefOf (PCPB))
                        {
                            If ((PCPB != Zero))
                            {
                                ADBG (Concatenate ("PCIe core power veto bitmask is not Zero now, not allow for core power removal. For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        If (CondRefOf (DVES))
                        {
                            If ((DVES () == Zero))
                            {
                                ADBG (Concatenate ("DG Device core power removal is Denied for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        Return (One)
                    }

                    Method (GPRS, 1, Serialized)
                    {
                        ADBG (Concatenate ("GPRS Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((PGRT == Zero))
                        {
                            Return (Zero)
                        }

                        If (CondRefOf (RD3C))
                        {
                            If ((RD3C != 0x02))
                            {
                                ADBG (Concatenate ("Skiping D3 Flow as D3Cold support is Disable for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                If ((Arg0 != 0x02))
                                {
                                    If (CondRefOf (CEMP))
                                    {
                                        CEMP (One)
                                    }
                                }

                                Return (Zero)
                            }
                        }

                        If (CondRefOf (PRMV))
                        {
                            If ((PRMV == One))
                            {
                                ADBG (Concatenate ("Skiping D3 Flow for Storage Device Mapped under VMD connected to ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        Return (One)
                    }

                    Method (PSTA, 0, NotSerialized)
                    {
                        If ((VDID == 0xFFFFFFFF))
                        {
                            Return (Zero)
                        }

                        If ((PWRS == One))
                        {
                            If ((\_SB.GGOV (PWRP) == PWRA))
                            {
                                Return (One)
                            }
                            Else
                            {
                                Return (Zero)
                            }
                        }

                        If ((RSTH == One))
                        {
                            If ((\_SB.GGOV (RSTP) == !RSTA))
                            {
                                Return (One)
                            }
                            Else
                            {
                                Return (Zero)
                            }
                        }

                        Return (Zero)
                    }

                    Method (HPON, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("PON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (CEMP))
                        {
                            CEMP (One)
                        }

                        If (CondRefOf (WAKG))
                        {
                            If ((WAKG != Zero))
                            {
                                \_SB.SHPO (WAKG, One)
                                \_SB.CAGS (WAKG)
                                ADBG (Concatenate ("WAKG: set GPIO mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                            }
                        }

                        If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                        {
                            \_SB.PSD0 (SLOT)
                        }

                        Local7 = Zero
                        If (CondRefOf (RTOH))
                        {
                            Local7 = RTOH (SLOT)
                        }

                        If ((Local7 == Zero))
                        {
                            If (CondRefOf (PWRG))
                            {
                                If (CondRefOf (WOFF))
                                {
                                    If ((WOFF != Zero))
                                    {
                                        Local0 = ((Timer - WOFF) / 0x2710)
                                        If ((Local0 < PDOD))
                                        {
                                            Sleep ((PDOD - Local0))
                                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Sleep time : ", ToHexString ((PDOD - Local0))))
                                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Local0 time : ", ToHexString (Local0)))
                                        }

                                        WOFF = Zero
                                    }
                                }

                                ADBG (Concatenate ("Rtd3Pcie Generic _ON PDOD time : ", ToHexString (PDOD)))
                                ADBG (Concatenate ("Rtd3Pcie Generic _ON Current time : ", ToHexString (Timer)))
                                \PIN.ON (PWRG)
                                Local0 = Zero
                                If (CondRefOf (\R3D0))
                                {
                                    Local0 = \R3D0 (PRTP, SLOT)
                                }

                                If ((Local0 == Zero))
                                {
                                    Sleep (PEP0)
                                }
                            }

                            If (CondRefOf (SCLK))
                            {
                                SPCO (SCLK, One)
                            }

                            If (CondRefOf (RSTG))
                            {
                                \PIN.OFF (RSTG)
                            }
                        }
                    }

                    Method (HPOF, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("POFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        Local1 = (LNRD / 0x03E8)
                        Sleep (Local1)
                        Local7 = Zero
                        If (CondRefOf (RTFH))
                        {
                            Local7 = RTFH (SLOT)
                        }

                        If ((Local7 == Zero))
                        {
                            If (CondRefOf (RSTG))
                            {
                                \PIN.ON (RSTG)
                            }

                            If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                            {
                                \_SB.PSD3 (SLOT)
                            }

                            If (CondRefOf (SCLK))
                            {
                                SPCO (SCLK, Zero)
                            }

                            If (CondRefOf (PWRG))
                            {
                                If ((GPPR () == One))
                                {
                                    \PIN.OFF (PWRG)
                                }

                                If (CondRefOf (WOFF))
                                {
                                    WOFF = Timer
                                }
                            }
                        }

                        If (CondRefOf (WAKG))
                        {
                            If (((WAKG != Zero) && WKEN))
                            {
                                \_SB.SHPO (WAKG, Zero)
                                ADBG (Concatenate ("WAKG: set ACPI mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                            }
                        }

                        ADBG (Concatenate ("Rtd3Pcie _OFF TOFF time : ", ToHexString (WOFF)))
                        If (CondRefOf (CEMP))
                        {
                            CEMP (Zero)
                        }
                    }

                    Method (_PR0, 0, NotSerialized)  // _PR0: Power Resources for D0
                    {
                        If (CondRefOf (RSTG)){}
                        If (CondRefOf (PWRG)){}
                        If (CondRefOf (WAKG)){}
                        If (CondRefOf (SCLK)){}
                        If (CondRefOf (HPR0))
                        {
                            Return (HPR0 ())
                        }

                        Return (Package (0x01)
                        {
                            RAPR, 
                        })
                    }

                    Method (_PR3, 0, NotSerialized)  // _PR3: Power Resources for D3hot
                    {
                        If (CondRefOf (HPR3))
                        {
                            Return (HPR3 ())
                        }

                        Return (Package (0x01)
                        {
                            RAPR, 
                        })
                    }

                    Method (UPRD, 1, Serialized)
                    {
                        If ((Arg0 <= 0x2710))
                        {
                            LNRD = Arg0
                        }

                        Return (LNRD) /* \_SB_.PC00.RP22.LNRD */
                    }

                    Method (XPEH, 0, NotSerialized)
                    {
                        If (WKEN)
                        {
                            If ((WAKS == One))
                            {
                                \_SB.SHPO (WAKG, One)
                            }

                            Notify (THRP, 0x02) // Device Wake
                        }

                        Return (Zero)
                    }

                    Method (GP22, 0, NotSerialized)
                    {
                        If (\_SB.ISME (WAKG))
                        {
                            XPEH ()
                            \_SB.CAGS (WAKG)
                        }

                        Return (Zero)
                    }
                }

                Scope (\_GPE)
                {
                    Method (XX22, 0, NotSerialized)
                    {
                        \_SB.PC00.RP22.XPEH ()
                    }
                }
            }
        }
    }

    If (CondRefOf (\_SB.PC00.RP23))
    {
        Scope (\_SB.PC00.RP23)
        {
            Field (R3NV, AnyAcc, NoLock, Preserve)
            {
                Offset (0x134), 
                RD3S,   1, 
                S0WS,   3, 
                RSTH,   1, 
                RSTA,   1, 
                PWRS,   1, 
                PWRA,   1, 
                WAKS,   1, 
                WAKA,   1, 
                CLQS,   1, 
                CLQN,   4, 
                DS4S,   1, 
                RSTP,   32, 
                PWRP,   32, 
                WAKH,   32
            }

            If ((RD3S == One))
            {
                Scope (\_SB.PC00.RP23)
                {
                    Alias (\_SB.PC00.RP23, THRP)
                    If ((CLQS == One))
                    {
                        Name (SCLK, 0xFF)
                        SCLK = CLQN /* \_SB_.PC00.RP23.CLQN */
                    }

                    Name (WAKP, Zero)
                    Name (WAKG, Zero)
                    WAKG = WAKH /* \_SB_.PC00.RP23.WAKH */
                    If ((RSTH == One))
                    {
                        Name (RSTG, Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                        RSTG [Zero] = RSTP /* \_SB_.PC00.RP23.RSTP */
                        RSTG [One] = RSTA /* \_SB_.PC00.RP23.RSTA */
                    }

                    If ((PWRS == One))
                    {
                        Name (PWRG, Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                        PWRG [Zero] = PWRP /* \_SB_.PC00.RP23.PWRP */
                        PWRG [One] = PWRA /* \_SB_.PC00.RP23.PWRA */
                    }

                    Name (WKEN, Zero)
                    Name (WOFF, Zero)
                    Name (LNRD, Zero)
                    Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                    {
                        If (CondRefOf (S0WS))
                        {
                            Return (S0WS) /* \_SB_.PC00.RP23.S0WS */
                        }

                        ADBG (Concatenate ("_S0W For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (RD3C))
                        {
                            If ((RD3C == 0x02))
                            {
                                ADBG (Concatenate ("_S0W - D3 Cold Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (0x04)
                            }
                            ElseIf ((RD3C == One))
                            {
                                ADBG (Concatenate ("_S0W - D3 Hot For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (0x03)
                            }
                        }

                        ADBG (Concatenate ("_S0W - D0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        Return (Zero)
                    }

                    Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                    {
                        ADBG (Concatenate ("_DSW For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (Arg1)
                        {
                            WKEN = One
                            ADBG (Concatenate ("_DSW Sx Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                        ElseIf ((Arg0 && Arg2))
                        {
                            WKEN = One
                            ADBG (Concatenate ("_DSW D3 Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                        Else
                        {
                            WKEN = Zero
                            ADBG (Concatenate ("_DSW D0 Wake Disable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    Method (PPS0, 0, Serialized)
                    {
                        ADBG (Concatenate ("PPS0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                        ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                    }

                    Method (PPS3, 0, Serialized)
                    {
                        ADBG (Concatenate ("PPS3 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                        ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                    }

                    PowerResource (RAPR, 0x00, 0x0000)
                    {
                        Method (_STA, 0, NotSerialized)  // _STA: Status
                        {
                            ADBG (Concatenate ("PXP _STA Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_STA return 0 as VDID = 0xFFFFFFFF")
                                Return (Zero)
                            }

                            If ((GPRS (0x02) == Zero))
                            {
                                Return (Zero)
                            }

                            If (CondRefOf (HSTA))
                            {
                                Return (HSTA ())
                            }

                            Return (PSTA ())
                        }

                        Method (_ON, 0, NotSerialized)  // _ON_: Power On
                        {
                            ADBG (Concatenate ("PXP _ON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_ON return as VDID = 0xFFFFFFFF")
                            }
                            ElseIf ((GPRS (One) == Zero)){}
                            ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                            {
                                HPON ()
                                L23D ()
                            }
                        }

                        Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                        {
                            ADBG (Concatenate ("PXP _OFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_OFF return as VDID = 0xFFFFFFFF")
                            }
                            ElseIf ((GPRS (Zero) == Zero)){}
                            ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                            {
                                DL23 ()
                                HPOF ()
                            }
                        }
                    }

                    Method (GPPR, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("GPPR Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (WAKP))
                        {
                            If (((WAKP != Zero) && (WKEN == Zero)))
                            {
                                ADBG (Concatenate ("WAKE enable and keep CIO power on for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        If (CondRefOf (PCPB))
                        {
                            If ((PCPB != Zero))
                            {
                                ADBG (Concatenate ("PCIe core power veto bitmask is not Zero now, not allow for core power removal. For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        If (CondRefOf (DVES))
                        {
                            If ((DVES () == Zero))
                            {
                                ADBG (Concatenate ("DG Device core power removal is Denied for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        Return (One)
                    }

                    Method (GPRS, 1, Serialized)
                    {
                        ADBG (Concatenate ("GPRS Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((PGRT == Zero))
                        {
                            Return (Zero)
                        }

                        If (CondRefOf (RD3C))
                        {
                            If ((RD3C != 0x02))
                            {
                                ADBG (Concatenate ("Skiping D3 Flow as D3Cold support is Disable for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                If ((Arg0 != 0x02))
                                {
                                    If (CondRefOf (CEMP))
                                    {
                                        CEMP (One)
                                    }
                                }

                                Return (Zero)
                            }
                        }

                        If (CondRefOf (PRMV))
                        {
                            If ((PRMV == One))
                            {
                                ADBG (Concatenate ("Skiping D3 Flow for Storage Device Mapped under VMD connected to ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        Return (One)
                    }

                    Method (PSTA, 0, NotSerialized)
                    {
                        If ((VDID == 0xFFFFFFFF))
                        {
                            Return (Zero)
                        }

                        If ((PWRS == One))
                        {
                            If ((\_SB.GGOV (PWRP) == PWRA))
                            {
                                Return (One)
                            }
                            Else
                            {
                                Return (Zero)
                            }
                        }

                        If ((RSTH == One))
                        {
                            If ((\_SB.GGOV (RSTP) == !RSTA))
                            {
                                Return (One)
                            }
                            Else
                            {
                                Return (Zero)
                            }
                        }

                        Return (Zero)
                    }

                    Method (HPON, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("PON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (CEMP))
                        {
                            CEMP (One)
                        }

                        If (CondRefOf (WAKG))
                        {
                            If ((WAKG != Zero))
                            {
                                \_SB.SHPO (WAKG, One)
                                \_SB.CAGS (WAKG)
                                ADBG (Concatenate ("WAKG: set GPIO mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                            }
                        }

                        If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                        {
                            \_SB.PSD0 (SLOT)
                        }

                        Local7 = Zero
                        If (CondRefOf (RTOH))
                        {
                            Local7 = RTOH (SLOT)
                        }

                        If ((Local7 == Zero))
                        {
                            If (CondRefOf (PWRG))
                            {
                                If (CondRefOf (WOFF))
                                {
                                    If ((WOFF != Zero))
                                    {
                                        Local0 = ((Timer - WOFF) / 0x2710)
                                        If ((Local0 < PDOD))
                                        {
                                            Sleep ((PDOD - Local0))
                                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Sleep time : ", ToHexString ((PDOD - Local0))))
                                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Local0 time : ", ToHexString (Local0)))
                                        }

                                        WOFF = Zero
                                    }
                                }

                                ADBG (Concatenate ("Rtd3Pcie Generic _ON PDOD time : ", ToHexString (PDOD)))
                                ADBG (Concatenate ("Rtd3Pcie Generic _ON Current time : ", ToHexString (Timer)))
                                \PIN.ON (PWRG)
                                Local0 = Zero
                                If (CondRefOf (\R3D0))
                                {
                                    Local0 = \R3D0 (PRTP, SLOT)
                                }

                                If ((Local0 == Zero))
                                {
                                    Sleep (PEP0)
                                }
                            }

                            If (CondRefOf (SCLK))
                            {
                                SPCO (SCLK, One)
                            }

                            If (CondRefOf (RSTG))
                            {
                                \PIN.OFF (RSTG)
                            }
                        }
                    }

                    Method (HPOF, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("POFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        Local1 = (LNRD / 0x03E8)
                        Sleep (Local1)
                        Local7 = Zero
                        If (CondRefOf (RTFH))
                        {
                            Local7 = RTFH (SLOT)
                        }

                        If ((Local7 == Zero))
                        {
                            If (CondRefOf (RSTG))
                            {
                                \PIN.ON (RSTG)
                            }

                            If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                            {
                                \_SB.PSD3 (SLOT)
                            }

                            If (CondRefOf (SCLK))
                            {
                                SPCO (SCLK, Zero)
                            }

                            If (CondRefOf (PWRG))
                            {
                                If ((GPPR () == One))
                                {
                                    \PIN.OFF (PWRG)
                                }

                                If (CondRefOf (WOFF))
                                {
                                    WOFF = Timer
                                }
                            }
                        }

                        If (CondRefOf (WAKG))
                        {
                            If (((WAKG != Zero) && WKEN))
                            {
                                \_SB.SHPO (WAKG, Zero)
                                ADBG (Concatenate ("WAKG: set ACPI mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                            }
                        }

                        ADBG (Concatenate ("Rtd3Pcie _OFF TOFF time : ", ToHexString (WOFF)))
                        If (CondRefOf (CEMP))
                        {
                            CEMP (Zero)
                        }
                    }

                    Method (_PR0, 0, NotSerialized)  // _PR0: Power Resources for D0
                    {
                        If (CondRefOf (RSTG)){}
                        If (CondRefOf (PWRG)){}
                        If (CondRefOf (WAKG)){}
                        If (CondRefOf (SCLK)){}
                        If (CondRefOf (HPR0))
                        {
                            Return (HPR0 ())
                        }

                        Return (Package (0x01)
                        {
                            RAPR, 
                        })
                    }

                    Method (_PR3, 0, NotSerialized)  // _PR3: Power Resources for D3hot
                    {
                        If (CondRefOf (HPR3))
                        {
                            Return (HPR3 ())
                        }

                        Return (Package (0x01)
                        {
                            RAPR, 
                        })
                    }

                    Method (UPRD, 1, Serialized)
                    {
                        If ((Arg0 <= 0x2710))
                        {
                            LNRD = Arg0
                        }

                        Return (LNRD) /* \_SB_.PC00.RP23.LNRD */
                    }

                    Method (XPEH, 0, NotSerialized)
                    {
                        If (WKEN)
                        {
                            If ((WAKS == One))
                            {
                                \_SB.SHPO (WAKG, One)
                            }

                            Notify (THRP, 0x02) // Device Wake
                        }

                        Return (Zero)
                    }

                    Method (GP23, 0, NotSerialized)
                    {
                        If (\_SB.ISME (WAKG))
                        {
                            XPEH ()
                            \_SB.CAGS (WAKG)
                        }

                        Return (Zero)
                    }
                }

                Scope (\_GPE)
                {
                    Method (XX23, 0, NotSerialized)
                    {
                        \_SB.PC00.RP23.XPEH ()
                    }
                }
            }
        }
    }

    If (CondRefOf (\_SB.PC00.RP24))
    {
        Scope (\_SB.PC00.RP24)
        {
            Field (R3NV, AnyAcc, NoLock, Preserve)
            {
                Offset (0x142), 
                RD3S,   1, 
                S0WS,   3, 
                RSTH,   1, 
                RSTA,   1, 
                PWRS,   1, 
                PWRA,   1, 
                WAKS,   1, 
                WAKA,   1, 
                CLQS,   1, 
                CLQN,   4, 
                DS4S,   1, 
                RSTP,   32, 
                PWRP,   32, 
                WAKH,   32
            }

            If ((RD3S == One))
            {
                Scope (\_SB.PC00.RP24)
                {
                    Alias (\_SB.PC00.RP24, THRP)
                    If ((CLQS == One))
                    {
                        Name (SCLK, 0xFF)
                        SCLK = CLQN /* \_SB_.PC00.RP24.CLQN */
                    }

                    Name (WAKP, Zero)
                    Name (WAKG, Zero)
                    WAKG = WAKH /* \_SB_.PC00.RP24.WAKH */
                    If ((RSTH == One))
                    {
                        Name (RSTG, Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                        RSTG [Zero] = RSTP /* \_SB_.PC00.RP24.RSTP */
                        RSTG [One] = RSTA /* \_SB_.PC00.RP24.RSTA */
                    }

                    If ((PWRS == One))
                    {
                        Name (PWRG, Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                        PWRG [Zero] = PWRP /* \_SB_.PC00.RP24.PWRP */
                        PWRG [One] = PWRA /* \_SB_.PC00.RP24.PWRA */
                    }

                    Name (WKEN, Zero)
                    Name (WOFF, Zero)
                    Name (LNRD, Zero)
                    Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                    {
                        If (CondRefOf (S0WS))
                        {
                            Return (S0WS) /* \_SB_.PC00.RP24.S0WS */
                        }

                        ADBG (Concatenate ("_S0W For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (RD3C))
                        {
                            If ((RD3C == 0x02))
                            {
                                ADBG (Concatenate ("_S0W - D3 Cold Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (0x04)
                            }
                            ElseIf ((RD3C == One))
                            {
                                ADBG (Concatenate ("_S0W - D3 Hot For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (0x03)
                            }
                        }

                        ADBG (Concatenate ("_S0W - D0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        Return (Zero)
                    }

                    Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                    {
                        ADBG (Concatenate ("_DSW For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (Arg1)
                        {
                            WKEN = One
                            ADBG (Concatenate ("_DSW Sx Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                        ElseIf ((Arg0 && Arg2))
                        {
                            WKEN = One
                            ADBG (Concatenate ("_DSW D3 Wake Enable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                        Else
                        {
                            WKEN = Zero
                            ADBG (Concatenate ("_DSW D0 Wake Disable For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                        }
                    }

                    Method (PPS0, 0, Serialized)
                    {
                        ADBG (Concatenate ("PPS0 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                        ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                    }

                    Method (PPS3, 0, Serialized)
                    {
                        ADBG (Concatenate ("PPS3 For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        ADBG (Concatenate ("VDID - ", ToHexString (VDID)))
                        ADBG (Concatenate ("Power Stat: ", ToHexString (D3HT)))
                    }

                    PowerResource (RAPR, 0x00, 0x0000)
                    {
                        Method (_STA, 0, NotSerialized)  // _STA: Status
                        {
                            ADBG (Concatenate ("PXP _STA Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_STA return 0 as VDID = 0xFFFFFFFF")
                                Return (Zero)
                            }

                            If ((GPRS (0x02) == Zero))
                            {
                                Return (Zero)
                            }

                            If (CondRefOf (HSTA))
                            {
                                Return (HSTA ())
                            }

                            Return (PSTA ())
                        }

                        Method (_ON, 0, NotSerialized)  // _ON_: Power On
                        {
                            ADBG (Concatenate ("PXP _ON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_ON return as VDID = 0xFFFFFFFF")
                            }
                            ElseIf ((GPRS (One) == Zero)){}
                            ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                            {
                                HPON ()
                                L23D ()
                            }
                        }

                        Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                        {
                            ADBG (Concatenate ("PXP _OFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                Concatenate (" Index:", ToHexString (SLOT))))))
                            If ((VDID == 0xFFFFFFFF))
                            {
                                ADBG ("_OFF return as VDID = 0xFFFFFFFF")
                            }
                            ElseIf ((GPRS (Zero) == Zero)){}
                            ElseIf (~(CondRefOf (HPR0) | CondRefOf (HPR3)))
                            {
                                DL23 ()
                                HPOF ()
                            }
                        }
                    }

                    Method (GPPR, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("GPPR Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (WAKP))
                        {
                            If (((WAKP != Zero) && (WKEN == Zero)))
                            {
                                ADBG (Concatenate ("WAKE enable and keep CIO power on for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        If (CondRefOf (PCPB))
                        {
                            If ((PCPB != Zero))
                            {
                                ADBG (Concatenate ("PCIe core power veto bitmask is not Zero now, not allow for core power removal. For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        If (CondRefOf (DVES))
                        {
                            If ((DVES () == Zero))
                            {
                                ADBG (Concatenate ("DG Device core power removal is Denied for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        Return (One)
                    }

                    Method (GPRS, 1, Serialized)
                    {
                        ADBG (Concatenate ("GPRS Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If ((PGRT == Zero))
                        {
                            Return (Zero)
                        }

                        If (CondRefOf (RD3C))
                        {
                            If ((RD3C != 0x02))
                            {
                                ADBG (Concatenate ("Skiping D3 Flow as D3Cold support is Disable for ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                If ((Arg0 != 0x02))
                                {
                                    If (CondRefOf (CEMP))
                                    {
                                        CEMP (One)
                                    }
                                }

                                Return (Zero)
                            }
                        }

                        If (CondRefOf (PRMV))
                        {
                            If ((PRMV == One))
                            {
                                ADBG (Concatenate ("Skiping D3 Flow for Storage Device Mapped under VMD connected to ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                                Return (Zero)
                            }
                        }

                        Return (One)
                    }

                    Method (PSTA, 0, NotSerialized)
                    {
                        If ((VDID == 0xFFFFFFFF))
                        {
                            Return (Zero)
                        }

                        If ((PWRS == One))
                        {
                            If ((\_SB.GGOV (PWRP) == PWRA))
                            {
                                Return (One)
                            }
                            Else
                            {
                                Return (Zero)
                            }
                        }

                        If ((RSTH == One))
                        {
                            If ((\_SB.GGOV (RSTP) == !RSTA))
                            {
                                Return (One)
                            }
                            Else
                            {
                                Return (Zero)
                            }
                        }

                        Return (Zero)
                    }

                    Method (HPON, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("PON Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        If (CondRefOf (CEMP))
                        {
                            CEMP (One)
                        }

                        If (CondRefOf (WAKG))
                        {
                            If ((WAKG != Zero))
                            {
                                \_SB.SHPO (WAKG, One)
                                \_SB.CAGS (WAKG)
                                ADBG (Concatenate ("WAKG: set GPIO mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                            }
                        }

                        If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                        {
                            \_SB.PSD0 (SLOT)
                        }

                        Local7 = Zero
                        If (CondRefOf (RTOH))
                        {
                            Local7 = RTOH (SLOT)
                        }

                        If ((Local7 == Zero))
                        {
                            If (CondRefOf (PWRG))
                            {
                                If (CondRefOf (WOFF))
                                {
                                    If ((WOFF != Zero))
                                    {
                                        Local0 = ((Timer - WOFF) / 0x2710)
                                        If ((Local0 < PDOD))
                                        {
                                            Sleep ((PDOD - Local0))
                                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Sleep time : ", ToHexString ((PDOD - Local0))))
                                            ADBG (Concatenate ("Rtd3Pcie Generic _ON Local0 time : ", ToHexString (Local0)))
                                        }

                                        WOFF = Zero
                                    }
                                }

                                ADBG (Concatenate ("Rtd3Pcie Generic _ON PDOD time : ", ToHexString (PDOD)))
                                ADBG (Concatenate ("Rtd3Pcie Generic _ON Current time : ", ToHexString (Timer)))
                                \PIN.ON (PWRG)
                                Local0 = Zero
                                If (CondRefOf (\R3D0))
                                {
                                    Local0 = \R3D0 (PRTP, SLOT)
                                }

                                If ((Local0 == Zero))
                                {
                                    Sleep (PEP0)
                                }
                            }

                            If (CondRefOf (SCLK))
                            {
                                SPCO (SCLK, One)
                            }

                            If (CondRefOf (RSTG))
                            {
                                \PIN.OFF (RSTG)
                            }
                        }
                    }

                    Method (HPOF, 0, NotSerialized)
                    {
                        ADBG (Concatenate ("POFF Entry For ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                            Concatenate (" Index:", ToHexString (SLOT))))))
                        Local1 = (LNRD / 0x03E8)
                        Sleep (Local1)
                        Local7 = Zero
                        If (CondRefOf (RTFH))
                        {
                            Local7 = RTFH (SLOT)
                        }

                        If ((Local7 == Zero))
                        {
                            If (CondRefOf (RSTG))
                            {
                                \PIN.ON (RSTG)
                            }

                            If ((CondRefOf (PRTP) && (PRTP == 0x02)))
                            {
                                \_SB.PSD3 (SLOT)
                            }

                            If (CondRefOf (SCLK))
                            {
                                SPCO (SCLK, Zero)
                            }

                            If (CondRefOf (PWRG))
                            {
                                If ((GPPR () == One))
                                {
                                    \PIN.OFF (PWRG)
                                }

                                If (CondRefOf (WOFF))
                                {
                                    WOFF = Timer
                                }
                            }
                        }

                        If (CondRefOf (WAKG))
                        {
                            If (((WAKG != Zero) && WKEN))
                            {
                                \_SB.SHPO (WAKG, Zero)
                                ADBG (Concatenate ("WAKG: set ACPI mode ", Concatenate ("PCIE RP", Concatenate (Concatenate ("Type(2:PCH,4:CPU):", ToHexString (PRTP)), 
                                    Concatenate (" Index:", ToHexString (SLOT))))))
                            }
                        }

                        ADBG (Concatenate ("Rtd3Pcie _OFF TOFF time : ", ToHexString (WOFF)))
                        If (CondRefOf (CEMP))
                        {
                            CEMP (Zero)
                        }
                    }

                    Method (_PR0, 0, NotSerialized)  // _PR0: Power Resources for D0
                    {
                        If (CondRefOf (RSTG)){}
                        If (CondRefOf (PWRG)){}
                        If (CondRefOf (WAKG)){}
                        If (CondRefOf (SCLK)){}
                        If (CondRefOf (HPR0))
                        {
                            Return (HPR0 ())
                        }

                        Return (Package (0x01)
                        {
                            RAPR, 
                        })
                    }

                    Method (_PR3, 0, NotSerialized)  // _PR3: Power Resources for D3hot
                    {
                        If (CondRefOf (HPR3))
                        {
                            Return (HPR3 ())
                        }

                        Return (Package (0x01)
                        {
                            RAPR, 
                        })
                    }

                    Method (UPRD, 1, Serialized)
                    {
                        If ((Arg0 <= 0x2710))
                        {
                            LNRD = Arg0
                        }

                        Return (LNRD) /* \_SB_.PC00.RP24.LNRD */
                    }

                    Method (XPEH, 0, NotSerialized)
                    {
                        If (WKEN)
                        {
                            If ((WAKS == One))
                            {
                                \_SB.SHPO (WAKG, One)
                            }

                            Notify (THRP, 0x02) // Device Wake
                        }

                        Return (Zero)
                    }

                    Method (GP24, 0, NotSerialized)
                    {
                        If (\_SB.ISME (WAKG))
                        {
                            XPEH ()
                            \_SB.CAGS (WAKG)
                        }

                        Return (Zero)
                    }
                }

                Scope (\_GPE)
                {
                    Method (XX24, 0, NotSerialized)
                    {
                        \_SB.PC00.RP24.XPEH ()
                    }
                }
            }
        }
    }

    Scope (\_SB.PC00.XHCI)
    {
        OperationRegion (XHCP, SystemMemory, (\_SB.PC00.GPCB () + 0x000A0000), 0x0100)
        Field (XHCP, AnyAcc, Lock, Preserve)
        {
            Offset (0x04), 
            PDBM,   16, 
            Offset (0x10), 
            MEMB,   64
        }

        OperationRegion (XHCM, SystemMemory, (MEMB & 0xFFFFFFFFFFFF0000), 0x0600)
    }

    Scope (\_SB.PC00.XHCI.RHUB.HS01)
    {
        Field (R3NV, AnyAcc, NoLock, Preserve)
        {
            Offset (0x196), 
            RD3S,   1, 
            S0WS,   3, 
            PWRA,   1, 
            Offset (0x197), 
            PWRP,   32
        }

        If ((RD3S == One))
        {
            Name (SLOT, One)
            Field (XHCM, DWordAcc, NoLock, Preserve)
            {
                Offset (0x480), 
                POEN,   1
            }

            Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
            {
                Return (S0WS) /* \_SB_.PC00.XHCI.RHUB.HS01.S0WS */
            }

            PowerResource (PRUB, 0x00, 0x0000)
            {
                Method (_STA, 0, NotSerialized)  // _STA: Status
                {
                    If ((POEN == One))
                    {
                        If ((\_SB.GGOV (PWRP) == PWRA))
                        {
                            Return (One)
                        }
                    }

                    Return (Zero)
                }

                Method (_ON, 0, NotSerialized)  // _ON_: Power On
                {
                    \_SB.SGOV (PWRP, PWRA)
                }

                Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                {
                    \_SB.SGOV (PWRP, ~PWRA)
                }
            }

            Name (_PR0, Package (0x01)  // _PR0: Power Resources for D0
            {
                PRUB, 
            })
            Name (_PR2, Package (0x01)  // _PR2: Power Resources for D2
            {
                PRUB, 
            })
            Name (_PR3, Package (0x01)  // _PR3: Power Resources for D3hot
            {
                PRUB, 
            })
        }
    }

    Scope (\_SB.PC00.XHCI.RHUB.HS02)
    {
        Field (R3NV, AnyAcc, NoLock, Preserve)
        {
            Offset (0x19B), 
            RD3S,   1, 
            S0WS,   3, 
            PWRA,   1, 
            Offset (0x19C), 
            PWRP,   32
        }

        If ((RD3S == One))
        {
            Name (SLOT, 0x02)
            Field (XHCM, DWordAcc, NoLock, Preserve)
            {
                Offset (0x490), 
                POEN,   1
            }

            Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
            {
                Return (S0WS) /* \_SB_.PC00.XHCI.RHUB.HS02.S0WS */
            }

            PowerResource (PRUB, 0x00, 0x0000)
            {
                Method (_STA, 0, NotSerialized)  // _STA: Status
                {
                    If ((POEN == One))
                    {
                        If ((\_SB.GGOV (PWRP) == PWRA))
                        {
                            Return (One)
                        }
                    }

                    Return (Zero)
                }

                Method (_ON, 0, NotSerialized)  // _ON_: Power On
                {
                    \_SB.SGOV (PWRP, PWRA)
                }

                Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                {
                    \_SB.SGOV (PWRP, ~PWRA)
                }
            }

            Name (_PR0, Package (0x01)  // _PR0: Power Resources for D0
            {
                PRUB, 
            })
            Name (_PR2, Package (0x01)  // _PR2: Power Resources for D2
            {
                PRUB, 
            })
            Name (_PR3, Package (0x01)  // _PR3: Power Resources for D3hot
            {
                PRUB, 
            })
        }
    }

    Scope (\_SB.PC00.XHCI.RHUB.HS03)
    {
        Field (R3NV, AnyAcc, NoLock, Preserve)
        {
            Offset (0x1A0), 
            RD3S,   1, 
            S0WS,   3, 
            PWRA,   1, 
            Offset (0x1A1), 
            PWRP,   32
        }

        If ((RD3S == One))
        {
            Name (SLOT, 0x03)
            Field (XHCM, DWordAcc, NoLock, Preserve)
            {
                Offset (0x4A0), 
                POEN,   1
            }

            Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
            {
                Return (S0WS) /* \_SB_.PC00.XHCI.RHUB.HS03.S0WS */
            }

            PowerResource (PRUB, 0x00, 0x0000)
            {
                Method (_STA, 0, NotSerialized)  // _STA: Status
                {
                    If ((POEN == One))
                    {
                        If ((\_SB.GGOV (PWRP) == PWRA))
                        {
                            Return (One)
                        }
                    }

                    Return (Zero)
                }

                Method (_ON, 0, NotSerialized)  // _ON_: Power On
                {
                    \_SB.SGOV (PWRP, PWRA)
                }

                Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                {
                    \_SB.SGOV (PWRP, ~PWRA)
                }
            }

            Name (_PR0, Package (0x01)  // _PR0: Power Resources for D0
            {
                PRUB, 
            })
            Name (_PR2, Package (0x01)  // _PR2: Power Resources for D2
            {
                PRUB, 
            })
            Name (_PR3, Package (0x01)  // _PR3: Power Resources for D3hot
            {
                PRUB, 
            })
        }
    }

    Scope (\_SB.PC00.XHCI.RHUB.HS04)
    {
        Field (R3NV, AnyAcc, NoLock, Preserve)
        {
            Offset (0x1A5), 
            RD3S,   1, 
            S0WS,   3, 
            PWRA,   1, 
            Offset (0x1A6), 
            PWRP,   32
        }

        If ((RD3S == One))
        {
            Name (SLOT, 0x04)
            Field (XHCM, DWordAcc, NoLock, Preserve)
            {
                Offset (0x4B0), 
                POEN,   1
            }

            Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
            {
                Return (S0WS) /* \_SB_.PC00.XHCI.RHUB.HS04.S0WS */
            }

            PowerResource (PRUB, 0x00, 0x0000)
            {
                Method (_STA, 0, NotSerialized)  // _STA: Status
                {
                    If ((POEN == One))
                    {
                        If ((\_SB.GGOV (PWRP) == PWRA))
                        {
                            Return (One)
                        }
                    }

                    Return (Zero)
                }

                Method (_ON, 0, NotSerialized)  // _ON_: Power On
                {
                    \_SB.SGOV (PWRP, PWRA)
                }

                Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                {
                    \_SB.SGOV (PWRP, ~PWRA)
                }
            }

            Name (_PR0, Package (0x01)  // _PR0: Power Resources for D0
            {
                PRUB, 
            })
            Name (_PR2, Package (0x01)  // _PR2: Power Resources for D2
            {
                PRUB, 
            })
            Name (_PR3, Package (0x01)  // _PR3: Power Resources for D3hot
            {
                PRUB, 
            })
        }
    }

    Scope (\_SB.PC00.XHCI.RHUB.HS05)
    {
        Field (R3NV, AnyAcc, NoLock, Preserve)
        {
            Offset (0x1AA), 
            RD3S,   1, 
            S0WS,   3, 
            PWRA,   1, 
            Offset (0x1AB), 
            PWRP,   32
        }

        If ((RD3S == One))
        {
            Name (SLOT, 0x05)
            Field (XHCM, DWordAcc, NoLock, Preserve)
            {
                Offset (0x4C0), 
                POEN,   1
            }

            Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
            {
                Return (S0WS) /* \_SB_.PC00.XHCI.RHUB.HS05.S0WS */
            }

            PowerResource (PRUB, 0x00, 0x0000)
            {
                Method (_STA, 0, NotSerialized)  // _STA: Status
                {
                    If ((POEN == One))
                    {
                        If ((\_SB.GGOV (PWRP) == PWRA))
                        {
                            Return (One)
                        }
                    }

                    Return (Zero)
                }

                Method (_ON, 0, NotSerialized)  // _ON_: Power On
                {
                    \_SB.SGOV (PWRP, PWRA)
                }

                Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                {
                    \_SB.SGOV (PWRP, ~PWRA)
                }
            }

            Name (_PR0, Package (0x01)  // _PR0: Power Resources for D0
            {
                PRUB, 
            })
            Name (_PR2, Package (0x01)  // _PR2: Power Resources for D2
            {
                PRUB, 
            })
            Name (_PR3, Package (0x01)  // _PR3: Power Resources for D3hot
            {
                PRUB, 
            })
        }
    }

    Scope (\_SB.PC00.XHCI.RHUB.HS06)
    {
        Field (R3NV, AnyAcc, NoLock, Preserve)
        {
            Offset (0x1AF), 
            RD3S,   1, 
            S0WS,   3, 
            PWRA,   1, 
            Offset (0x1B0), 
            PWRP,   32
        }

        If ((RD3S == One))
        {
            Name (SLOT, 0x06)
            Field (XHCM, DWordAcc, NoLock, Preserve)
            {
                Offset (0x4D0), 
                POEN,   1
            }

            Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
            {
                Return (S0WS) /* \_SB_.PC00.XHCI.RHUB.HS06.S0WS */
            }

            PowerResource (PRUB, 0x00, 0x0000)
            {
                Method (_STA, 0, NotSerialized)  // _STA: Status
                {
                    If ((POEN == One))
                    {
                        If ((\_SB.GGOV (PWRP) == PWRA))
                        {
                            Return (One)
                        }
                    }

                    Return (Zero)
                }

                Method (_ON, 0, NotSerialized)  // _ON_: Power On
                {
                    \_SB.SGOV (PWRP, PWRA)
                }

                Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                {
                    \_SB.SGOV (PWRP, ~PWRA)
                }
            }

            Name (_PR0, Package (0x01)  // _PR0: Power Resources for D0
            {
                PRUB, 
            })
            Name (_PR2, Package (0x01)  // _PR2: Power Resources for D2
            {
                PRUB, 
            })
            Name (_PR3, Package (0x01)  // _PR3: Power Resources for D3hot
            {
                PRUB, 
            })
        }
    }

    Scope (\_SB.PC00.XHCI.RHUB.HS07)
    {
        Field (R3NV, AnyAcc, NoLock, Preserve)
        {
            Offset (0x1B4), 
            RD3S,   1, 
            S0WS,   3, 
            PWRA,   1, 
            Offset (0x1B5), 
            PWRP,   32
        }

        If ((RD3S == One))
        {
            Name (SLOT, 0x07)
            Field (XHCM, DWordAcc, NoLock, Preserve)
            {
                Offset (0x4E0), 
                POEN,   1
            }

            Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
            {
                Return (S0WS) /* \_SB_.PC00.XHCI.RHUB.HS07.S0WS */
            }

            PowerResource (PRUB, 0x00, 0x0000)
            {
                Method (_STA, 0, NotSerialized)  // _STA: Status
                {
                    If ((POEN == One))
                    {
                        If ((\_SB.GGOV (PWRP) == PWRA))
                        {
                            Return (One)
                        }
                    }

                    Return (Zero)
                }

                Method (_ON, 0, NotSerialized)  // _ON_: Power On
                {
                    \_SB.SGOV (PWRP, PWRA)
                }

                Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                {
                    \_SB.SGOV (PWRP, ~PWRA)
                }
            }

            Name (_PR0, Package (0x01)  // _PR0: Power Resources for D0
            {
                PRUB, 
            })
            Name (_PR2, Package (0x01)  // _PR2: Power Resources for D2
            {
                PRUB, 
            })
            Name (_PR3, Package (0x01)  // _PR3: Power Resources for D3hot
            {
                PRUB, 
            })
        }
    }

    Scope (\_SB.PC00.XHCI.RHUB.HS08)
    {
        Field (R3NV, AnyAcc, NoLock, Preserve)
        {
            Offset (0x1B9), 
            RD3S,   1, 
            S0WS,   3, 
            PWRA,   1, 
            Offset (0x1BA), 
            PWRP,   32
        }

        If ((RD3S == One))
        {
            Name (SLOT, 0x08)
            Field (XHCM, DWordAcc, NoLock, Preserve)
            {
                Offset (0x4F0), 
                POEN,   1
            }

            Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
            {
                Return (S0WS) /* \_SB_.PC00.XHCI.RHUB.HS08.S0WS */
            }

            PowerResource (PRUB, 0x00, 0x0000)
            {
                Method (_STA, 0, NotSerialized)  // _STA: Status
                {
                    If ((POEN == One))
                    {
                        If ((\_SB.GGOV (PWRP) == PWRA))
                        {
                            Return (One)
                        }
                    }

                    Return (Zero)
                }

                Method (_ON, 0, NotSerialized)  // _ON_: Power On
                {
                    \_SB.SGOV (PWRP, PWRA)
                }

                Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                {
                    \_SB.SGOV (PWRP, ~PWRA)
                }
            }

            Name (_PR0, Package (0x01)  // _PR0: Power Resources for D0
            {
                PRUB, 
            })
            Name (_PR2, Package (0x01)  // _PR2: Power Resources for D2
            {
                PRUB, 
            })
            Name (_PR3, Package (0x01)  // _PR3: Power Resources for D3hot
            {
                PRUB, 
            })
        }
    }

    Scope (\_SB.PC00.XHCI.RHUB.HS09)
    {
        Field (R3NV, AnyAcc, NoLock, Preserve)
        {
            Offset (0x1BE), 
            RD3S,   1, 
            S0WS,   3, 
            PWRA,   1, 
            Offset (0x1BF), 
            PWRP,   32
        }

        If ((RD3S == One))
        {
            Name (SLOT, 0x09)
            Field (XHCM, DWordAcc, NoLock, Preserve)
            {
                Offset (0x500), 
                POEN,   1
            }

            Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
            {
                Return (S0WS) /* \_SB_.PC00.XHCI.RHUB.HS09.S0WS */
            }

            PowerResource (PRUB, 0x00, 0x0000)
            {
                Method (_STA, 0, NotSerialized)  // _STA: Status
                {
                    If ((POEN == One))
                    {
                        If ((\_SB.GGOV (PWRP) == PWRA))
                        {
                            Return (One)
                        }
                    }

                    Return (Zero)
                }

                Method (_ON, 0, NotSerialized)  // _ON_: Power On
                {
                    \_SB.SGOV (PWRP, PWRA)
                }

                Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                {
                    \_SB.SGOV (PWRP, ~PWRA)
                }
            }

            Name (_PR0, Package (0x01)  // _PR0: Power Resources for D0
            {
                PRUB, 
            })
            Name (_PR2, Package (0x01)  // _PR2: Power Resources for D2
            {
                PRUB, 
            })
            Name (_PR3, Package (0x01)  // _PR3: Power Resources for D3hot
            {
                PRUB, 
            })
        }
    }

    Scope (\_SB.PC00.XHCI.RHUB.HS10)
    {
        Field (R3NV, AnyAcc, NoLock, Preserve)
        {
            Offset (0x1C3), 
            RD3S,   1, 
            S0WS,   3, 
            PWRA,   1, 
            Offset (0x1C4), 
            PWRP,   32
        }

        If ((RD3S == One))
        {
            Name (SLOT, 0x0A)
            Field (XHCM, DWordAcc, NoLock, Preserve)
            {
                Offset (0x510), 
                POEN,   1
            }

            Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
            {
                Return (S0WS) /* \_SB_.PC00.XHCI.RHUB.HS10.S0WS */
            }

            PowerResource (PRUB, 0x00, 0x0000)
            {
                Method (_STA, 0, NotSerialized)  // _STA: Status
                {
                    If ((POEN == One))
                    {
                        If ((\_SB.GGOV (PWRP) == PWRA))
                        {
                            Return (One)
                        }
                    }

                    Return (Zero)
                }

                Method (_ON, 0, NotSerialized)  // _ON_: Power On
                {
                    \_SB.SGOV (PWRP, PWRA)
                }

                Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                {
                    \_SB.SGOV (PWRP, ~PWRA)
                }
            }

            Name (_PR0, Package (0x01)  // _PR0: Power Resources for D0
            {
                PRUB, 
            })
            Name (_PR2, Package (0x01)  // _PR2: Power Resources for D2
            {
                PRUB, 
            })
            Name (_PR3, Package (0x01)  // _PR3: Power Resources for D3hot
            {
                PRUB, 
            })
        }
    }

    If (CondRefOf (\_SB.PC00.XHCI.RHUB.HS11))
    {
        Scope (\_SB.PC00.XHCI.RHUB.HS11)
        {
            Field (R3NV, AnyAcc, NoLock, Preserve)
            {
                Offset (0x1C8), 
                RD3S,   1, 
                S0WS,   3, 
                PWRA,   1, 
                Offset (0x1C9), 
                PWRP,   32
            }

            If ((RD3S == One))
            {
                Name (SLOT, 0x0B)
                Field (XHCM, DWordAcc, NoLock, Preserve)
                {
                    Offset (0x520), 
                    POEN,   1
                }

                Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                {
                    Return (S0WS) /* \_SB_.PC00.XHCI.RHUB.HS11.S0WS */
                }

                PowerResource (PRUB, 0x00, 0x0000)
                {
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If ((POEN == One))
                        {
                            If ((\_SB.GGOV (PWRP) == PWRA))
                            {
                                Return (One)
                            }
                        }

                        Return (Zero)
                    }

                    Method (_ON, 0, NotSerialized)  // _ON_: Power On
                    {
                        \_SB.SGOV (PWRP, PWRA)
                    }

                    Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                    {
                        \_SB.SGOV (PWRP, ~PWRA)
                    }
                }

                Name (_PR0, Package (0x01)  // _PR0: Power Resources for D0
                {
                    PRUB, 
                })
                Name (_PR2, Package (0x01)  // _PR2: Power Resources for D2
                {
                    PRUB, 
                })
                Name (_PR3, Package (0x01)  // _PR3: Power Resources for D3hot
                {
                    PRUB, 
                })
            }
        }
    }

    If (CondRefOf (\_SB.PC00.XHCI.RHUB.HS12))
    {
        Scope (\_SB.PC00.XHCI.RHUB.HS12)
        {
            Field (R3NV, AnyAcc, NoLock, Preserve)
            {
                Offset (0x1CD), 
                RD3S,   1, 
                S0WS,   3, 
                PWRA,   1, 
                Offset (0x1CE), 
                PWRP,   32
            }

            If ((RD3S == One))
            {
                Name (SLOT, 0x0C)
                Field (XHCM, DWordAcc, NoLock, Preserve)
                {
                    Offset (0x530), 
                    POEN,   1
                }

                Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                {
                    Return (S0WS) /* \_SB_.PC00.XHCI.RHUB.HS12.S0WS */
                }

                PowerResource (PRUB, 0x00, 0x0000)
                {
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If ((POEN == One))
                        {
                            If ((\_SB.GGOV (PWRP) == PWRA))
                            {
                                Return (One)
                            }
                        }

                        Return (Zero)
                    }

                    Method (_ON, 0, NotSerialized)  // _ON_: Power On
                    {
                        \_SB.SGOV (PWRP, PWRA)
                    }

                    Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                    {
                        \_SB.SGOV (PWRP, ~PWRA)
                    }
                }

                Name (_PR0, Package (0x01)  // _PR0: Power Resources for D0
                {
                    PRUB, 
                })
                Name (_PR2, Package (0x01)  // _PR2: Power Resources for D2
                {
                    PRUB, 
                })
                Name (_PR3, Package (0x01)  // _PR3: Power Resources for D3hot
                {
                    PRUB, 
                })
            }
        }
    }

    If (CondRefOf (\_SB.PC00.XHCI.RHUB.HS13))
    {
        Scope (\_SB.PC00.XHCI.RHUB.HS13)
        {
            Field (R3NV, AnyAcc, NoLock, Preserve)
            {
                Offset (0x1D2), 
                RD3S,   1, 
                S0WS,   3, 
                PWRA,   1, 
                Offset (0x1D3), 
                PWRP,   32
            }

            If ((RD3S == One))
            {
                Name (SLOT, 0x0D)
                Field (XHCM, DWordAcc, NoLock, Preserve)
                {
                    Offset (0x540), 
                    POEN,   1
                }

                Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                {
                    Return (S0WS) /* \_SB_.PC00.XHCI.RHUB.HS13.S0WS */
                }

                PowerResource (PRUB, 0x00, 0x0000)
                {
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If ((POEN == One))
                        {
                            If ((\_SB.GGOV (PWRP) == PWRA))
                            {
                                Return (One)
                            }
                        }

                        Return (Zero)
                    }

                    Method (_ON, 0, NotSerialized)  // _ON_: Power On
                    {
                        \_SB.SGOV (PWRP, PWRA)
                    }

                    Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                    {
                        \_SB.SGOV (PWRP, ~PWRA)
                    }
                }

                Name (_PR0, Package (0x01)  // _PR0: Power Resources for D0
                {
                    PRUB, 
                })
                Name (_PR2, Package (0x01)  // _PR2: Power Resources for D2
                {
                    PRUB, 
                })
                Name (_PR3, Package (0x01)  // _PR3: Power Resources for D3hot
                {
                    PRUB, 
                })
            }
        }
    }

    If (CondRefOf (\_SB.PC00.XHCI.RHUB.HS14))
    {
        Scope (\_SB.PC00.XHCI.RHUB.HS14)
        {
            Field (R3NV, AnyAcc, NoLock, Preserve)
            {
                Offset (0x1D7), 
                RD3S,   1, 
                S0WS,   3, 
                PWRA,   1, 
                Offset (0x1D8), 
                PWRP,   32
            }

            If ((RD3S == One))
            {
                Name (SLOT, 0x0E)
                Field (XHCM, DWordAcc, NoLock, Preserve)
                {
                    Offset (0x550), 
                    POEN,   1
                }

                Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                {
                    Return (S0WS) /* \_SB_.PC00.XHCI.RHUB.HS14.S0WS */
                }

                PowerResource (PRUB, 0x00, 0x0000)
                {
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If ((POEN == One))
                        {
                            If ((\_SB.GGOV (PWRP) == PWRA))
                            {
                                Return (One)
                            }
                        }

                        Return (Zero)
                    }

                    Method (_ON, 0, NotSerialized)  // _ON_: Power On
                    {
                        \_SB.SGOV (PWRP, PWRA)
                    }

                    Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                    {
                        \_SB.SGOV (PWRP, ~PWRA)
                    }
                }

                Name (_PR0, Package (0x01)  // _PR0: Power Resources for D0
                {
                    PRUB, 
                })
                Name (_PR2, Package (0x01)  // _PR2: Power Resources for D2
                {
                    PRUB, 
                })
                Name (_PR3, Package (0x01)  // _PR3: Power Resources for D3hot
                {
                    PRUB, 
                })
            }
        }
    }

    Field (R3NV, AnyAcc, Lock, Preserve)
    {
        Offset (0x1DC), 
        ZPDE,   1, 
        ZSPN,   3, 
        OPEA,   1, 
        Offset (0x1DD), 
        OPEP,   32, 
        ODAP,   32
    }

    If ((ZPDE == One))
    {
        If ((ZSPN == Zero))
        {
            Scope (\_SB.PC00.SAT0.PRT0)
            {
                Name (UDSM, Zero)
                Name (_PR0, Package (0x01)  // _PR0: Power Resources for D0
                {
                    PXPR, 
                })
                Name (_PR3, Package (0x01)  // _PR3: Power Resources for D3hot
                {
                    PXPR, 
                })
                Name (WKEN, Zero)
                Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                {
                    If ((\_SB.OSCO & 0x04))
                    {
                        Return (0x04)
                    }
                    Else
                    {
                        Return (0x03)
                    }
                }

                Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                {
                    If (Arg1)
                    {
                        WKEN = Zero
                    }
                    ElseIf ((Arg0 && Arg2))
                    {
                        WKEN = One
                    }
                    Else
                    {
                        WKEN = Zero
                    }
                }

                Method (_PRW, 0, NotSerialized)  // _PRW: Power Resources for Wake
                {
                    Return (GPRW (0x45, 0x04))
                }

                PowerResource (PXPR, 0x00, 0x0000)
                {
                    Name (_STA, One)  // _STA: Status
                    Method (_ON, 0, NotSerialized)  // _ON_: Power On
                    {
                        \_SB.SGOV (OPEP, OPEA)
                        Sleep (0x64)
                    }

                    Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                    {
                        \_SB.SGOV (OPEP, ~OPEA)
                        Sleep (0x64)
                    }
                }

                Method (_DSM, 4, Serialized)  // _DSM: Device-Specific Method
                {
                    If ((Arg0 == ToUUID ("bdfaef30-aebb-11de-8a39-0800200c9a66") /* Unknown UUID */))
                    {
                        Switch (ToInteger (Arg2))
                        {
                            Case (Zero)
                            {
                                Switch (ToInteger (Arg1))
                                {
                                    Case (One)
                                    {
                                        Return (Buffer (One)
                                        {
                                             0x0F                                             // .
                                        })
                                    }
                                    Default
                                    {
                                        Return (Buffer (One)
                                        {
                                             0x00                                             // .
                                        })
                                    }

                                }
                            }
                            Case (One)
                            {
                                If ((UDSM == Zero))
                                {
                                    UDSM = One
                                }

                                Return (One)
                            }
                            Case (0x02)
                            {
                                ^PXPR._OFF ()
                                Return (One)
                            }
                            Case (0x03)
                            {
                                ^PXPR._ON ()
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

                Method (XPEH, 0, NotSerialized)
                {
                    If ((UDSM == One))
                    {
                        Notify (\_SB.PC00.SAT0, 0x80) // Status Change
                    }
                    Else
                    {
                        Notify (\_SB.PC00.SAT0.PRT0, 0x02) // Device Wake
                    }

                    Return (Zero)
                }

                Method (GPZ0, 0, NotSerialized)
                {
                    If (\_SB.ISME (ODAP))
                    {
                        XPEH ()
                        \_SB.CAGS (ODAP)
                    }

                    Return (Zero)
                }
            }
        }

        If ((ZSPN == One))
        {
            Scope (\_SB.PC00.SAT0.PRT1)
            {
                Name (UDSM, Zero)
                Name (_PR0, Package (0x01)  // _PR0: Power Resources for D0
                {
                    PXPR, 
                })
                Name (_PR3, Package (0x01)  // _PR3: Power Resources for D3hot
                {
                    PXPR, 
                })
                Name (WKEN, Zero)
                Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                {
                    If ((\_SB.OSCO & 0x04))
                    {
                        Return (0x04)
                    }
                    Else
                    {
                        Return (0x03)
                    }
                }

                Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                {
                    If (Arg1)
                    {
                        WKEN = Zero
                    }
                    ElseIf ((Arg0 && Arg2))
                    {
                        WKEN = One
                    }
                    Else
                    {
                        WKEN = Zero
                    }
                }

                Method (_PRW, 0, NotSerialized)  // _PRW: Power Resources for Wake
                {
                    Return (GPRW (0x45, 0x04))
                }

                PowerResource (PXPR, 0x00, 0x0000)
                {
                    Name (_STA, One)  // _STA: Status
                    Method (_ON, 0, NotSerialized)  // _ON_: Power On
                    {
                        \_SB.SGOV (OPEP, OPEA)
                        Sleep (0x64)
                    }

                    Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                    {
                        \_SB.SGOV (OPEP, ~OPEA)
                        Sleep (0x64)
                    }
                }

                Method (_DSM, 4, Serialized)  // _DSM: Device-Specific Method
                {
                    If ((Arg0 == ToUUID ("bdfaef30-aebb-11de-8a39-0800200c9a66") /* Unknown UUID */))
                    {
                        Switch (ToInteger (Arg2))
                        {
                            Case (Zero)
                            {
                                Switch (ToInteger (Arg1))
                                {
                                    Case (One)
                                    {
                                        Return (Buffer (One)
                                        {
                                             0x0F                                             // .
                                        })
                                    }
                                    Default
                                    {
                                        Return (Buffer (One)
                                        {
                                             0x00                                             // .
                                        })
                                    }

                                }
                            }
                            Case (One)
                            {
                                If ((UDSM == Zero))
                                {
                                    UDSM = One
                                }

                                Return (One)
                            }
                            Case (0x02)
                            {
                                ^PXPR._OFF ()
                                Return (One)
                            }
                            Case (0x03)
                            {
                                ^PXPR._ON ()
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

                Method (XPEH, 0, NotSerialized)
                {
                    If ((UDSM == One))
                    {
                        Notify (\_SB.PC00.SAT0, 0x81) // Information Change
                    }
                    Else
                    {
                        Notify (\_SB.PC00.SAT0.PRT1, 0x02) // Device Wake
                    }

                    Return (Zero)
                }

                Method (GPZ1, 0, NotSerialized)
                {
                    If (\_SB.ISME (ODAP))
                    {
                        XPEH ()
                        \_SB.CAGS (ODAP)
                    }

                    Return (Zero)
                }
            }
        }

        If ((ZSPN == 0x02))
        {
            Scope (\_SB.PC00.SAT0.PRT2)
            {
                Name (UDSM, Zero)
                Name (_PR0, Package (0x01)  // _PR0: Power Resources for D0
                {
                    PXPR, 
                })
                Name (_PR3, Package (0x01)  // _PR3: Power Resources for D3hot
                {
                    PXPR, 
                })
                Name (WKEN, Zero)
                Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                {
                    If ((\_SB.OSCO & 0x04))
                    {
                        Return (0x04)
                    }
                    Else
                    {
                        Return (0x03)
                    }
                }

                Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                {
                    If (Arg1)
                    {
                        WKEN = Zero
                    }
                    ElseIf ((Arg0 && Arg2))
                    {
                        WKEN = One
                    }
                    Else
                    {
                        WKEN = Zero
                    }
                }

                Method (_PRW, 0, NotSerialized)  // _PRW: Power Resources for Wake
                {
                    Return (GPRW (0x45, 0x04))
                }

                PowerResource (PXPR, 0x00, 0x0000)
                {
                    Name (_STA, One)  // _STA: Status
                    Method (_ON, 0, NotSerialized)  // _ON_: Power On
                    {
                        \_SB.SGOV (OPEP, OPEA)
                        Sleep (0x64)
                    }

                    Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                    {
                        \_SB.SGOV (OPEP, ~OPEA)
                        Sleep (0x64)
                    }
                }

                Method (_DSM, 4, Serialized)  // _DSM: Device-Specific Method
                {
                    If ((Arg0 == ToUUID ("bdfaef30-aebb-11de-8a39-0800200c9a66") /* Unknown UUID */))
                    {
                        Switch (ToInteger (Arg2))
                        {
                            Case (Zero)
                            {
                                Switch (ToInteger (Arg1))
                                {
                                    Case (One)
                                    {
                                        Return (Buffer (One)
                                        {
                                             0x0F                                             // .
                                        })
                                    }
                                    Default
                                    {
                                        Return (Buffer (One)
                                        {
                                             0x00                                             // .
                                        })
                                    }

                                }
                            }
                            Case (One)
                            {
                                If ((UDSM == Zero))
                                {
                                    UDSM = One
                                }

                                Return (One)
                            }
                            Case (0x02)
                            {
                                ^PXPR._OFF ()
                                Return (One)
                            }
                            Case (0x03)
                            {
                                ^PXPR._ON ()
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

                Method (XPEH, 0, NotSerialized)
                {
                    If ((UDSM == One))
                    {
                        Notify (\_SB.PC00.SAT0, 0x82) // Device-Specific Change
                    }
                    Else
                    {
                        Notify (\_SB.PC00.SAT0.PRT2, 0x02) // Device Wake
                    }

                    Return (Zero)
                }

                Method (GPZ2, 0, NotSerialized)
                {
                    If (\_SB.ISME (ODAP))
                    {
                        XPEH ()
                        \_SB.CAGS (ODAP)
                    }

                    Return (Zero)
                }
            }
        }

        If ((ZSPN == 0x03))
        {
            Scope (\_SB.PC00.SAT0.PRT3)
            {
                Name (UDSM, Zero)
                Name (_PR0, Package (0x01)  // _PR0: Power Resources for D0
                {
                    PXPR, 
                })
                Name (_PR3, Package (0x01)  // _PR3: Power Resources for D3hot
                {
                    PXPR, 
                })
                Name (WKEN, Zero)
                Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                {
                    If ((\_SB.OSCO & 0x04))
                    {
                        Return (0x04)
                    }
                    Else
                    {
                        Return (0x03)
                    }
                }

                Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                {
                    If (Arg1)
                    {
                        WKEN = Zero
                    }
                    ElseIf ((Arg0 && Arg2))
                    {
                        WKEN = One
                    }
                    Else
                    {
                        WKEN = Zero
                    }
                }

                Method (_PRW, 0, NotSerialized)  // _PRW: Power Resources for Wake
                {
                    Return (GPRW (0x45, 0x04))
                }

                PowerResource (PXPR, 0x00, 0x0000)
                {
                    Name (_STA, One)  // _STA: Status
                    Method (_ON, 0, NotSerialized)  // _ON_: Power On
                    {
                        \_SB.SGOV (OPEP, OPEA)
                        Sleep (0x64)
                    }

                    Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                    {
                        \_SB.SGOV (OPEP, ~OPEA)
                        Sleep (0x64)
                    }
                }

                Method (_DSM, 4, Serialized)  // _DSM: Device-Specific Method
                {
                    If ((Arg0 == ToUUID ("bdfaef30-aebb-11de-8a39-0800200c9a66") /* Unknown UUID */))
                    {
                        Switch (ToInteger (Arg2))
                        {
                            Case (Zero)
                            {
                                Switch (ToInteger (Arg1))
                                {
                                    Case (One)
                                    {
                                        Return (Buffer (One)
                                        {
                                             0x0F                                             // .
                                        })
                                    }
                                    Default
                                    {
                                        Return (Buffer (One)
                                        {
                                             0x00                                             // .
                                        })
                                    }

                                }
                            }
                            Case (One)
                            {
                                If ((UDSM == Zero))
                                {
                                    UDSM = One
                                }

                                Return (One)
                            }
                            Case (0x02)
                            {
                                ^PXPR._OFF ()
                                Return (One)
                            }
                            Case (0x03)
                            {
                                ^PXPR._ON ()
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

                Method (XPEH, 0, NotSerialized)
                {
                    If ((UDSM == One))
                    {
                        Notify (\_SB.PC00.SAT0, 0x83) // Device-Specific Change
                    }
                    Else
                    {
                        Notify (\_SB.PC00.SAT0.PRT3, 0x02) // Device Wake
                    }

                    Return (Zero)
                }

                Method (GPZ3, 0, NotSerialized)
                {
                    If (\_SB.ISME (ODAP))
                    {
                        XPEH ()
                        \_SB.CAGS (ODAP)
                    }

                    Return (Zero)
                }
            }
        }

        If ((ZSPN == 0x04))
        {
            Scope (\_SB.PC00.SAT0.PRT4)
            {
                Name (UDSM, Zero)
                Name (_PR0, Package (0x01)  // _PR0: Power Resources for D0
                {
                    PXPR, 
                })
                Name (_PR3, Package (0x01)  // _PR3: Power Resources for D3hot
                {
                    PXPR, 
                })
                Name (WKEN, Zero)
                Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                {
                    If ((\_SB.OSCO & 0x04))
                    {
                        Return (0x04)
                    }
                    Else
                    {
                        Return (0x03)
                    }
                }

                Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                {
                    If (Arg1)
                    {
                        WKEN = Zero
                    }
                    ElseIf ((Arg0 && Arg2))
                    {
                        WKEN = One
                    }
                    Else
                    {
                        WKEN = Zero
                    }
                }

                Method (_PRW, 0, NotSerialized)  // _PRW: Power Resources for Wake
                {
                    Return (GPRW (0x45, 0x04))
                }

                PowerResource (PXPR, 0x00, 0x0000)
                {
                    Name (_STA, One)  // _STA: Status
                    Method (_ON, 0, NotSerialized)  // _ON_: Power On
                    {
                        \_SB.SGOV (OPEP, OPEA)
                        Sleep (0x64)
                    }

                    Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                    {
                        \_SB.SGOV (OPEP, ~OPEA)
                        Sleep (0x64)
                    }
                }

                Method (_DSM, 4, Serialized)  // _DSM: Device-Specific Method
                {
                    If ((Arg0 == ToUUID ("bdfaef30-aebb-11de-8a39-0800200c9a66") /* Unknown UUID */))
                    {
                        Switch (ToInteger (Arg2))
                        {
                            Case (Zero)
                            {
                                Switch (ToInteger (Arg1))
                                {
                                    Case (One)
                                    {
                                        Return (Buffer (One)
                                        {
                                             0x0F                                             // .
                                        })
                                    }
                                    Default
                                    {
                                        Return (Buffer (One)
                                        {
                                             0x00                                             // .
                                        })
                                    }

                                }
                            }
                            Case (One)
                            {
                                If ((UDSM == Zero))
                                {
                                    UDSM = One
                                }

                                Return (One)
                            }
                            Case (0x02)
                            {
                                ^PXPR._OFF ()
                                Return (One)
                            }
                            Case (0x03)
                            {
                                ^PXPR._ON ()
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

                Method (XPEH, 0, NotSerialized)
                {
                    If ((UDSM == One))
                    {
                        Notify (\_SB.PC00.SAT0, 0x84) // Reserved
                    }
                    Else
                    {
                        Notify (\_SB.PC00.SAT0.PRT4, 0x02) // Device Wake
                    }

                    Return (Zero)
                }

                Method (GPZ4, 0, NotSerialized)
                {
                    If (\_SB.ISME (ODAP))
                    {
                        XPEH ()
                        \_SB.CAGS (ODAP)
                    }

                    Return (Zero)
                }
            }
        }

        If ((ZSPN == 0x05))
        {
            Scope (\_SB.PC00.SAT0.PRT5)
            {
                Name (UDSM, Zero)
                Name (_PR0, Package (0x01)  // _PR0: Power Resources for D0
                {
                    PXPR, 
                })
                Name (_PR3, Package (0x01)  // _PR3: Power Resources for D3hot
                {
                    PXPR, 
                })
                Name (WKEN, Zero)
                Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
                {
                    If ((\_SB.OSCO & 0x04))
                    {
                        Return (0x04)
                    }
                    Else
                    {
                        Return (0x03)
                    }
                }

                Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
                {
                    If (Arg1)
                    {
                        WKEN = Zero
                    }
                    ElseIf ((Arg0 && Arg2))
                    {
                        WKEN = One
                    }
                    Else
                    {
                        WKEN = Zero
                    }
                }

                Method (_PRW, 0, NotSerialized)  // _PRW: Power Resources for Wake
                {
                    Return (GPRW (0x45, 0x04))
                }

                PowerResource (PXPR, 0x00, 0x0000)
                {
                    Name (_STA, One)  // _STA: Status
                    Method (_ON, 0, NotSerialized)  // _ON_: Power On
                    {
                        \_SB.SGOV (OPEP, OPEA)
                        Sleep (0x64)
                    }

                    Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                    {
                        \_SB.SGOV (OPEP, ~OPEA)
                        Sleep (0x64)
                    }
                }

                Method (_DSM, 4, Serialized)  // _DSM: Device-Specific Method
                {
                    If ((Arg0 == ToUUID ("bdfaef30-aebb-11de-8a39-0800200c9a66") /* Unknown UUID */))
                    {
                        Switch (ToInteger (Arg2))
                        {
                            Case (Zero)
                            {
                                Switch (ToInteger (Arg1))
                                {
                                    Case (One)
                                    {
                                        Return (Buffer (One)
                                        {
                                             0x0F                                             // .
                                        })
                                    }
                                    Default
                                    {
                                        Return (Buffer (One)
                                        {
                                             0x00                                             // .
                                        })
                                    }

                                }
                            }
                            Case (One)
                            {
                                If ((UDSM == Zero))
                                {
                                    UDSM = One
                                }

                                Return (One)
                            }
                            Case (0x02)
                            {
                                ^PXPR._OFF ()
                                Return (One)
                            }
                            Case (0x03)
                            {
                                ^PXPR._ON ()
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

                Method (XPEH, 0, NotSerialized)
                {
                    If ((UDSM == One))
                    {
                        Notify (\_SB.PC00.SAT0, 0x85) // Device-Specific
                    }
                    Else
                    {
                        Notify (\_SB.PC00.SAT0.PRT5, 0x02) // Device Wake
                    }

                    Return (Zero)
                }

                Method (GPZ5, 0, NotSerialized)
                {
                    If (\_SB.ISME (ODAP))
                    {
                        XPEH ()
                        \_SB.CAGS (ODAP)
                    }

                    Return (Zero)
                }
            }
        }
    }

    Scope (\_GPE)
    {
        Method (YY00, 0, NotSerialized)
        {
            \_SB.PC00.SAT0.PRT0.XPEH ()
        }

        Method (YY01, 0, NotSerialized)
        {
            \_SB.PC00.SAT0.PRT1.XPEH ()
        }

        Method (YY02, 0, NotSerialized)
        {
            \_SB.PC00.SAT0.PRT2.XPEH ()
        }

        Method (YY03, 0, NotSerialized)
        {
            \_SB.PC00.SAT0.PRT3.XPEH ()
        }

        Method (YY04, 0, NotSerialized)
        {
            \_SB.PC00.SAT0.PRT4.XPEH ()
        }

        Method (YY05, 0, NotSerialized)
        {
            \_SB.PC00.SAT0.PRT5.XPEH ()
        }
    }
}

