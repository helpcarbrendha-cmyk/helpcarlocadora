Instruções rápidas para rodar localmente (MVP scaffold)

BACKEND:
1. Instalar Node.js (v18+)
2. Entrar na pasta backend:
   cd backend
   npm install
3. Configurar sua conexão Postgres (setar DATABASE_URL no .env)
4. Executar:
   npm run dev

FRONTEND:
1. Usar Vite ou outro bundler. Arquivo inicial em frontend/.
2. Instalar dependências e iniciar (ex.: npm create vite@latest ...)
3. Ajustar chamadas à API para apontar ao backend.

IMPORTAÇÃO:
- Use os templates CSV em templates/ para importar veículos, leituras de km e despesas.

OBS:
- Os arquivos aqui são um scaffold inicial para acelerar o desenvolvimento. Ajustes necessários para produção.
