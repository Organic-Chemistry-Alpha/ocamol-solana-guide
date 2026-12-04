# OCAMOL on Mainnet and payment at checkout

[Polski](OCAMOL-MAINNET.pl.md) · [Mint in Solana Explorer](https://explorer.solana.com/address/6UCbaF2wP14nsJGMvuE9Q3jW5vGgzQaz4SPBHXCphmgZ)

**Checked on 4 December 2026.** Organic Chemistry Alpha Coin runs on Solana Mainnet under Token-2022. Both transactions pictured below have finalized. One issued the token and the other moved it between project wallets. A merchant also needs to match a transfer to a specific order before accepting it as payment.

## Image 2. Token profile and transaction history

![Full-height Solana Explorer screenshot showing the OCAMOL profile, a supply of 600 million, six decimals and two successful transactions.](ocamol-explorer-history.webp)

The dark mobile view shows the Solana Explorer logo, a Mainnet selector displaying “CONNECTING”, a search control and a menu. A gold coin with an atom design appears beside the name Organic Chemistry Alpha Coin and the symbol OCAMOL. The “Verification” row contains two icons without a visible explanation. That row alone establishes neither an audit nor exchange listing or regulatory approval.

Below the Token-2022 Mint card are the History, Transfers, Metadata and Extensions tabs. History shows two entries marked “Success”, newest first. The table puts them in chronological order. The screenshot uses UTC. Full signatures, amounts and finality were checked separately through RPC.

| Event on 2 December 2026 | Time in UTC / Poland (CET) | Slot | On-chain action |
| --- | --- | ---: | --- |
| [Issuance](https://explorer.solana.com/tx/8hU6az9dfYbEuhSkqC3wsmyVBbmYA4567Z2CYoG2goYbdMbE1AaNxi7NtX7LQBk69QQ8wR5u3148HEQC5hshpM7) | 21:54:16 / 22:54:16 | 476,726,725 | Created an account with a seed and initialized the metadata pointer, mint and token metadata. The transaction ensured the associated token account existed, issued 600,000,000 OCAMOL with `MintToChecked` and executed `SetAuthority`. |
| [First transfer](https://explorer.solana.com/tx/2LLZCySBHPhgepGVRiKG8fBiMhqGQ6LVxqjAgQwHmVzzxbdmikZG4C4y5AcyRXBv4G9bMgvVZss75eBTJ1W7aiEm) | 22:25:08 / 23:25:08 | 476,735,336 | `CreateIdempotent` ensured the associated token account existed. `TransferChecked` moved 1,000,000 base units, exactly **1 OCAMOL**. |

## Image 3. Identifying the production token

![Close-up of the OCAMOL mint showing the shortened address 6UCba…phmgZ, Fixed Supply 600,000,000, Decimals 6 and the metadataPointer and tokenMetadata extensions.](ocamol-explorer-mint.webp)

The close-up shows the project header, “Verification” row, mint card and its refresh, data-view and download controls. The transaction history lies outside the frame.

| Explorer field | Meaning for checkout |
| --- | --- |
| Address · `6UCba…phmgZ` | Identifies the token. Pin the full mint **`6UCbaF2wP14nsJGMvuE9Q3jW5vGgzQaz4SPBHXCphmgZ`** in the gateway. Configure the merchant’s receiving address separately. |
| Fixed Supply · 600,000,000 | At the observed slot the supply was 600,000,000 and the mint authority was disabled. Holders can reduce supply by burning tokens. The supply figure does not establish a price or available liquidity. |
| Decimals · 6 | One base unit equals 0.000001 OCAMOL. Compare amounts as integer base units. |
| metadataPointer and tokenMetadata | The pointer identifies the same mint account as the location of the metadata. Metadata includes the name, symbol and URI. Identify the token using its network and full mint. |

**RPC check.** A finalized `getAccountInfo` read at slot 477,528,830 returned the Token-2022 program, a raw supply of `600000000000000` and 6 decimals. Mint and freeze authority were null. The metadata pointer authority was also null, while the metadata update authority remained set. `getSignatureStatuses` returned `finalized` and `err: null` for both signatures. The amounts were checked with `getTransaction`. [Token-2022 metadata](https://solana.com/developers/docs/tokens/extensions/metadata) · [Project verification scripts](https://github.com/Organic-Chemistry-Alpha/ocamol-solana-guide)

## Recommended pilot for the two stores

On 4 December organicchemistryalpha.com displayed a preview notice with orders and payments paused. LidocaineShop displayed a vacation notice. The OCAMOL/USDC section of the project dashboard reported no market data. The following terms are proposed for testing. [Project dashboard](https://organicchemistryalpha.com/ocamol/) · [LidocaineShop](https://lidocaineshop.com/)

| Site | First use | When to expand |
| --- | --- | --- |
| organicchemistryalpha.com | Test an optional “Pay with OCAMOL” method on staging for small orders. Display the gross EUR price, discount, shipping, token amount and quote expiry before opening a wallet. | After sales resume, start with a limited set of orders once payment, refund and accounting reconciliation tests pass. |
| lidocaineshop.com | While the site operates as a catalogue, show the token profile and a demo cart. An initial live flow could direct customers to a specific order at the main store, which would issue the amount and individual QR code. | When the site's own checkout resumes, reuse the integration with a separate store ID and receiving account. One transfer may settle only one order across both sites. |

**Pilot economics.** The proposed cap is **EUR 25 gross including shipping, assessed before discounts**. An order exactly at the cap is eligible. The **5%** discount applies to merchandise only. High-value equipment is excluded. For EUR 20 of goods plus EUR 5 shipping the customer would pay the equivalent of **EUR 24**. Use **0.001 USDC per OCAMOL** solely as a simulation input. A EUR-denominated order also needs a timestamped EUR/USDC conversion. If the required quote is unavailable or stale, stop issuing new payment requests. The staging liquidity budget is **0 USDC**. The technical tests require neither a liquidity pool nor a buyback promise.

**Customer flow.** WooCommerce creates a pending order and saves the store, gross amount and currency, discount, timestamped conversion rate, token amount in base units, recipient account and unique random reference. The customer sees a QR code or wallet link, the network, recipient, total, expiry and who pays the SOL network fee. Test both QR and mobile links with a wallet that supports Token-2022.

**When to fulfil.** The backend reads the transaction through RPC and checks Mainnet, Token-2022, the full mint, the receiving token account and owner, the expected net credit and the order reference. Require a successful `finalized` transaction. Atomically claim the signature for one order across both stores and then invoke WooCommerce `payment_complete()` idempotently. Reprocessing the same signature must recover the recorded outcome without dispatching a second order. [Solana payment verification](https://solana.com/developers/docs/payments/accept-payments/verification-tools) · [WooCommerce payment gateways](https://developer.woocommerce.com/docs/features/payments/payment-gateway-api)

**Before the first sale.** Use a separate test token or a simulation on staging. Allow only the production mint above on Mainnet. Test carts below the cap, at EUR 25 including shipping and above the cap, plus high-value equipment. Cover a wrong mint, underpayment, overpayment, late payment, a signature resubmitted at the other store and a refund. Route exceptions to manual reconciliation. For a refund, verify the recipient address, retain the original EUR value and link the refund signature to the order. Keep refund-signing keys outside WordPress.

**Launch decision.** Identify the seller that accepts the token on each domain, how a customer obtains it, who funds discounts and delivery, and how taxes and refunds will be recorded. Set an aggregate EUR exposure cap across both stores since many small orders can pass an individual cap. MiCA classification depends on the token holder's rights and how it is offered. Two domains and merchant acceptance alone do not establish an exemption. Assess the specific arrangement before a public offering, exchange launch or promise of redemption at a fixed rate. [MiCA, Articles 3 and 4](https://eur-lex.europa.eu/eli/reg/2023/1114/oj)
