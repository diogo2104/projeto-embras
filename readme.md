# Projeto Embras — Gerenciamento de Publicidades

Aplicação full stack desenvolvida como teste técnico para o Grupo Embras, com objetivo de gerenciar publicidades vinculadas a múltiplos estados.

## Funcionalidades
- Cadastro, edição, listagem e encerramento de publicidades.
- Upload e apresentação de imagens.
- Associação de publicidades a estados.

## Tecnologias
Angular, PrimeNG, Ruby on Rails, PostgreSQL e Docker Compose.

## Arquitetura
```text
Frontend Angular -> API Rails -> PostgreSQL
                         |
                         +-- armazenamento de imagens
```

## Execução local
Com Docker e Docker Compose instalados:

```sh
git clone https://github.com/diogo2104/projeto-embras.git
cd projeto-embras
docker compose up --build
```

- Frontend: http://localhost:4200
- Backend: http://localhost:3000

## Estrutura
- `frontend/`: aplicação Angular.
- `backend/`: API Rails, modelos, controllers, migrations e configuração.
- `docker-compose.yml`: serviços locais.

## Segurança
O ambiente Docker atual é de desenvolvimento. Não reutilize os valores de senha locais em produção. Configure segredos fora do Git, controle de acesso, TLS e armazenamento adequado de uploads antes de qualquer implantação pública.

## Estado
Demonstração técnica. Build, testes e fluxos completos devem ser validados no ambiente de destino.

**Autor:** Diogo Alessandro de Paula.

## Revisão técnica (branch de homologação)

- Respostas JSON para registros inexistentes, parâmetros ausentes e validações.
- Encerramento idempotente sob bloqueio do registro; exclusão só retorna sucesso quando efetiva.
- URLs relativas de imagens pressupõem o proxy Nginx/Vite para `/rails/`.
- Links de publicidade aceitam HTTP/HTTPS; uploads JPEG/PNG/WebP até 5 MB. Validar os arquivos reais no servidor e revisar os limites antes de integração.
- CORS é opt-in por `CORS_ALLOWED_ORIGINS` (origens separadas por vírgulas); o proxy same-origin não precisa de CORS.
- Frontend Docker usa `npm ci` e o lockfile versionado.

Antes de integrar, executar `bundle exec rails test` com banco PostgreSQL descartável e `npm ci && npm run build` no frontend. A validação de conflito de datas ainda necessita proteção contra concorrência no banco, e a API não possui autenticação/autorização homologadas. Não expor o CRUD a dados reais. As alterações foram propostas em branch separada.

## Configuração segura do Docker Compose (proposta em revisão)

Antes de executar `docker compose up --build`, defina `POSTGRES_PASSWORD` no ambiente do terminal ou em um arquivo `.env` local ignorado pelo Git. Use uma senha exclusiva e forte; não publique o valor. O Compose desta revisão rejeita senha ausente ou vazia. Exemplo para criar uma senha local (não cole a saída no Git): `openssl rand -hex 32`.

Em instalações existentes, alterar a variável não redefine automaticamente a senha do usuário no volume PostgreSQL. Faça backup e coordene a rotação da credencial no banco antes de alterar o ambiente; não remova volumes para corrigir autenticação. Esta mudança está sujeita à validação de inicialização e conexão com Docker/PostgreSQL.
