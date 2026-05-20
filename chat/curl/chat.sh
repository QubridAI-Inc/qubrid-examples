#!/bin/bash

curl --request POST \
  --url https://platform.qubrid.com/v1/chat/completions \
  --header 'Authorization: Bearer <token>' \
  --header 'Content-Type: application/json' \
  --data '
{
  "model": "openai/gpt-oss-120b",
  "messages": [
    {
      "role": "user",
      "content": "Summarize this support ticket into bullet-point next steps for the agent."
    }
  ],
  "max_tokens": 4096,
  "temperature": 0.7,
  "top_p": 1,
  "stream": true
}
'