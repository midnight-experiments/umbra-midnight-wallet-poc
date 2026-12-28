# Terminal example

A console program that syncs your Preprod wallet from UmbraDB (`https://preprod.umbradb.com`), prints its addresses and
balances, and exits. It sends no transactions. All the code is in `index.mjs`.

In this folder, with Node 24:

```bash
npm install
MNEMONIC_WALLET="a b c d ..." npm start
```

To keep the words out of your shell's history, put the `MNEMONIC_WALLET="..."` line into a file named `.env` in this folder,
which git ignores, and run `npm start` alone.
