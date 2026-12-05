# What would it cost to recreate OCAMOL?

[Polski](OCAMOL-COST.pl.md) · [Project guide](README.en.md)

**Estimate as of 5 December 2026, excluding taxes.** A working budget for a Polish agency to recreate the documented project is **about PLN 30,000**, within an estimated range of **PLN 21,000–41,000**. This measures the cost of commissioning the work. Token price, market capitalization and actual project spending are separate measures.

## Token and documentation

OCAMOL uses an existing Solana token program. The scope covers the issuance of 600 million units with six decimal places, Devnet testing, Mainnet deployment and documentation handover. [Existing implementation](OCAMOL-MAINNET.en.md)

| Country and example agency | Listed USD/hour | Minimum project (USD) | Estimated cost | PLN equivalent |
|---|---:|---:|---:|---:|
| Poland · 4soft, Wrocław | 50–99 | 5,000 | PLN 21,000–41,000 | 21,000–41,000 |
| Germany · teonite, Berlin office | 100–149 | 10,000 | EUR 9,300–13,800 | 41,000–61,000 |
| USA · Solwey Consulting, Austin | 100–149 | 10,000 | USD 10,000–15,000 | 41,000–61,000 |

| Work item | Estimated team hours |
|---|---:|
| Issuance parameters, metadata, icon and authorities | 8–20 |
| Devnet and Mainnet, transfer tests and issuance verification | 12–28 |
| Repository, reproducible scripts and Polish/English Termux guide | 14–36 |
| Quality checks, handover and confirmation of who controls each authority | 6–16 |
| **Total** | **40–100** |

Rates and project minimums come from the agencies’ Clutch listings. Hours are estimates for this comparison. Each endpoint uses the greater of the time-based cost and the agency minimum. Figures are rounded using the 4 December 2026 NBP rates of PLN 4.1175 per USD and PLN 4.4490 per EUR.

These are examples of individual agencies. Dreamers Inc. in Los Angeles lists USD 100–149/hour with a USD 25,000 minimum, about PLN 103,000. A smaller provider may accept a basic issuance for less. A binding price requires a supplier quote for an agreed scope.

## OCAMOL payments in two stores — additional work

The estimate assumes a shared WooCommerce plugin tested separately on organicchemistryalpha.com and lidocaineshop.com. The proposed scope includes a 5% discount, a cart value limit, exclusion of high-value equipment, verification of the on-chain recipient and amount, and protection against applying one transfer to two orders. Acceptance includes settling a test order in each store and rejecting a reused transaction.

| Additional 60–120 team hours | Poland | Germany | USA |
|---|---:|---:|---:|
| Integration and testing across both stores | PLN 12,000–49,000 | EUR 5,600–16,500 | USD 6,000–18,000 |

The payment budget assumes an extension of the engagement at hourly rates. A separate engagement may trigger an agency minimum. The largest uncertainty is how much existing code passes testing and can be reused. Automatic OCAMOL/USDC conversion, liquidity capital, an independent audit and legal services require separate budgets.

## Sources for rates, exchange rates and technology

- [4soft · Clutch](https://clutch.co/pl/developers/blockchain/smart-contract-development/wroclaw)
- [teonite · Clutch](https://clutch.co/de/developers/blockchain/smart-contract-development)
- [Solwey Consulting, Dreamers Inc. · Clutch](https://clutch.co/us/developers/blockchain/smart-contract-development)
- [NBP · 236/A/NBP/2026 · 2026-12-04](https://rss.nbp.pl/kursy/TabRss.aspx?n=2026%2Fa%2F26a236)
- [Solana · Tokens](https://solana.com/docs/tokens)
