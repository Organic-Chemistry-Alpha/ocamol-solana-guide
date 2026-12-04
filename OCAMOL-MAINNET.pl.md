# OCAMOL na Mainnet i płatność w sklepie

[English](OCAMOL-MAINNET.en.md) · [Mint w Solana Explorer](https://explorer.solana.com/address/6UCbaF2wP14nsJGMvuE9Q3jW5vGgzQaz4SPBHXCphmgZ)

**Stan sprawdzony 4 grudnia 2026 r.** Produkcyjny Organic Chemistry Alpha Coin działa na Solana Mainnet w programie Token-2022. Oba pokazane niżej zdarzenia są sfinalizowane. Jedno dokumentuje emisję, drugie przelew między portfelami projektu. Potwierdzenie płatności za zakup wymaga dodatkowo powiązania przelewu z konkretnym zamówieniem.

## Zdjęcie 2. Karta tokena i historia dwóch transakcji

![Pełny pionowy zrzut Solana Explorer. Nad historią emisji i przelewu znajduje się karta OCAMOL z podażą 600 mln i precyzją sześciu miejsc.](ocamol-explorer-history.webp)

Na ciemnym ekranie widać logo Solana Explorer, wybór sieci Mainnet ze statusem interfejsu „CONNECTING”, wyszukiwanie i menu. Obok złotej monety z motywem atomu widnieją pełna nazwa i symbol OCAMOL. W wierszu „Verification” są dwie ikony bez objaśnienia ich znaczenia. Sam wiersz nie potwierdza audytu, listingu giełdowego ani statusu prawnego.

Pod kartą „Token-2022 Mint” znajdują się zakładki History, Transfers, Metadata i Extensions. Otwarta zakładka History pokazuje dwie pozycje „Success”, od najnowszej. Poniżej podano je w kolejności zdarzeń. Czas na obrazie to UTC. Pełne podpisy, kwoty i finalność sprawdzono niezależnie przez RPC.

| Zdarzenie z 2 grudnia 2026 r. | Czas UTC / w Polsce (CET) | Slot | Co wykonano |
| --- | --- | ---: | --- |
| [Emisja](https://explorer.solana.com/tx/8hU6az9dfYbEuhSkqC3wsmyVBbmYA4567Z2CYoG2goYbdMbE1AaNxi7NtX7LQBk69QQ8wR5u3148HEQC5hshpM7) | 21:54:16 / 22:54:16 | 476 726 725 | Utworzono konto z użyciem ziarna adresowego, zainicjalizowano wskaźnik metadanych, mint i metadane. Następnie zapewniono istnienie powiązanego konta tokenowego, wyemitowano 600 000 000 OCAMOL (`MintToChecked`) i wykonano `SetAuthority`. |
| [Pierwszy przelew](https://explorer.solana.com/tx/2LLZCySBHPhgepGVRiKG8fBiMhqGQ6LVxqjAgQwHmVzzxbdmikZG4C4y5AcyRXBv4G9bMgvVZss75eBTJ1W7aiEm) | 22:25:08 / 23:25:08 | 476 735 336 | Instrukcja `CreateIdempotent` zapewniła istnienie powiązanego konta tokenowego. `TransferChecked` przeniósł 1 000 000 jednostek bazowych, czyli dokładnie **1 OCAMOL**. |

## Zdjęcie 3. Jak rozpoznać produkcyjny OCAMOL

![Zbliżenie karty mintu OCAMOL. Widać skrót adresu 6UCba…phmgZ, Fixed Supply 600 000 000, Decimals 6 oraz rozszerzenia metadataPointer i tokenMetadata.](ocamol-explorer-mint.webp)

Powiększenie obejmuje nagłówek projektu, wiersz „Verification” oraz kartę mintu z przyciskami odświeżenia, widoku danych i pobrania. Historia transakcji znajduje się poza kadrem. Zestawienie pokazuje, które pola mają znaczenie przy płatności.

| Pole | Co oznacza dla sklepu |
| --- | --- |
| Address · `6UCba…phmgZ` | To identyfikator tokena. W konfiguracji bramki należy zapisać pełny mint **`6UCbaF2wP14nsJGMvuE9Q3jW5vGgzQaz4SPBHXCphmgZ`**. Odbiorcę wpłaty wskazuje się osobno. |
| Fixed Supply · 600 000 000 | Na odczytanym slocie podaż wynosiła 600 000 000, a prawo dodruku było wyłączone. Podaż może zmaleć wskutek spalenia tokenów. Sama liczba jednostek nie wyznacza kursu ani płynności. |
| Decimals · 6 | Najmniejsza jednostka to 0,000001 OCAMOL. Kwoty w bramce można porównywać jako liczby całkowite w jednostkach bazowych. |
| metadataPointer i tokenMetadata | Wskaźnik odsyła do metadanych na tym samym koncie mintu. Metadane zawierają m.in. nazwę, symbol i URI. Identyfikację tokena zapewnia para sieć + pełny mint. |

**Kontrola przez RPC.** Odczyt `getAccountInfo` z poziomem `finalized` zwrócił dane dla slotu 477 528 830, program Token-2022, podaż bazową `600000000000000` i precyzję 6. Uprawnienia do dodruku i zamrażania były puste. Uprawnienie do zmiany wskaźnika metadanych również było puste, natomiast uprawnienie do aktualizacji treści metadanych pozostawało ustawione. `getSignatureStatuses` zwrócił dla obu zdarzeń `finalized` i `err: null`. Kwoty sprawdzono w `getTransaction`. [Metadane Token-2022](https://solana.com/developers/docs/tokens/extensions/metadata) · [Skrypty odczytu projektu](https://github.com/Organic-Chemistry-Alpha/ocamol-solana-guide)

## Proponowany pilotaż w dwóch sklepach

4 grudnia organicchemistryalpha.com wyświetlała komunikat o trybie podglądu i wstrzymanych płatnościach. LidocaineShop informował o trybie wakacyjnym. Na karcie projektu w sekcji rynku OCAMOL/USDC widniał brak danych rynkowych. Poniższe warunki są propozycją dla testów. [Karta projektu](https://organicchemistryalpha.com/ocamol/) · [LidocaineShop](https://lidocaineshop.com/)

| Witryna | Pierwsze zastosowanie | Kiedy rozszerzyć |
| --- | --- | --- |
| organicchemistryalpha.com | Na stagingu przetestować dobrowolną metodę „Zapłać OCAMOL” dla małych zamówień. Pokazać cenę brutto w EUR, rabat, dostawę, liczbę tokenów i termin ważności oferty przed otwarciem portfela. | Po wznowieniu sprzedaży dopuścić ograniczoną grupę zamówień, dopiero gdy testy płatności, zwrotu i uzgodnienia z księgowością przejdą poprawnie. |
| lidocaineshop.com | W trybie katalogowym pokazać kartę tokena i demonstrację koszyka. Na pierwszym etapie można skierować klienta do właściwego zamówienia w sklepie głównym. Tam klient dostaje kwotę i indywidualny QR. | Po wznowieniu własnej kasy użyć tej samej logiki i osobnego identyfikatora sklepu oraz konta odbiorczego. Jedna wpłata może rozliczyć tylko jedno zamówienie w obu witrynach. |

**Warunki ekonomiczne testu.** Limit proponowany dla całego koszyka to **25 EUR brutto łącznie z dostawą, przed rabatem**. Koszyk równy limitowi kwalifikuje się. Rabat **5%** obejmuje wyłącznie towary, a drogie urządzenia są wyłączone. Dla towaru za 20 EUR i dostawy za 5 EUR klient zapłaci równowartość **24 EUR**. Założenie **0,001 USDC za OCAMOL** służy wyłącznie do symulacji. Dla cen w EUR kalkulacja wymaga również jawnego przelicznika EUR/USDC z czasem odczytu. Przy braku aktualnej wyceny bramka powinna wstrzymać wystawianie ofert. Pilotaż na stagingu ma budżet płynności **0 USDC**. Test techniczny nie wymaga tworzenia puli ani obietnicy odkupu.

**Przebieg zakupu.** WooCommerce tworzy zamówienie oczekujące i zapisuje domenę, kwotę brutto i walutę, rabat, przelicznik z czasem, kwotę w jednostkach bazowych, konto odbiorcze oraz losową, jednorazową referencję. Dopiero wtedy wyświetla QR albo link do kompatybilnego portfela. Klient widzi sieć, odbiorcę, kwotę, termin i informację, kto pokrywa opłatę w SOL. Link i QR należy sprawdzić w rzeczywistym portfelu obsługującym Token-2022, także na telefonie.

**Kiedy wydać towar.** Serwer odczytuje transakcję przez RPC i sprawdza Mainnet, program Token-2022, pełny mint, konto odbiorcze i jego właściciela, oczekiwaną kwotę netto wpływu oraz referencję danego zamówienia. Warunkiem rozliczenia jest udana transakcja o finalności `finalized`. Należy atomowo przypisać podpis do jednego zamówienia w obu sklepach i dopiero potem wywołać w WooCommerce `payment_complete()` w sposób odporny na ponowienie. Ponowny odczyt tego samego podpisu ma odtworzyć wynik bez ponownej realizacji. [Weryfikacja płatności w Solanie](https://solana.com/developers/docs/payments/accept-payments/verification-tools) · [Bramki WooCommerce](https://developer.woocommerce.com/docs/features/payments/payment-gateway-api)

**Przed pierwszą sprzedażą.** Na stagingu użyć oddzielnego tokena testowego lub symulacji, a w produkcji dopuścić tylko mint Mainnet podany powyżej. Sprawdzić koszyk poniżej limitu, dokładnie 25 EUR z dostawą, powyżej limitu i drogie urządzenie. Przetestować błędny mint, niedopłatę, nadpłatę, spóźnioną wpłatę, powtórne zgłoszenie podpisu w drugim sklepie i zwrot. Wyjątki skierować do ręcznego rozliczenia. Przy zwrocie potwierdzić adres odbiorcy, zachować kwotę pierwotnej sprzedaży w EUR i powiązać podpis zwrotu z zamówieniem. Klucz do podpisywania zwrotów powinien pozostawać poza WordPressem.

**Decyzja o uruchomieniu.** Przed publiczną ofertą sprzedawca powinien ustalić, kto przyjmuje token w każdej domenie, jak klient może go uzyskać, kto ponosi koszt rabatów i dostawy oraz jak dokumentowane są podatki i zwroty. Ustalić łączny limit ekspozycji w EUR dla obu sklepów, ponieważ pojedynczy limit 25 EUR pozwala na wiele małych zamówień. Kwalifikacja na gruncie MiCA zależy m.in. od praw posiadacza i sposobu oferowania. Dwie domeny ani sam fakt przyjęcia tokena za towar nie rozstrzygają o zastosowaniu wyjątku. Przed sprzedażą publiczną, uruchomieniem wymiany lub deklaracją stałego wykupu potrzebna jest osobna ocena konkretnego modelu. [MiCA, art. 3 i 4](https://eur-lex.europa.eu/eli/reg/2023/1114/oj)
