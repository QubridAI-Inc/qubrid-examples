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
          "text": "Extract all text from this image and preserve the layout structure."\
        },\
        {\
          "type": "image_url",\
          "image_url": {\
            "url": "https://example.com/document.png"\
          }\
        }\
      ]\
    }\
  ],\
  "max_tokens": 8192,\
  "temperature": 0.1,\
  "top_p": 1,\
  "stream": false\
}\
'