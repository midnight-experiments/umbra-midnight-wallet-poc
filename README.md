# midnight-wallet on UmbraDB

A Midnight wallet normally gets its coins and balances from a midnight-indexer. The two examples here get them from an
[UmbraDB](https://github.com/midnightntwrk/umbradb) server instead: they use the official
[wallet SDK](https://www.npmjs.com/package/@midnightntwrk/wallet-sdk) with one more package, `wallet-sdk-umbradb-sync`.

Try it in the browser: https://preprod.midnight-wallet.umbradb.com

| Folder | What it is |
|---|---|
| [`terminal-cli-example`](terminal-cli-example) | A small console program: syncs your wallet and prints its balances |
| [`web-example`](web-example) | The web page behind the link above |

## Run the terminal example

You need Node 24. It uses the Preprod network and sends no transactions.

```bash
git clone https://github.com/midnight-experiments/umbra-midnight-wallet-poc.git
cd umbra-midnight-wallet-poc/terminal-cli-example
npm install
MNEMONIC_WALLET="your wallet words" npm start
```

## Use it in your own project

The package, how to install it and how to use it:
[`wallet-sdk-umbradb-sync`](https://github.com/midnight-experiments/midnight-wallet/tree/main/packages/umbradb-sync).
