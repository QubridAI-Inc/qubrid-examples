import requests

url = "https://platform.qubrid.com/v1/audio/generations"

payload = {
    "model": "qwen3-tts-flash",
    "text": "Today is a wonderful day to build something people love!",
    "voice": "Cherry",
    "language_type": "Auto"
}
headers = {
    "Authorization": "Bearer <token>",
    "Content-Type": "application/json"
}

response = requests.post(url, json=payload, headers=headers)

print(response.text)
