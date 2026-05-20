import requests

url = "https://platform.qubrid.com/v1/chat/completions"

payload = {
    "model": "Qwen/Qwen3-VL-Plus",
    "messages": [
        {
            "role": "user",
            "content": [
                {
                    "type": "text",
                    "text": "What is in this image? Describe the main elements."
                },
                {
                    "type": "image_url",
                    "image_url": { "url": "https://cdn.britannica.com/61/93061-050-99147DCE/Statue-of-Liberty-Island-New-York-Bay.jpg" }
                }
            ]
        }
    ],
    "max_tokens": 16384,
    "temperature": 0.1,
    "top_p": 1,
    "stream": True
}
headers = {
    "Authorization": "Bearer <token>",
    "Content-Type": "application/json"
}

response = requests.post(url, json=payload, headers=headers)

print(response.text)
