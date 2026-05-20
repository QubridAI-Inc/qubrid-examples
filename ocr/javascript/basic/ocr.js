const options = {
  method: 'POST',
  headers: {Authorization: 'Bearer <token>', 'Content-Type': 'application/json'},
  body: JSON.stringify({
    model: 'Hunyuan/Hunyuan-OCR-1B',
    messages: [
      {
        role: 'user',
        content: [
          {
            type: 'text',
            text: 'Extract all text from this image and preserve the layout structure.'
          },
          {type: 'image_url', image_url: {url: 'https://example.com/document.png'}}
        ]
      }
    ],
    max_tokens: 8192,
    temperature: 0.1,
    top_p: 1,
    stream: false
  })
};

fetch('https://platform.qubrid.com/v1/chat/completions', options)
  .then(res => res.json())
  .then(res => console.log(res))
  .catch(err => console.error(err));
