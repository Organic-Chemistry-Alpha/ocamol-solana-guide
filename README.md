<p align="center">
  <a href="https://organicchemistryalpha.com/"><img src="./organic-chemistry-alpha-banner.svg" width="1600" alt="Organic Chemistry Alpha — przejdź do witryny"></a>
</p>

<p align="center">
  <a href="https://github.com/user-attachments/assets/45520884-6dec-4de6-835a-070d9e9fe9cc"><img src="./ocamol-mainnet.webp" width="960" alt="Organic Chemistry Alpha Coin — emisja 600 000 000 OCAMOL na Solana Mainnet. Otwórz film."></a>
</p>

<details>
<summary>Odtwórz film o emisji OCAMOL na Solana Mainnet (8 s)</summary>

https://github.com/user-attachments/assets/45520884-6dec-4de6-835a-070d9e9fe9cc

[Pobierz film MP4](./alphacoin-banner.mp4?raw=true)

</details>

<p align="center">
  <a href="./alphacoin-avatar.webp"><img src="./alphacoin-avatar.webp" width="384" alt="Animowana złota moneta OCAMOL z atomem"></a>
</p>

# OCAMOL na Solanie

**Jak stworzyć własny token lub monetę · Wydanie rozszerzone (PDF)**

- ⭐ [Polski (54 strony)](OCAMOL-PL.pdf)
- ⭐ [English (58 pages)](OCAMOL-EN.pdf)
- ⭐ [Deutsch (61 Seiten)](OCAMOL-DE.pdf)
- ⭐ [Українська (60 сторінок)](OCAMOL-UK.pdf)

[English guide](README.en.md) · [English PDF](OCAMOL-Termux-EN.pdf)

Organic Chemistry Alpha Coin (OCAMOL) to token projektu Organic Chemistry Alpha. To repozytorium dokumentuje dwie emisje próbne na Solana Devnet, produkcyjną emisję na Solana Mainnet oraz pierwszy przelew produkcyjny. Poradnik opisuje pracę na Androidzie w Termuxie. Do samodzielnego sprawdzenia wyników wystarczy połączenie z publicznym węzłem Solany.

