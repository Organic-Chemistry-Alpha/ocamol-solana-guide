# Wspólna konfiguracja publicznych odczytów. Wczytywana przez verify-*.sh.
use_profile() {
  if [[ $# != 1 ]]; then
    echo "Użycie: bash ${0##*/} mainnet|devnet-a|devnet-b" >&2
    return 2
  fi
  treasury=8c6QvemWpE5qVcoz1Qk9Upnf7NVVR6um6uDDdGiEJDix
  recipient=C4rNdeGKhQoFEcqkUjS3fTUytBvZ2kmwp3G2NamhQj1e
  token_program=TokenzQdBNbLqP5VEhdkAS6EPFLC1PHnBqCXEpPxuEb
  endpoint=https://api.devnet.solana.com
  case "$1" in
    mainnet)
      endpoint=https://api.mainnet-beta.solana.com
      mint=6UCbaF2wP14nsJGMvuE9Q3jW5vGgzQaz4SPBHXCphmgZ
      treasury_ata=GgyrjDUC89UoWMCg4qXzX1PLrH5n83HBsaSpiwweKwZp
      recipient_ata=GrFv65KkzR5Hx2zU1DhhY8KNfMSXtU4s71atFDNR4vHL
      issuance=8hU6az9dfYbEuhSkqC3wsmyVBbmYA4567Z2CYoG2goYbdMbE1AaNxi7NtX7LQBk69QQ8wR5u3148HEQC5hshpM7
      transfer=2LLZCySBHPhgepGVRiKG8fBiMhqGQ6LVxqjAgQwHmVzzxbdmikZG4C4y5AcyRXBv4G9bMgvVZss75eBTJ1W7aiEm
      ;;
    devnet-a)
      mint=HVwZjeGfdsG54sQKJhrhNdhQ4dWBrF2xTKmnXm6p5AF6
      treasury_ata=5z6sJbxLUcr55vLwAjyBS1mhuLQUvoqy7AJJ8UiNZ881
      recipient_ata=9SLJdPu7UnN3XTUGTcq5estzvqh3JAaw5TuPiNiPEJeW
      issuance=5CbJu8tj6pRJhLm5fPX74jo1XLgrAZr5Ec5czt79p6ftYMBJJdzP3Zf97boxty1URviAu7vcivPF1qPFKB61rpAR
      transfer=4jgUcKXvRQLcyAdBufMMZhg5xC5hgun7DdRiYnj5hLqM4fe86exa7F16B14E5cLf72Ya1NvR9HaKWApfG3nsNmFX
      ;;
    devnet-b)
      mint=64d6AdUiSyvh1KReQJt5uTr1bv1MRc75dkyEbBNLZGmy
      treasury_ata=D1fpHtrEyJnEoDGF265QkJTTXMoiH6hTpmLPhWCGbFw2
      recipient_ata=342csDqnYL5HnBuF7oP2XysnWeoNygFKVGzziKAKuNr3
      issuance=5yXMKy9j5p3zTvQskVD2Jn4mcqiFCpcyjsP9D3snbJ34Ddx6amkoiYJRccvua8gEdvVvp1tuar7jSuy8bDcmQaU8
      transfer=5U8E7xTGcU5wyniL16gGpLHRF9KFMg46jvGLQpWgkAjkrustp2TTzyBZha19SLYNY7BLMwogBbDLLxXEM4Wy7mM6
      ;;
    *)
      echo "Nieznany profil. Wybierz mainnet, devnet-a albo devnet-b." >&2
      return 2
      ;;
  esac
}

rpc() {
  local method=$1 params=$2
  jq -nc --arg method "$method" --argjson params "$params" \
    '{jsonrpc:"2.0",id:1,method:$method,params:$params}' |
    curl --silent --show-error --fail --max-time 25 --connect-timeout 8 \
      --retry 1 -H 'Content-Type: application/json' --data-binary @- "$endpoint" |
    jq -ce 'if .error then error(.error | tostring)
            elif .result == null then error("Brak wyniku w tym RPC. Sprawdź dostępność historii osobnym odczytem.")
            else .result end'
}
