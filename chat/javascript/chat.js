const options = {
  method: 'POST',
  headers: {
    Authorization: 'Bearer <token>',
    'Content-Type': 'application/json'
  },
  body: JSON.stringify({
    model: 'openai/gpt-oss-120b',
    messages: [
      {
        role: 'user',
        content: 'Summarize this support ticket into bullet-point next steps for the agent.'
      }
    ],
    max_tokens: 4096,
    temperature: 0.7,
    top_p: 1,
    stream: true
  })
};

fetch('https://platform.qubrid.com/v1/chat/completions', options)
  .then(res => res.json())
  .then(res => console.log(res))
  .catch(err => console.error(err));
