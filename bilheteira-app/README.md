# Bilheteira

Base para experimentar uma aplicação de plantas de estádios. O projeto está dividido em dois serviços independentes:

- `frontend/`: React, TypeScript e Vite.
- `backend/`: Python e FastAPI.

A página inicial consulta um endpoint de exemplo para confirmar a ligação entre os dois. Ainda não há análise de imagens nem modelos instalados: é uma base para desenvolveres por cima.

## Requisitos

- Node.js 20.19+ ou 22.12+ e npm
- Python 3.10+

## Arrancar em desenvolvimento

No Windows, depois de instalar as dependências pela primeira vez, executa `start.bat` para abrir os dois servidores. Abre http://localhost:5173. Para os parar, executa `stop.bat`; este fecha as janelas de desenvolvimento da Bilheteira e os respetivos processos. Evita executar `start.bat` mais de uma vez em simultâneo.

Abre dois terminais nesta pasta.

**Terminal 1 — API**

```powershell
cd backend
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
python -m uvicorn app.main:app --reload --host 127.0.0.1 --port 8000
```

Se o PowerShell bloquear a ativação do ambiente, usa `.venv\Scripts\python.exe` diretamente em vez de `python` nos dois últimos comandos.

**Terminal 2 — frontend**

```powershell
cd frontend
npm install
npm run dev
```

Abre o endereço indicado pelo Vite, normalmente http://localhost:5173. O Vite encaminha pedidos `/api` para `http://127.0.0.1:8000`; a documentação interativa da API está em http://127.0.0.1:8000/docs.

No macOS/Linux, ativa o ambiente com `source .venv/bin/activate`.

## Pontos de partida

- `frontend/src/App.tsx`: interface inicial.
- `frontend/src/api.ts`: chamadas à API.
- `backend/app/main.py`: aplicação e rotas.

Para integrar um modelo local mais tarde, cria um serviço no backend e chama-o a partir de uma rota. Evita guardar fotografias ou ficheiros de modelos no repositório sem uma decisão explícita.
