#!/usr/bin/env bash
# Termux: bash verify-mint.sh mainnet
set -euo pipefail
source "$(dirname "$0")/rpc.sh"
use_profile "$@"

# Jeden getMultipleAccounts odczytuje wszystkie trzy konta w tym samym slocie.
params=$(jq -nc --arg mint "$mint" --arg treasury "$treasury_ata" --arg recipient "$recipient_ata" \
  '[[$mint,$treasury,$recipient],{encoding:"jsonParsed",commitment:"finalized"}]')

rpc getMultipleAccounts "$params" |
  jq -e --arg mint "$mint" --arg program "$token_program" --arg network "$1" \
        --arg treasury "$treasury" --arg recipient "$recipient" '
    def info: .data.parsed.info;
    def token_balance($owner):
      if . == null then
        {status:"Brak konta we wskazanym slocie RPC", saldo_OCAMOL:null}
      elif (.owner == $program and .data.parsed.type == "account"
            and (info | .owner == $owner and .mint == $mint and .tokenAmount.decimals == 6)) then
        {wlasciciel:$owner, saldo_OCAMOL:info.tokenAmount.uiAmountString}
      else error("Konto tokenowe ma nieoczekiwany program, mint, precyzję lub właściciela.")
      end;

    . as $snapshot | .value[0] as $account | ($account|info) as $m |
    if $account == null then error("Brak konta mintu w odpowiedzi RPC.")
    elif ($account.owner != $program or $account.data.parsed.type != "mint" or $m.decimals != 6
          or ($m.isInitialized != true) or ($m | has("mintAuthority") and has("freezeAuthority") | not)
          or $m.mintAuthority != null or $m.freezeAuthority != null
          or (($m.supply | tonumber) > 600000000000000)) then
      error("Parametry mintu odbiegają od danych wdrożenia.")
    else
      {profil:$network, odczyt_UTC:(now|todateiso8601), slot:$snapshot.context.slot, mint:$mint,
       program:$account.owner, decimals:$m.decimals, podaz_jednostki_bazowe:$m.supply,
       podaz_poczatkowa_OCAMOL:"600000000", mintAuthority:$m.mintAuthority,
       freezeAuthority:$m.freezeAuthority, rozszerzenia:$m.extensions,
       konto_skarbca:($snapshot.value[1]|token_balance($treasury)),
       konto_odbiorcy_testu:($snapshot.value[2]|token_balance($recipient))}
    end'
