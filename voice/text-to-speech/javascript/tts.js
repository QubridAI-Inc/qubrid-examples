const options = {
  method: 'POST',
  headers: {Authorization: 'Bearer <token>', 'Content-Type': 'application/json'},
  body: JSON.stringify({
    model: 'qwen3-tts-flash',
    text: 'Today is a wonderful day to build something people love!',
    voice: 'Cherry',
    language_type: 'Auto'
  })
};

fetch('https://platform.qubrid.com/v1/audio/generations', options)
  .then(res => res.json())
  .then(res => console.log(res))
  .catch(err => console.error(err));
