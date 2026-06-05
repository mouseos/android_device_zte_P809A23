#!/usr/bin/env python3
"""Append a legacy Qualcomm QCDT device-tree blob to a built Android boot/recovery
image and fix up the header.

ZTE ZTF32 (MSM8909) aboot is a 2015-era bootloader that reads the DTB from a
QCDT blob appended after the ramdisk, referenced by the legacy `dt_size` field at
header offset 0x28. TWRP 12.1's mkbootimg only knows the modern `--dtb` (header
v2) format the old aboot can't parse, so we post-process: append the QCDT blob
(page aligned), write dt_size, and recompute the boot id (SHA1 over
kernel|ksz|ramdisk|rsz|second|ssz|dt|dtsz) exactly as legacy mkbootimg --dt did.

Usage: repack_with_qcdt.py <in_boot.img> <qcdt.img> <out_boot.img>
"""
import struct, hashlib, sys


def main(inp, dtp, outp):
    d = bytearray(open(inp, "rb").read())
    if d[:8] != b"ANDROID!":
        sys.exit("not an Android boot image: " + inp)
    ksz, kaddr, rsz, raddr, ssz, saddr, tags, pgsz = struct.unpack("<8I", d[8:40])
    existing_dt = struct.unpack("<I", d[40:44])[0]
    if existing_dt:
        sys.exit("image already has dt_size=%d; refusing" % existing_dt)

    def pages(n):
        return (n + pgsz - 1) // pgsz

    o = pgsz
    kernel = d[o:o + ksz]; o += pages(ksz) * pgsz
    ramdisk = d[o:o + rsz]; o += pages(rsz) * pgsz
    second = d[o:o + ssz]; o += pages(ssz) * pgsz

    dt = open(dtp, "rb").read()
    if dt[:4] != b"QCDT":
        print("warning: dt blob does not start with QCDT magic", file=sys.stderr)
    dt_size = len(dt)

    # header up to (not including) dt_size, then patched dt_size, keep the rest
    d[40:44] = struct.pack("<I", dt_size)

    # recompute boot id (sha1), legacy mkbootimg --dt order
    sha = hashlib.sha1()
    for blob, sz in [(kernel, ksz), (ramdisk, rsz), (second, ssz), (dt, dt_size)]:
        sha.update(blob); sha.update(struct.pack("<I", sz))
    digest = sha.digest()
    d[576:576 + len(digest)] = digest  # id field (8 words); sha1 fills first 20B

    # rebuild: header page + padded kernel + padded ramdisk + padded second + dt(padded)
    out = bytearray()
    out += d[:pgsz]                                   # header (already patched)
    out += pad(kernel, pgsz)
    out += pad(ramdisk, pgsz)
    out += pad(second, pgsz)
    out += pad(dt, pgsz)
    open(outp, "wb").write(out)
    print("wrote %s  (%d bytes, dt_size=%d, id=%s)" %
          (outp, len(out), dt_size, digest.hex()))


def pad(b, pgsz):
    if len(b) % pgsz:
        b = bytes(b) + b"\x00" * (pgsz - (len(b) % pgsz))
    return bytes(b)


if __name__ == "__main__":
    if len(sys.argv) != 4:
        sys.exit(__doc__)
    main(*sys.argv[1:])
