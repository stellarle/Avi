#!/bin/bash

WALLET_ADDRESS="0x1111C19F9D6494509fFdE74A37814579Fc55cCcC"
FAUCET_URL="https://jpvvaetqdxhezxuuwpcw.supabase.co/functions/v1/faucet-claim" 

echo "==============================="
echo " Auto Claim Faucet Aivora Protocol "
echo "==============================="

claim_faucet() {
    echo "Mengklaim faucet untuk alamat: $WALLET_ADDRESS"

    RESPONSE=$(curl -s -X POST "$FAUCET_URL" \
        -H "Content-Type: application/json" \
        -H "User -Agent: Mozilla/5.0" \
        -d "{\"address\": \"$WALLET_ADDRESS\"}")

    if [[ $RESPONSE == *"success"* || $RESPONSE == *"Txhash"* ]]; then
        echo "$(date) - Klaim berhasil ✅ - $RESPONSE"
    else
        echo "$(date) - Klaim gagal ❌ - $RESPONSE"
    fi
}

while true; do
    claim_faucet
    echo "Menunggu 4 jam sebelum klaim berikutnya..."
    sleep 14400  # 4 jam = 14400 detik
done