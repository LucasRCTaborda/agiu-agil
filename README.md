# ⚡ Agiu Ágil — App Mobile Flutter

> Framework de Gestão Ágil para Trabalhos Acadêmicos  
> Multiplataforma: **Android** & **iOS** (Beta)

---

## 📋 Visão Geral

O **Agiu Ágil** é um app mobile que adapta princípios das metodologias ágeis (Scrum + Kanban) ao contexto educacional. Permite que estudantes organizem trabalhos em grupo com clareza de papéis, acompanhamento de tarefas e avaliação transparente.

### Papéis do Sistema
| Papel | Descrição | Acesso |
|-------|-----------|--------|
| **Estudante** | Executa tarefas e colabora | Dashboard pessoal, tarefas, chat |
| **Gestor do Projeto** | Organiza, distribui e acompanha | Criar projetos, atribuir tarefas, votação |
| **Professor** | Visualiza, analisa e avalia | Analytics, relatórios, participação |

---

## 🚀 Status Atual

**MVP em desenvolvimento** — 17 Casos de Uso planejados

| Fase | Progress | Descrição |
|------|----------|-----------|
| **Autenticação** | ✅ 100% | Login com e-mail + Google Sign In |
| **Dashboard** | ✅ 100% | Home screen com tarefas e projetos |
| **Projetos** | ⏳ 0% | Criar, listar, gerenciar membros |
| **Tarefas** | ⏳ 0% | CRUD, status, prioridades, tópicos |
| **Chat** | ⏳ 0% | Grupo + privado, mensagens em tempo real |
| **Progresso** | ⏳ 0% | Analytics para gestor e professor |

---

## 📱 Casos de Uso (User Stories)

### ✅ Épico 1 — Autenticação
- **US01** ✅ Login com e-mail/senha + Google → `login_screen.dart`

### ⏳ Épico 2 — Criação de Projeto
- **US02** Criar projeto → `project/create_project_screen.dart`

### ⏳ Épico 3 — Definição de Equipe e Papéis
- **US03** Votação do gestor → `project/project_members_screen.dart`
- **US04** Adicionar membros → `project/project_members_screen.dart`

### ⏳ Épico 4 — Comunicação
- **US05** Chat do grupo (público) → `chat/group_chat_screen.dart`
- **US06** Chat privado (1:1) → `chat/private_chat_screen.dart`

### ⏳ Épico 5 — Planejamento de Tarefas
- **US07** Criar tarefas → `task/create_task_screen.dart`
- **US08** Dividir tarefas por tópicos → `task/topic_management_screen.dart`
- **US09** Disponibilizar tarefas para "pull" → `task/task_list_screen.dart`

### ✅ Épico 6 — Execução do Trabalho
- **US10** ✅ Visualizar minhas tarefas → `home_screen.dart`
- **US11** Atualizar status da tarefa → `task/task_detail_screen.dart`
- **US12** Escolher tarefa por interesse → `task/task_list_screen.dart`
- **US13** Visualizar versão principal → `project/project_detail_screen.dart`
- **US14** Interagir no chat → `chat/group_chat_screen.dart`

### ✅ Épico 7 — Acompanhamento e Avaliação
- **US15** ✅ Visualizar status geral (gestor) → `home_screen.dart`
- **US16** Visualizar progresso do grupo (professor) → `progress/analytics_screen.dart`
- **US17** Ver quem entregou o quê → `progress/analytics_screen.dart`

---

## 🎨 Design System

O app segue o **design system** do **Agil Workspace** (Figma mockups):

### Temas
| Tema | Uso | Background | Aplicado |
|------|-----|------------|----------|
| **Dark** (padrão) | Telas principais, dashboard, tarefas | `#0D0D1A` | ✅ |
| **Light** | Formulários, onboarding, votação | `#F2F2F5` | ⏳ |

### Paleta de Cores
- 🔵 **Azul primário:** `#2979FF` — ações, foco, progresso
- 🟢 **Verde:** `#00C853` — sucesso, concluído, disponível
- 🟠 **Laranja:** `#FF6B35` — oculto, alertas
- 🔴 **Vermelho:** `#FF3D3D` — alta prioridade, erro

### Componentes
- BorderRadius padrão: `16px` (rounded)
- Tipografia: **Inter** (Google Fonts)
- Bottom navigation: 4 abas (Home, Tarefas, Equipe, Perfil)
- Responsivo: Mobile first (412px+)

---

## 🛠️ Stack Tecnológica

### Frontend Mobile
```
Flutter 3.41.6 (Dart 3.x)
├── google_sign_in         # Autenticação Google
├── flutter_bloc           # Gerenciamento de estado (planejado)
├── go_router              # Navegação declarativa
├── dio + retrofit         # Chamadas HTTP / REST (planejado)
├── get_it                 # Injeção de dependências (planejado)
├── shared_preferences     # Cache local (planejado)
├── flutter_secure_storage # Tokens seguros (planejado)
├── google_fonts           # Tipografia Inter
└── lottie                 # Animações (planejado)
```

