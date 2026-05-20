import requests

url = "https://platform.qubrid.com/v1/chat/completions"

payload = {
    "model": "Hunyuan/Hunyuan-OCR-1B",
    "messages": [
        {
            "role": "user",
            "content": [
                {
                    "type": "text",
                    "text": "Extract all text from this image and preserve the layout structure."
                },
                {
                    "type": "image_url",
                    "image_url": { "url": "https://example.com/document.png" }
                }
            ]
        }
    ],
    "max_tokens": 8192,
    "temperature": 0.1,
    "top_p": 1,
    "stream": False
}
headers = {
    "Authorization": "Bearer <token>",
    "Content-Type": "application/json"
}

response = requests.post(url, json=payload, headers=headers)

print(response.text)
