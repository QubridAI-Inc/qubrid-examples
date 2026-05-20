#!/bin/bash

curl --request POST \
  --url https://platform.qubrid.com/api/v1/qubridai/audio/transcribe \
  --header 'Authorization: Bearer <token>' \
  --header 'Content-Type: multipart/form-data' \
  --form file='@example-file' \
  --form model=openai/whisper-large-v3
