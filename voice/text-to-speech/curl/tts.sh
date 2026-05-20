#!/bin/bash

curl --request POST \
  --url https://platform.qubrid.com/v1/audio/generations \
  --header 'Authorization: Bearer <token>' \
  --header 'Content-Type: application/json' \
  --data '
{
  "model": "qwen3-tts-flash",
  "text": "Today is a wonderful day to build something people love!",
  "voice": "Cherry",
  "language_type": "Auto"
}
'