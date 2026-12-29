#!/usr/bin/env bash
set -euo pipefail
here="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p "$here/pdf"
fetch() {
    local url="$1" name="$2" tmp
    tmp="$(mktemp "$here/pdf/.download.XXXXXX")"
    if curl --fail --silent --show-error --location --retry 2 --connect-timeout 15 --max-time 120 --proto '=https' --proto-redir '=https' --output "$tmp" "$url" && [[ "$(head -c 5 "$tmp")" == '%PDF-' ]]; then
        mv -f -- "$tmp" "$here/pdf/$name"
        printf 'Downloaded %s\n' "$name"
    else
        rm -f -- "$tmp"
        printf 'Failed to download a PDF from %s\n' "$url" >&2
        return 1
    fi
}
fetch 'https://www.st.com/resource/en/datasheet/vl53l5cx.pdf' 'VL53L5CX.pdf'
fetch 'https://look.ams-osram.com/m/7ec5bcc3e40679be/original/TCS3472-DS000390.pdf' 'TCS3472.pdf'
fetch 'https://documentation.espressif.com/esp32-wroom-32_datasheet_en.pdf' 'ESP32-WROOM-32.pdf'
fetch 'https://documentation.espressif.com/esp32-wroom-32e_esp32-wroom-32ue_datasheet_en.pdf' 'ESP32-WROOM-32E-32UE.pdf'
fetch 'https://www.kingbrightusa.com/images/catalog/spec/wp154a4sureqbfzgc.pdf' 'WP154A4SUREQBFZGC.pdf'
