// Browser speech is started only by an explicit tap. Never submit a transcript.
window.nivaraSpeech = (() => {
  const Recognition = window.SpeechRecognition || window.webkitSpeechRecognition;
  let current;
  function cancel() {
    window.speechSynthesis?.cancel();
    const old = current;
    current = undefined;
    old?.recognizer.abort();
  }
  return {
    available: Boolean(Recognition),
    cancel,
    listen(question) {
      cancel();
      const utterance = new SpeechSynthesisUtterance(question);
      utterance.lang = "en-IN";
      utterance.rate = 0.85;
      window.speechSynthesis.speak(utterance);
    },
    start() {
      cancel();
      const recognizer = new Recognition();
      recognizer.lang = "en-IN";
      recognizer.interimResults = true;
      const session = { recognizer, text: "", ended: false };
      session.result = new Promise(resolve => {
        recognizer.onresult = event => {
          session.text = event.results[0][0].transcript.trim();
        };
        recognizer.onerror = () => { session.ended = true; resolve(""); };
        recognizer.onend = () => { session.ended = true; resolve(session.text); };
      });
      current = session;
      recognizer.start();
    },
    async stop() {
      const session = current;
      if (!session) return "";
      if (!session.ended) session.recognizer.stop();
      const value = await Promise.race([
        session.result, new Promise(resolve => setTimeout(() => resolve(""), 6000))
      ]);
      if (current !== session) return "";
      cancel();
      return value;
    }
  };
})();