**[Pobierz polski poradnik (PDF, 13 stron)](OCAMOL-Termux-PL.pdf)** · [Karta projektu](https://organicchemistryalpha.com/ocamol/)

[Zdjęcia z Solana Explorer, potwierdzenie emisji i przelewu oraz propozycja płatności w obu sklepach](OCAMOL-MAINNET.pl.md)

[Koszt odtworzenia OCAMOL i wdrożenia płatności w Polsce, Niemczech i USA](OCAMOL-COST.pl.md)

## Który OCAMOL jest produkcyjny?

| Sieć | Mint | Zastosowanie |
| --- | --- | --- |
| **Solana Mainnet** | `6UCbaF2wP14nsJGMvuE9Q3jW5vGgzQaz4SPBHXCphmgZ` | Produkcyjny OCAMOL |
| Solana Devnet A | `HVwZjeGfdsG54sQKJhrhNdhQ4dWBrF2xTKmnXm6p5AF6` | Pierwsza emisja testowa |
| Solana Devnet B | `64d6AdUiSyvh1KReQJt5uTr1bv1MRc75dkyEbBNLZGmy` | Test metadanych i logo |

**Emisja początkowa na Mainnet** wyniosła 600 000 000 OCAMOL, z precyzją sześciu miejsc po przecinku. Pierwotnie całość trafiła do skarbca. Po pierwszym przelewie skarbiec miał 599 999 999 OCAMOL, a drugi portfel 1 OCAMOL. To zapis stanu historycznego. Skrypt poniżej pobiera bieżącą podaż, uprawnienia i salda. [Mint Mainnet w Solana Explorer](https://explorer.solana.com/address/6UCbaF2wP14nsJGMvuE9Q3jW5vGgzQaz4SPBHXCphmgZ)

## Sprawdź w Termuxie

W świeżej sesji wykonaj kolejno poniższe polecenia. Skrypty odczytują publiczne dane. Działają bez hasła, klucza portfela, zakupu SOL i podpisywania transakcji.

```bash
pkg install git bash curl jq
git clone https://github.com/Organic-Chemistry-Alpha/ocamol-solana-guide.git
cd ocamol-solana-guide
bash verify-mint.sh mainnet
bash verify-transactions.sh mainnet
```

Dla pierwszej emisji testowej użyj argumentu `devnet-a`, a dla emisji z logo `devnet-b`. Status udanej transakcji to `finalized` z pustym polem błędu (`err: null`). Gdy publiczny węzeł ogranicza liczbę zapytań lub nie ma zapisu archiwalnego, sprawdź podpis w eksploratorze na właściwej sieci.

## Dowody z 2 grudnia 2026 r.

| Czas polski (CET) | Zdarzenie | Potwierdzenie |
| --- | --- | --- |
| 00:14:35 | Emisja Devnet A. Pierwszy mint miał puste URI i zamknięte prawo edycji metadanych. | [Transakcja A](https://explorer.solana.com/tx/5CbJu8tj6pRJhLm5fPX74jo1XLgrAZr5Ec5czt79p6ftYMBJJdzP3Zf97boxty1URviAu7vcivPF1qPFKB61rpAR?cluster=devnet) |
| 12:49:03 | Emisja Devnet B z adresem JSON dla logo. Instrukcje zapisano w transakcji, dokładna pierwotna komenda powłoki pozostaje nieustalona. | [Transakcja B](https://explorer.solana.com/tx/5yXMKy9j5p3zTvQskVD2Jn4mcqiFCpcyjsP9D3snbJ34Ddx6amkoiYJRccvua8gEdvVvp1tuar7jSuy8bDcmQaU8?cluster=devnet) |
| 22:54:16 | Emisja Mainnet. Płatnik wydał 0,004302680 SOL, w tym 0,000005 SOL opłaty sieciowej. Pozostała część pokryła depozyty dwóch kont. | [Emisja Mainnet](https://explorer.solana.com/tx/8hU6az9dfYbEuhSkqC3wsmyVBbmYA4567Z2CYoG2goYbdMbE1AaNxi7NtX7LQBk69QQ8wR5u3148HEQC5hshpM7) |
| 23:25:08 | Pierwszy produkcyjny przelew 1 OCAMOL ze skarbca do drugiego portfela. | [Przelew Mainnet](https://explorer.solana.com/tx/2LLZCySBHPhgepGVRiKG8fBiMhqGQ6LVxqjAgQwHmVzzxbdmikZG4C4y5AcyRXBv4G9bMgvVZss75eBTJ1W7aiEm) |

## Zastosowanie poradnika

Publiczne wydanie zawiera opis historycznych komend emisyjnych, procedurę zasilania Devnet przez Coinbase Developer Platform oraz odczyty działające na publicznych danych. Skrypty do podpisywania emisji były przygotowane dla konkretnych kluczy projektu. Repozytorium udostępnia skrypty weryfikacyjne, a nazwy dawnych paczek w PDF służą odtworzeniu przebiegu prac. [Coinbase Developer Platform Faucet](https://docs.cdp.coinbase.com/faucets/introduction/welcome)

Końcowa część poradnika przedstawia propozycje kolejnego etapu, m.in. głosowanie posiadaczy nad rozwojem sekcji naukowej i niezbywalną odznakę za zaakceptowaną recenzję. Ich opis jest projektem do przetestowania.

## Licencje / Licenses

Dokumentacja i autorskie teksty objaśniające w PDF wskazane w [LICENSE.txt](LICENSE.txt) są objęte CC BY 4.0. Wskazany własny kod wydawcy podlega MIT. Zakres obejmuje wyłącznie prawa wydawcy, z wyłączeniami dla katalogów, materiałów dostawców, cudzych treści, znaków i mediów opisanymi w tym pliku.

The original documentation and explanatory PDF prose identified in [LICENSE.txt](LICENSE.txt) are licensed under CC BY 4.0. The identified original publisher code is licensed under MIT. The scope covers only rights the publisher can grant, with the stated exclusions for catalogs, supplier materials, third-party content, brands and media.

