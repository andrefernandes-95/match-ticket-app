import { useEffect, useState } from 'react'
import { getHealth } from './api'

function App() {
  const [message, setMessage] = useState('A ligar à API…')

  useEffect(() => {
    const controller = new AbortController()
    getHealth(controller.signal)
      .then((result) => setMessage(result.message))
      .catch((error: unknown) => {
        if (!controller.signal.aborted) {
          setMessage('API indisponível. Confirma que o servidor Python está a correr.')
          console.error(error)
        }
      })
    return () => controller.abort()
  }, [])

  return (
    <main>
      <p className="eyebrow">PROJETO INICIAL</p>
      <h1>Bilheteira</h1>
      <p>Uma base para construir o teu editor de estádios.</p>
      <section aria-label="Estado da API">
        <h2>Ligação ao backend</h2>
        <p role="status">{message}</p>
      </section>
      <p className="hint">Começa por editar <code>frontend/src/App.tsx</code> e <code>backend/app/main.py</code>.</p>
    </main>
  )
}

export default App
