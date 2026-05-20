import requests

url = "https://platform.qubrid.com/api/v1/qubridai/audio/transcribe"

files = { "file": ("example-file", open("example-file", "rb")) }
payload = { "model": "openai/whisper-large-v3" }
headers = {"Authorization": "Bearer <token>"}

response = requests.post(url, data=payload, files=files, headers=headers)

print(response.text)
