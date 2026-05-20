package main

import (
	"fmt"
	"io"
	"net/http"
	"strings"
)

func main() {

	url := "https://platform.qubrid.com/v1/chat/completions"

	payload := strings.NewReader(`{
  "model": "Hunyuan/Hunyuan-OCR-1B",
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "Extract all text from this image and preserve the layout structure."
        },
        {"type": "image_url", "image_url": {"url": "https://example.com/document.png"}}
      ]
    }
  ],
  "max_tokens": 8192,
  "temperature": 0.1,
  "top_p": 1,
  "stream": false
}`)

	req, _ := http.NewRequest("POST", url, payload)

	req.Header.Add("Authorization", "Bearer <token>")
	req.Header.Add("Content-Type", "application/json")

	res, _ := http.DefaultClient.Do(req)

	defer res.Body.Close()
	body, _ := io.ReadAll(res.Body)

	fmt.Println(string(body))

}
