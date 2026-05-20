package main

import (
	"fmt"
	"io"
	"net/http"
	"strings"
)

func main() {

	url := "https://platform.qubrid.com/v1/audio/generations"

	payload := strings.NewReader("{\n  \"model\": \"qwen3-tts-flash\",\n  \"text\": \"Today is a wonderful day to build something people love!\",\n  \"voice\": \"Cherry\",\n  \"language_type\": \"Auto\"\n}")

	req, _ := http.NewRequest("POST", url, payload)

	req.Header.Add("Authorization", "Bearer <token>")
	req.Header.Add("Content-Type", "application/json")

	res, _ := http.DefaultClient.Do(req)

	defer res.Body.Close()
	body, _ := io.ReadAll(res.Body)

	fmt.Println(string(body))

}
