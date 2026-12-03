#!/usr/bin/env bash
# Termux: bash verify-transactions.sh mainnet
set -euo pipefail
source "$(dirname "$0")/rpc.sh"
use_profile "$@"

verify_event() {
  local event=$1 signature=$2 params
  params=$(jq -nc --arg sig "$signature" \
    '[$sig,{encoding:"jsonParsed",commitment:"finalized",maxSupportedTransactionVersion:0}]')
  rpc getTransaction "$params" |
    jq -e --arg sig "$signature" --arg event "$event" --arg network "$network" \
          --arg program "$token_program" --arg mint "$mint" --arg treasury "$treasury" \
          --arg source "$treasury_ata" --arg destination "$recipient_ata" '
      if .transaction.signatures[0] != $sig or (.meta|type) != "object"
         or (.meta|has("err")|not) or .meta.err != null then
        error("Brak zgodnej, udanej transakcji.")
      else
        [.transaction.message.instructions[] | select(.programId == $program) | .parsed] as $ix |
        (if $event == "emisja" then
           any($ix[]; .type == "mintToChecked" and .info.mint == $mint and .info.account == $source
             and .info.tokenAmount.amount == "600000000000000" and .info.tokenAmount.decimals == 6)
         else
           any($ix[]; .type == "transferChecked" and .info.mint == $mint and .info.authority == $treasury
             and .info.source == $source and .info.destination == $destination
             and .info.tokenAmount.amount == "1000000" and .info.tokenAmount.decimals == 6)
         end) as $matches |
        if $matches then
          {profil:$network, operacja:$event, status:"finalized", podpis:$sig, slot,
           czas_UTC:(.blockTime | if . == null then null else todateiso8601 end),
           oplata_lamporty:.meta.fee, kwota_OCAMOL:(if $event == "emisja" then "600000000" else "1" end)}
        else error("Sfinalizowana transakcja nie zawiera oczekiwanej instrukcji OCAMOL.") end
      end'
}

network=$1
verify_event emisja "$issuance"
verify_event przelew "$transfer"
