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
            text: 'Extract all text from this document image while preserving the original layout, structure, and formatting.'
          },
          {type: 'image_url', image_url: {url: 'https://example.com/form.jpg'}}
        ]
      }
    ],
    max_tokens: 8192,
    temperature: 0.05,
    top_p: 1,
    stream: false
  })
};

fetch('https://platform.qubrid.com/v1/chat/completions', options)
  .then(res => res.json())
  .then(res => console.log(res))
  .catch(err => console.error(err));
