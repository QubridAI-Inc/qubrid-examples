import requests

url = "https://platform.qubrid.com/v1/chat/completions"

payload = {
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
    "stream": True
}
headers = {
    "Authorization": "Bearer <token>",
    "Content-Type": "application/json"
}

response = requests.post(url, json=payload, headers=headers)

print(response.text)
