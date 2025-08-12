# 📱 API de Rede Social com Dart 3.8.1

Este projeto é um **backend em Dart 3.8.1** para uma rede social moderna, com **autenticação**, **posts**, **chat em tempo real** e **stories** que desaparecem após 24 horas.  
A API foi construída utilizando **[Shelf](https://pub.dev/packages/shelf)** e integra-se diretamente com **PostgreSQL** (sem ORM), seguindo o **padrão de Arquitetura Limpa**.

---

## 🚀 Funcionalidades

- **Autenticação JWT**
  - Registro de usuários
  - Login seguro
  - Renovação de tokens

- **Posts**
  - Texto, imagem, vídeo e áudio
  - Curtidas e comentários
  - Posts públicos e privados

- **Chat em tempo real**
  - Conversas privadas e em grupo
  - Envio de texto, imagens, vídeos, áudios e arquivos
  - WebSocket para comunicação instantânea

- **Stories**
  - Publicações que expiram em 24h
  - Suporte para imagens, vídeos e textos curtos

---

## 🏗️ Arquitetura

O projeto segue **Clean Architecture**, separando responsabilidades em camadas:

```
bin/server.dart # Ponto de entrada da aplicação
lib/
├── core/ # Configurações, helpers, middlewares
├── features/
│ ├── auth/ # Autenticação
│ ├── posts/ # Publicações
│ ├── chat/ # Chat em tempo real
│ ├── stories/ # Stories
│ └── shared/ # Modelos e utilitários comuns
└── infrastructure/ # Conexão com banco de dados e adaptadores
```


**Princípios aplicados:**
- **Independência de Frameworks** — a lógica de negócio não depende diretamente do `shelf`.
- **Separação de camadas** — domínio, casos de uso, infraestrutura e interface são isolados.
- **Acesso ao PostgreSQL com Drift** — usando o `drift` para interagir diretamente com o banco de dados.

---

## 🛠️ Tecnologias e Pacotes

- [Dart 3.8.1](https://dart.dev/)
- [Shelf](https://pub.dev/packages/shelf) — Servidor HTTP
- [Shelf Router](https://pub.dev/packages/shelf_router) — Rotas
- [Shelf WebSocket](https://pub.dev/packages/shelf_web_socket) — Chat em tempo real
- [PostgreSQL](https://www.postgresql.org/) — Banco de dados relacional
- [postgres](https://pub.dev/packages/postgres) — Driver nativo para Dart
- [drift](https://pub.dev/packages/drift) — ORM para PostgreSQL
- [drift_postgres](https://pub.dev/packages/drift_postgres) — Adaptador para PostgreSQL
- [dotenv](https://pub.dev/packages/dotenv) — Variáveis de ambiente
- [dart_jsonwebtoken](https://pub.dev/packages/dart_jsonwebtoken) — Autenticação JWT
- [crypto](https://pub.dev/packages/crypto) — Hash e criptografia
- [tempoid](https://pub.dev/packages/tempoid) — Gerador de IDs