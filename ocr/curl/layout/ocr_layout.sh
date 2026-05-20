#!/bin/bash

curl --request POST \
  --url https://platform.qubrid.com/v1/chat/completions \
  --header 'Authorization: Bearer <token>' \
  --header 'Content-Type: application/json' \
  --data '\
{\
  "model": "Hunyuan/Hunyuan-OCR-1B",\
  "messages": [\
    {\
      "role": "user",\
      "content": [\
        {\
          "type": "text",\
          "text": "Extract all text from this document image while preserving the original layout, structure, and formatting."\
        },\
        {\
          "type": "image_url",\
          "image_url": {\
            "url": "https://example.com/form.jpg"\
          }\
        }\
      ]\
    }\
  ],\
  "max_tokens": 8192,\
  "temperature": 0.05,\
  "top_p": 1,\
  "stream": false\
}\
'