#!/usr/bin/env bash
# Applique la configuration SERENIA au sous-module hbb_common (nom, serveur, clé).
# hbb_common est un sous-module partagé : on le modifie au moment de la compilation
# plutôt que de maintenir un deuxième fork.
set -euo pipefail

APP_NAME="${SERENIA_APP_NAME:-SERENIA}"
SERVER="${SERENIA_SERVER:-remote.serenia.art}"
KEY="${SERENIA_KEY:-fVqcxYxRFCiOCpOXy8epGwTObtUqhDgdQDgP5yT1YD0=}"
CONFIG="libs/hbb_common/src/config.rs"

replace() {
  local pattern="$1" replacement="$2"
  if ! grep -qE "$pattern" "$CONFIG"; then
    echo "::error::Motif introuvable dans $CONFIG : $pattern"
    exit 1
  fi
  sed -i -E "s|$pattern|$replacement|" "$CONFIG"
}

replace 'APP_NAME: RwLock<String> = RwLock::new\("RustDesk"\.to_owned\(\)\)' \
  "APP_NAME: RwLock<String> = RwLock::new(\"${APP_NAME}\".to_owned())"
replace 'RENDEZVOUS_SERVERS: &\[&str\] = &\["[^"]*"\]' \
  "RENDEZVOUS_SERVERS: \&[\&str] = \&[\"${SERVER}\"]"
replace 'RS_PUB_KEY: &str = "[^"]*"' \
  "RS_PUB_KEY: \&str = \"${KEY}\""

echo "Configuration SERENIA appliquée :"
grep -nE 'APP_NAME: RwLock|RENDEZVOUS_SERVERS:|RS_PUB_KEY:' "$CONFIG"
