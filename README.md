# GiroAtende

Sistema de organização da rotatividade de atendimento, com interface responsiva e perfis de acesso.

## Estrutura atual

- `index.html`: tela de autenticação conectada ao Supabase Auth.
- `supabase-config.js`: URL do projeto e chave **publishable** (chave pública destinada ao cliente web).
- `demo.html`: demonstração independente com dados fictícios no navegador.
- `database/initial-schema.sql`: estrutura inicial do banco.
- `database/migrations/20261216000002_auth_login_first_access_and_policy_cleanup.sql`: ajustes para primeiro acesso, índices e políticas de favoritos.

## Segurança

- Nunca colocar uma chave `sb_secret_*` ou `service_role` no navegador ou no repositório.
- O frontend utiliza somente a chave publishable do Supabase.
- Perfis e permissões são lidos do banco, não de campos editáveis pelo usuário.
- O cadastro público está desativado na interface; contas devem ser provisionadas por um administrador.
- A demonstração em `demo.html` usa apenas dados fictícios e armazenamento local; não representa escalas oficiais.

## Próximos passos

1. Provisionar a primeira conta administradora.
2. Configurar as URLs de confirmação e recuperação de e-mail no Supabase Auth.
3. Validar login e recuperação com uma conta de teste.
4. Conectar os módulos operacionais às tabelas com políticas RLS específicas.
