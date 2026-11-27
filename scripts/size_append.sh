#!/bin/sh
# SPDX-License-Identifier: GPL-2.0-only
# Write the uncompressed input length modulo 2^32, least significant byte first.
set -eu
size=0
for input do
    bytes=$(wc -c < "$input")
    size=$((size + bytes))
done
for shift in 0 8 16 24; do
    byte=$(((size >> shift) & 255))
    printf '%b' "$(printf '\\%03o' "$byte")"
done
