#!/bin/sh
# Compiles `deposit.compact` (Compact 0.36.1: `compact update 0.36.1` first), checks the circuits' files against the hashes
# the Passport SDK publishes, names midnight-js 6.0.0's runtime in the compiled contract (`set-runtime.mjs` says why), and
# puts what a proof needs beside the page's other keys: contract/passport/build.sh
set -eu
cd "$(dirname "$0")"
compact compile +0.36.1 deposit.compact managed
shasum -a 256 -c circuits.sha256
node set-runtime.mjs managed
keys=../../web/public/keys/passport
mkdir -p "$keys"
for circuit in deposit_unshielded deposit_shielded; do
  cp "managed/keys/$circuit.prover" "managed/keys/$circuit.verifier" "managed/zkir/$circuit.bzkir" "$keys/"
done
