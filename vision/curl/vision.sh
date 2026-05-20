#!/bin/bash

curl --request POST \
  --url https://platform.qubrid.com/v1/chat/completions \
  --header 'Authorization: Bearer <token>' \
  --header 'Content-Type: application/json' \
  --data '\
{\
  "model": "Qwen/Qwen3-VL-Plus",\
  "messages": [\
    {\
      "role": "user",\
      "content": [\
        {\
          "type": "text",\
          "text": "What is in this image? Describe the main elements."\
        },\
        {\
          "type": "image_url",\
          "image_url": {\
            "url": "https://cdn.britannica.com/61/93061-050-99147DCE/Statue-of-Liberty-Island-New-York-Bay.jpg"\
          }\
        }\
      ]\
    }\
  ],\
  "max_tokens": 16384,\
  "temperature": 0.1,\
  "top_p": 1,\
  "stream": true\
}\
'