const form = new FormData();
form.append('file', '<string>');
form.append('model', 'openai/whisper-large-v3');

const options = {method: 'POST', headers: {Authorization: 'Bearer <token>'}};

options.body = form;

fetch('https://platform.qubrid.com/api/v1/qubridai/audio/transcribe', options)
  .then(res => res.json())
  .then(res => console.log(res))
  .catch(err => console.error(err));
