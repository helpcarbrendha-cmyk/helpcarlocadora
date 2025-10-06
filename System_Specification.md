# Sistema de Gestão - Connect Proteções (MVP)

Documento gerado para Brendha — especificação funcional e técnica do MVP.
Inclui: esquema SQL, backend skeleton (Node/Express), frontend skeleton (React), CSV templates e instruções.

## Conteúdo incluído
- `mvp_schema.sql` - esquema PostgreSQL
- `backend/` - skeleton Node.js (index.js, package.json)
- `frontend/` - skeleton React (index.html, src/main.jsx, package.json)
- `templates/` - CSV templates para importação
- `README_Instructions.md` - passos para rodar localmente e próximos passos

## MVP Features
- CRUD veículos, check-in/check-out (rentals), quilometragem diária, despesas, relatórios básicos, alerts.
- Roles: admin, manager, operator, finance.

## Próximos passos recomendados
1. Provisionar um banco Postgres (ex.: Railway, Render, ElephantSQL, AWS RDS).
2. Implementar autenticação JWT + middleware RBAC.
3. Conectar backend ao DB (pg or Prisma).
4. Implementar uploads para S3 / storage.
5. Desenvolver frontend com autenticação e rotas.

