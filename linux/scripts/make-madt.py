#!/usr/bin/env python3
"""Rewrite an x2APIC-only MADT (APIC table) into classic Local APIC entries for macOS.

XNU counts CPUs only from MADT type-0 (Processor Local APIC) entries
(xnu osfmk/i386/acpi.c acpi_count_enabled_logical_processors). The HP ProBook
460 G11 firmware emits only type-9 (x2APIC) entries (48 of them, 18 enabled,
OEM table ID "8C84    ", 856 bytes), so XNU counts 0 CPUs and the kernel dies
before it has a console: a silent hang right after EXITBS:START.

Output table (VedCloud format, same as the ThinkBook 14+ 2024 and HP ProBook
440 G11 EFIs): 48 type-0 entries, ProcessorId 0..47 to match SSDT-PLUG-ALT's
C000..C02F. ProcessorId 0 = the boot CPU (BSP), then its SMT sibling, the
other P-core threads, the E and LP-E cores (each ascending); the rest disabled
(APIC 0xFF). IOAPIC and interrupt overrides copied byte for byte, one Local
APIC NMI for all processors. Header (OEM IDs) unchanged, checksum recomputed.

  python3 make-madt.py APIC.aml APIC-HP-8C84.aml --bsp 32
"""
import struct
import sys


def convert(src: bytes, bsp: int, nmi_flags: int | None, slots: int = 48) -> tuple[bytes, list[str]]:
    assert src[:4] == b"APIC", "not an APIC/MADT table"
    length = struct.unpack_from("<I", src, 4)[0]
    header = bytearray(src[:44])
    notes = []
    off = 44
    cpus = []
    keep = bytearray()
    nmi = None
    while off < length:
        etype, elen = src[off], src[off + 1]
        e = src[off:off + elen]
        if etype == 9:
            x2id, flags, uid = struct.unpack_from("<III", e, 4)
            if flags & 1:
                if x2id >= 0xFF:
                    raise SystemExit(f"x2APIC ID {x2id:#x} does not fit a type-0 entry")
                cpus.append(x2id)
        elif etype == 0:
            raise SystemExit("table already has type-0 entries; nothing to convert")
        elif etype == 0xA:
            nflags, uid, lint = struct.unpack_from("<HIB", e, 2)
            if nmi is None:
                nmi = (nflags, lint)
                notes.append(f"NMI type 10: flags {nflags:#06x} LINT{lint} uid {uid:#x}")
        elif etype == 4:
            pid, nflags, lint = struct.unpack_from("<BHB", e, 2)
            if nmi is None:
                nmi = (nflags, lint)
                notes.append(f"NMI type 4: flags {nflags:#06x} LINT{lint} ProcessorId {pid:#x}")
        elif etype in (1, 2, 3):
            keep += e
            notes.append(f"kept type {etype} ({elen} bytes)")
        else:
            notes.append(f"dropped type {etype} ({elen} bytes)")
        off += elen

    if not cpus:
        raise SystemExit("no enabled x2APIC CPUs found")
    if bsp not in cpus:
        raise SystemExit(f"BSP APIC ID {bsp} is not an enabled CPU in this MADT: {cpus}")
    if nmi is None:
        nmi = (0x0005, 1)
        notes.append("no NMI entry in the MADT; using flags 0x0005, LINT1")
    flags, lint = nmi
    if nmi_flags is not None:
        flags = nmi_flags

    # P-cores are the APIC IDs that have an SMT sibling (pair differing by 1).
    pairs = {a for a in cpus if (a ^ 1) in cpus}
    bsp_is_p = bsp in pairs
    order = [bsp]
    if bsp_is_p:
        order.append(bsp ^ 1)
    order += sorted(a for a in cpus if a not in order and (a in pairs) == bsp_is_p)
    order += sorted(a for a in cpus if a not in order)
    assert sorted(order) == sorted(cpus)

    procs = bytearray()
    for uid in range(slots):
        if uid < len(order):
            procs += struct.pack("<BBBBI", 0, 8, uid, order[uid], 1)
        else:
            procs += struct.pack("<BBBBI", 0, 8, uid, 0xFF, 0)
    body = procs + keep + struct.pack("<BBBHB", 4, 6, 0xFF, flags, lint)
    table = header + body
    struct.pack_into("<I", table, 4, len(table))
    table[9] = 0
    table[9] = (-sum(table)) & 0xFF
    assert sum(table) & 0xFF == 0
    notes.insert(0, f"{len(order)} enabled CPUs -> type-0: " + ", ".join(f"uid {u} apic {a:#x}" for u, a in enumerate(order)))
    notes.insert(1, f"length {length} -> {len(table)}, checksum {table[9]:#04x}, NMI flags {flags:#06x} LINT{lint}")
    return bytes(table), notes


if __name__ == "__main__":
    args = sys.argv[1:]
    bsp = None
    nmi_flags = None
    pos = []
    i = 0
    while i < len(args):
        if args[i] == "--bsp":
            bsp = int(args[i + 1], 0); i += 2
        elif args[i] == "--nmi-flags":
            nmi_flags = int(args[i + 1], 0); i += 2
        else:
            pos.append(args[i]); i += 1
    if len(pos) != 2:
        raise SystemExit(__doc__)
    src = open(pos[0], "rb").read()
    if bsp is None:
        # first enabled type-9 entry is the BSP on this firmware
        off = 44
        while off < len(src):
            t, l = src[off], src[off + 1]
            if t == 9 and struct.unpack_from("<I", src, off + 8)[0] & 1:
                bsp = struct.unpack_from("<I", src, off + 4)[0]
                break
            off += l
    table, notes = convert(src, bsp, nmi_flags)
    open(pos[1], "wb").write(table)
    print("\n".join(notes))
