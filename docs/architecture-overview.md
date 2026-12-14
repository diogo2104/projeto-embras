# Arquitetura e escopo técnico

## Organização do código

frontend/src/app/core/services: clientes HTTP; backend/config/routes.rb: rotas; controllers e models Rails: publicidade e estados; db/schema.rb: tabelas e relacionamentos.

## Fluxo de execução

```text
Angular --> proxy /api --> Rails --> PostgreSQL; Rails --> Active Storage
```

## Estado da implementação

CRUD de publicidades, associação de estados e imagens. PR #9 propõe validações e CORS. Autorização e concorrência ainda não homologadas.

A descrição considera a branch principal e identifica separadamente propostas em revisão. Um pull request não comprova que uma alteração foi integrada ou testada.

## Validação para entrega

npm ci e npm run build no frontend; bundle exec rails test no backend com PostgreSQL descartável; verificar uploads e encerramento. Nunca testar contra banco comercial.

## Decisões de manutenção

Preservar compatibilidade e arquivos de usuários, revisar alterações por pull request quando houver impacto funcional e registrar somente resultados de testes efetivamente executados. Não incluir credenciais, dados de clientes ou artefatos de produção no repositório.
