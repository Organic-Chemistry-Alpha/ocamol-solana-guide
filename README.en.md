# OCAMOL on Solana

**How to create your own token or native coin · Expanded edition (PDF)**

- ⭐ [Polski (54 strony)](OCAMOL-PL.pdf)
- ⭐ [English (58 pages)](OCAMOL-EN.pdf)
- ⭐ [Deutsch (61 Seiten)](OCAMOL-DE.pdf)
- ⭐ [Українська (60 сторінок)](OCAMOL-UK.pdf)

[English guide (PDF, 13 pages)](OCAMOL-Termux-EN.pdf) · [Polski](README.md) · [Polish PDF](OCAMOL-Termux-PL.pdf)

Organic Chemistry Alpha Coin (OCAMOL) is the token of the Organic Chemistry Alpha project. This repository documents its two Devnet issuances, its production issuance on Solana Mainnet and the first Mainnet transfer. The guide follows the original Android deployment in Termux. Anyone can verify the results using public Solana RPC data. [Project dashboard](https://organicchemistryalpha.com/ocamol/)

[Solana Explorer screenshots, verified issuance and transfer, and a proposed payment pilot for both stores](OCAMOL-MAINNET.en.md)

[Cost of recreating OCAMOL and integrating payments in Poland, Germany and the USA](OCAMOL-COST.en.md)

## Identify the production token

| Network | Mint address | Purpose |
| --- | --- | --- |
| **Solana Mainnet** | `6UCbaF2wP14nsJGMvuE9Q3jW5vGgzQaz4SPBHXCphmgZ` | Production OCAMOL |
| Solana Devnet A | `HVwZjeGfdsG54sQKJhrhNdhQ4dWBrF2xTKmnXm6p5AF6` | First test issuance |
| Solana Devnet B | `64d6AdUiSyvh1KReQJt5uTr1bv1MRc75dkyEbBNLZGmy` | Metadata and logo test |

The initial Mainnet supply was **600,000,000 OCAMOL**, with six decimal places. The treasury received the entire issuance. Immediately after the first transfer, it held 599,999,999 OCAMOL and the recipient held 1 OCAMOL. Use the scripts below for current balances and authorities. [Mainnet mint in Solana Explorer](https://explorer.solana.com/address/6UCbaF2wP14nsJGMvuE9Q3jW5vGgzQaz4SPBHXCphmgZ)

## Verify the records in Termux

Run these commands in a fresh session. The scripts read public data without a wallet, password, SOL balance or transaction signature from you.

```bash
pkg install git bash curl jq
git clone https://github.com/Organic-Chemistry-Alpha/ocamol-solana-guide.git
cd ocamol-solana-guide
bash verify-mint.sh mainnet
bash verify-transactions.sh mainnet
```

Replace `mainnet` with `devnet-a` or `devnet-b` to check a test issuance. A successful finalized transaction shows `finalized` and `err: null` in the RPC record. If a node rate-limits requests or lacks historical data, open the transaction signature in the explorer for that network. In the scripts’ Polish output, *emisja* means issuance, *przelew* means transfer and *opłata* means fee.

## Transaction evidence · 2 December 2026

| Time (CET, UTC+1) | Event | Explorer |
| --- | --- | --- |
| 00:14:35 | Devnet A issuance. The original mint had an empty URI and its metadata update authority was revoked. | [Issuance A](https://explorer.solana.com/tx/5CbJu8tj6pRJhLm5fPX74jo1XLgrAZr5Ec5czt79p6ftYMBJJdzP3Zf97boxty1URviAu7vcivPF1qPFKB61rpAR?cluster=devnet) |
| 12:49:03 | Devnet B issuance with a JSON URI for the logo. The transaction preserves the instructions. The original shell command is unknown. | [Issuance B](https://explorer.solana.com/tx/5yXMKy9j5p3zTvQskVD2Jn4mcqiFCpcyjsP9D3snbJ34Ddx6amkoiYJRccvua8gEdvVvp1tuar7jSuy8bDcmQaU8?cluster=devnet) |
| 22:54:16 | Mainnet issuance. The fee payer spent 0.004302680 SOL, including a network fee of 0.000005 SOL. The remainder funded two account deposits. | [Mainnet issuance](https://explorer.solana.com/tx/8hU6az9dfYbEuhSkqC3wsmyVBbmYA4567Z2CYoG2goYbdMbE1AaNxi7NtX7LQBk69QQ8wR5u3148HEQC5hshpM7) |
| 23:25:08 | First production transfer of 1 OCAMOL from the treasury to the second wallet. | [Mainnet transfer](https://explorer.solana.com/tx/2LLZCySBHPhgepGVRiKG8fBiMhqGQ6LVxqjAgQwHmVzzxbdmikZG4C4y5AcyRXBv4G9bMgvVZss75eBTJ1W7aiEm) |

## What the public guide covers

The PDF records the historical issuance commands, Devnet funding via Coinbase Developer Platform and public queries you can run today. The original signing packages were built for specific project keys. The repository distributes the read-only verification scripts. The PDF preserves the original signing prompts in Polish so they match the historical tools exactly. [Coinbase Developer Platform Faucet](https://docs.cdp.coinbase.com/faucets/introduction/welcome)

The final chapters describe proposals for future testing, including wallet-signed votes on the scientific section and a non-transferable badge for an accepted scientific review.