### Backend (Repositório Separado)
```
Spring Boot 3 (Java 17+)
├── Arquitetura Limpa
├── Spring Security + JWT
├── Spring Data JPA
├── Swagger / OpenAPI 3
├── PostgreSQL
└── Docker
```

---

## 📁 Estrutura do Projeto

```
agiu_agil/
├── lib/
│   ├── core/
│   │   ├── constants/app_colors.dart
│   │   ├── models/
│   │   │   ├── user_model.dart
│   │   │   ├── project_model.dart
│   │   │   ├── task_model.dart
│   │   │   ├── chat_model.dart
│   │   │   └── topic_model.dart
│   │   ├── services/
│   │   │   └── google_auth_service.dart
│   │   ├── mock/
│   │   │   └── mock_auth.dart
│   │   └── theme/app_theme.dart
│   ├── features/
│   │   ├── auth/screens/login_screen.dart (✅ US01)
│   │   ├── home/screens/home_screen.dart (✅ US10, US15)
│   │   ├── project/ (⏳ US02-US04, US13)
│   │   ├── task/ (⏳ US07-US09, US11-US12)
│   │   ├── chat/ (⏳ US05-US06, US14)
│   │   └── progress/ (⏳ US16-US17)
│   └── shared/widgets/
├── android/
├── ios/
├── pubspec.yaml
├── README.md (você está aqui!)
├── ARCHITECTURE.md (guia de extensão)
├── GOOGLE_SIGNIN_SETUP.md (configuração OAuth)
└── .gitignore
```

---

## 🚀 Como Rodar

### Pré-requisitos

1. **Flutter SDK** ≥ 3.41.6  
   → https://flutter.dev/docs/get-started/install

2. **Android/iOS SDK:**
   - Android: Android Studio + SDK 26+
   - iOS: Xcode 14+ (macOS)

### Instalação

```bash
# Clonar e navegar
git clone https://github.com/seu-repo/agiu-agil.git
cd agiu_agil

# Instalar dependências
flutter pub get

# Verificar ambiente
flutter doctor
```

### Executar

```bash
# Chrome (mais rápido para desenvolvimento)
flutter run -d chrome

# Android
flutter run -d android

# iOS (macOS)
flutter run -d iPhone
```

### Build Produção

```bash
# Android APK
flutter build apk --release

# Android App Bundle (Play Store)
flutter build appbundle --release

# iOS (macOS)
flutter build ios --release
```

---

## 🔐 Autenticação

### Email + Senha (Mock)
```
lucas@agiu.edu   / 123456
ana@agiu.edu     / 123456
carlos@agiu.edu  / 123456
mariana@agiu.edu / 123456
joao@agiu.edu    / 123456
```

### Google Sign In
Segue `GOOGLE_SIGNIN_SETUP.md` para configuração.

---

## 🏗️ Próximos Passos

### Curto prazo (Sprint 1-2)
- [ ] Tela de Projetos (criar, listar)
- [ ] Tela de Tarefas (CRUD, status)
- [ ] Tela de Membros (votação, adição)

### Médio prazo (Sprint 3-4)
- [ ] Chat grupo + privado (mensagens em tempo real)
- [ ] Tópicos para tarefas
- [ ] Progresso/Analytics (gestor)

### Longo prazo (Sprint 5+)
- [ ] Notificações (push)
- [ ] Relatórios PDF (professor)
- [ ] Integração com Google Drive
- [ ] Offline mode
- [ ] Testes automatizados

---

## 📚 Documentação

- **`ARCHITECTURE.md`** — Estrutura interna, padrões, como estender
- **`GOOGLE_SIGNIN_SETUP.md`** — Configuração OAuth 2.0

---

## 🔧 Variáveis de Ambiente

Crie `.env` na raiz (já está no `.gitignore`):

```env
API_BASE_URL=http://localhost:8080/api/v1
ENVIRONMENT=development
```

---

## 🧪 Testes

```bash
# Testes unitários
flutter test

# Testes de integração
flutter test integration_test/

# Cobertura
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
```

---

## 👥 Equipe

| Nome | Rol | Contato |
|------|-----|---------|
| Lucas Taborda | Frontend / Mobile | lucas@agiu.edu |
| Arildo Junior | Backend / Spring Boot | arildo@agiu.edu |
| Ariane Borges | Design / UX | ariane@agiu.edu |

---

## 📄 Licença

Projeto acadêmico desenvolvido no framework **Agiu Ágil** para fins educacionais.

---

<div align="center">
  <strong>⚡ Agiu Ágil</strong>  
  Transformando a Colaboração Acadêmica com Metodologias Ágeis
  <br><br>
  <a href="ARCHITECTURE.md">📖 Guia de Arquitetura</a> • 
  <a href="GOOGLE_SIGNIN_SETUP.md">🔐 Setup OAuth</a>
</div>
