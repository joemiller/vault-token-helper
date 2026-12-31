#!/bin/bash

set -eou pipefail

path="$1"
# "-" makes an ad-hoc signature, which needs no certificate
cert="$2"

# sign
codesign -s "$cert" -i "vault-token-helper" "$path"

# display signature
codesign -v -d "$path"
