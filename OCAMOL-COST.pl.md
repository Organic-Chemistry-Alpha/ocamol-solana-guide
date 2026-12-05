# Ile kosztowałoby odtworzenie OCAMOL?

[English](OCAMOL-COST.en.md) · [Poradnik projektu](README.md)

**Szacunek na 5 grudnia 2026 r., bez podatków.** Roboczy budżet na zlecenie polskiej agencji odtworzenia obecnego projektu to **około 30 tys. zł**, w przedziale **21–41 tys. zł**. Przedmiotem wyceny jest usługa wykonawcy. Cena rynkowa tokena, kapitalizacja i faktyczne wydatki projektu to odrębne wielkości.

## Odtworzenie tokena i dokumentacji

OCAMOL korzysta z istniejącego programu tokenowego Solany. Zakres obejmuje odtworzenie emisji 600 mln jednostek z precyzją sześciu miejsc po przecinku, testy na Devnet, wdrożenie na Mainnet i przekazanie dokumentacji. [Opis istniejącego wdrożenia](OCAMOL-MAINNET.pl.md)

| Kraj i przykładowa agencja | Stawka katalogowa (USD/h) | Minimalny projekt (USD) | Koszt odtworzenia | W przeliczeniu na PLN |
|---|---:|---:|---:|---:|
| Polska · 4soft, Wrocław | 50–99 | 5 000 | 21–41 tys. zł | 21–41 tys. zł |
| Niemcy · teonite, biuro w Berlinie | 100–149 | 10 000 | 9,3–13,8 tys. EUR | 41–61 tys. zł |
| USA · Solwey Consulting, Austin | 100–149 | 10 000 | 10–15 tys. USD | 41–61 tys. zł |

| Etap | Szacowane roboczogodziny zespołu |
|---|---:|
| Parametry emisji, metadane, ikona i uprawnienia | 8–20 |
| Devnet i Mainnet, testy transferów i weryfikacja emisji | 12–28 |
| Repozytorium, odtwarzalne skrypty i poradnik PL/EN dla Termuxa | 14–36 |
| Kontrola jakości i przekazanie projektu wraz z potwierdzeniem uprawnień | 6–16 |
| **Łącznie** | **40–100** |

Stawki i minima pochodzą z profili agencji w Clutch. Liczbę godzin oszacowano na potrzeby tego porównania. Dla każdej granicy przedziału przyjęto większą z dwóch kwot: koszt godzinowy prac lub minimum agencji. Kwoty zaokrąglono według kursów NBP z 4 grudnia 2026 r. (1 USD = 4,1175 PLN, 1 EUR = 4,4490 PLN).

Przykłady dotyczą konkretnych firm. Dreamers Inc. z Los Angeles przy podobnej stawce 100–149 USD/h podaje minimum 25 tys. USD, czyli ok. 103 tys. zł. Mniejszy wykonawca może przyjąć prostą emisję za niższą kwotę. Wiążącą cenę ustala wykonawca po uzgodnieniu zakresu.

## Płatności OCAMOL w dwóch sklepach — dodatkowy etap

Kosztorys zakłada jedną wspólną wtyczkę WooCommerce i osobne testy na organicchemistryalpha.com oraz lidocaineshop.com. Proponowany zakres obejmuje rabat 5%, limit wartości koszyka, wyłączenie drogich urządzeń, sprawdzanie odbiorcy i kwoty przelewu na Solanie oraz zabezpieczenie przed przypisaniem tej samej transakcji do dwóch zamówień. Kryterium odbioru to poprawne rozliczenie zamówienia testowego w każdym sklepie i odrzucenie ponownie zgłoszonej transakcji.

| Dodatkowe 60–120 roboczogodzin | Polska | Niemcy | USA |
|---|---:|---:|---:|
| Wdrożenie i testy w obu sklepach | 12–49 tys. zł | 5,6–16,5 tys. EUR | 6–18 tys. USD |

Kwoty dla płatności dotyczą rozszerzenia umowy i wynikają ze stawki godzinowej. Przy oddzielnym zleceniu może obowiązywać minimum agencji. Największą niewiadomą jest zakres istniejącego kodu, który przejdzie testy i będzie można ponownie wykorzystać. Automatyczna wymiana OCAMOL na USDC, kapitał na płynność, niezależny audyt i obsługa prawna wymagają osobnego budżetu.

## Źródła stawek, kursów i opisu technologii

- [4soft · Clutch](https://clutch.co/pl/developers/blockchain/smart-contract-development/wroclaw)
- [teonite · Clutch](https://clutch.co/de/developers/blockchain/smart-contract-development)
- [Solwey Consulting, Dreamers Inc. · Clutch](https://clutch.co/us/developers/blockchain/smart-contract-development)
- [NBP · 236/A/NBP/2026 · 2026-12-04](https://rss.nbp.pl/kursy/TabRss.aspx?n=2026%2Fa%2F26a236)
- [Solana · Tokens](https://solana.com/docs/tokens)
