# 🏗️ Arquitetura do Agiu Ágil

Guia de como o projeto está estruturado e como estender as funcionalidades.

---

## 📂 Estrutura de Pastas

```
lib/
├── core/
│   ├── constants/
│   │   └── app_colors.dart           # Paleta de cores
│   ├── models/
│   │   ├── user_model.dart           # User + UserRole
│   │   ├── project_model.dart        # Project + ProjectStatus
│   │   ├── task_model.dart           # Task + TaskStatus + TaskPriority
│   │   ├── chat_model.dart           # ChatMessage, GroupChat, PrivateChat
│   │   └── topic_model.dart          # Topic (para dividir tarefas)
│   ├── services/
│   │   ├── google_auth_service.dart  # Google Sign In
│   │   └── (futuro) api_service.dart # Chamadas HTTP
│   ├── mock/
│   │   └── mock_auth.dart            # Mock de autenticação local
│   └── theme/
│       └── app_theme.dart            # ThemeData dark + light
├── features/
│   ├── auth/
│   │   └── screens/
│   │       └── login_screen.dart     # ✅ US01 - Login
│   ├── home/
│   │   └── screens/
│   │       └── home_screen.dart      # ✅ US10 + US15 - Dashboard
│   ├── project/
│   │   ├── screens/
│   │   │   ├── project_list_screen.dart
│   │   │   ├── project_detail_screen.dart
│   │   │   ├── create_project_screen.dart
│   │   │   └── project_members_screen.dart
│   │   └── widgets/
│   │       └── project_card.dart
│   ├── task/
│   │   ├── screens/
│   │   │   ├── task_list_screen.dart
│   │   │   ├── task_detail_screen.dart
│   │   │   ├── create_task_screen.dart
│   │   │   └── topic_management_screen.dart
│   │   └── widgets/
│   │       ├── task_card.dart
│   │       └── priority_badge.dart
│   ├── chat/
│   │   ├── screens/
│   │   │   ├── group_chat_screen.dart
│   │   │   ├── private_chat_screen.dart
│   │   │   └── conversation_list_screen.dart
│   │   └── widgets/
│   │       └── message_bubble.dart
│   ├── progress/
│   │   └── screens/
│   │       ├── progress_screen.dart (gestor)
│   │       └── analytics_screen.dart (professor)
│   └── profile/
│       └── screens/
│           └── profile_screen.dart
└── shared/
    └── widgets/
        ├── agiu_logo.dart
        ├── primary_button.dart
        ├── status_badge.dart
        └── (futuros) loading_indicator.dart
```

---

## 🔄 Casos de Uso Implementados

| US | Status | Descrição | Arquivo |
|----|--------|-----------|---------|
| **US01** | ✅ | Login com e-mail/senha + Google | `login_screen.dart` |
| **US02** | ⏳ | Criar projeto | `project/screens/create_project_screen.dart` |
| **US03** | ⏳ | Votação do gestor | `project/screens/project_members_screen.dart` |
| **US04** | ⏳ | Adicionar membros | `project/screens/project_members_screen.dart` |
| **US05** | ⏳ | Chat do grupo | `chat/screens/group_chat_screen.dart` |
| **US06** | ⏳ | Chat privado (1:1) | `chat/screens/private_chat_screen.dart` |
| **US07** | ⏳ | Criar tarefas | `task/screens/create_task_screen.dart` |
| **US08** | ⏳ | Dividir tarefas por tópicos | `task/screens/topic_management_screen.dart` |
| **US09** | ⏳ | Disponibilizar tarefas para "pull" | `task/screens/task_list_screen.dart` |
| **US10** | ✅ | Visualizar minhas tarefas | `home_screen.dart` |
| **US11** | ⏳ | Atualizar status da tarefa | `task/screens/task_detail_screen.dart` |
| **US12** | ⏳ | Escolher tarefa por interesse | `task/screens/task_list_screen.dart` |
| **US13** | ⏳ | Visualizar versão principal | `project/screens/project_detail_screen.dart` |
| **US14** | ⏳ | Interagir no chat | `chat/screens/group_chat_screen.dart` |
| **US15** | ✅ | Status geral (gestor) | `home_screen.dart` |
| **US16** | ⏳ | Progresso do grupo (professor) | `progress/screens/analytics_screen.dart` |
| **US17** | ⏳ | Ver quem entregou o quê | `progress/screens/analytics_screen.dart` |

---

## 🎨 Padrão de Screen

Todos os screens seguem este padrão:

```dart
class MyScreen extends StatefulWidget {
  const MyScreen({super.key});

  @override
  State<MyScreen> createState() => _MyScreenState();
}

class _MyScreenState extends State<MyScreen> {
  // ── State ───────────────────────
  // ... variáveis

  // ── Lifecycle ───────────────────
  @override
  void initState() {
    super.initState();
    // ... inicialização
  }

  @override
  void dispose() {
    // ... limpeza
    super.dispose();
  }

  // ── Actions ─────────────────────
  Future<void> _handleAction() async {
    // ... lógica
  }

  // ── Build ───────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(...),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildSection1(),
            _buildSection2(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(...),
    );
  }

  // ── Widgets ─────────────────────
  Widget _buildSection1() => ...;
  Widget _buildSection2() => ...;
}
```

---

## 🧩 Padrão de Widget Reutilizável

```dart
class MyWidget extends StatelessWidget {
  const MyWidget({
    super.key,
    required this.label,
    required this.onTap,
    this.variant = ButtonVariant.primary,
  });

  final String label;
  final VoidCallback onTap;
  final ButtonVariant variant;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _bgColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(label),
      ),
    );
  }

  Color get _bgColor {
    return switch (variant) {
      ButtonVariant.primary => AppColors.primaryBlue,
      ButtonVariant.secondary => AppColors.darkCard,
    };
  }
}
```

---

## 🔌 Integração com Backend

### Estrutura esperada (Spring Boot)

```
Backend API (http://localhost:8080/api/v1)
├── /auth
│   ├── POST /login          → { email, password } → { token, user }
│   ├── POST /google         → { idToken } → { token, user }
│   └── POST /logout
├── /projects
│   ├── GET /                → List<Project>
│   ├── POST /               → Create project
│   ├── GET /:id             → Project detail
│   ├── PUT /:id             → Update project
│   └── POST /:id/members    → Add member
├── /tasks
│   ├── GET /:projectId      → List<Task>
│   ├── POST /:projectId     → Create task
│   ├── PUT /:taskId         → Update status
│   └── DELETE /:taskId
├── /chat
│   ├── GET /group/:projectId    → Group messages
│   ├── GET /private/:userId     → Private messages
│   └── POST /:chatId/message    → Send message
└── /projects/:id/progress  → Progress analytics
```

### Como conectar (exemplo com Dio)

```dart
// lib/core/services/api_service.dart
class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://localhost:8080/api/v1',
      contentType: Headers.jsonContentType,
    ),
  );

  Future<ProjectsResponse> getProjects() async {
    try {
      final response = await _dio.get('/projects');
      return ProjectsResponse.fromJson(response.data);
    } catch (e) {
      throw ApiException(e.toString());
    }
  }

  void setAuthToken(String token) {
    _dio.options.headers['Authorization'] = 'Bearer $token';
  }
}
```

---

## 🎯 Como Implementar Próximas Telas

### Passo 1: Criar a Screen

```dart
// lib/features/[feature]/screens/[screen_name].dart
class MyFeatureScreen extends StatefulWidget {
  const MyFeatureScreen({super.key});

  @override
  State<MyFeatureScreen> createState() => _MyFeatureScreenState();
}

class _MyFeatureScreenState extends State<MyFeatureScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(title: const Text('Título')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Conteúdo aqui
            ],
          ),
        ),
      ),
    );
  }
}
```

### Passo 2: Adicionar à Navegação

```dart
// lib/app.dart
routes: {
  '/login': (_) => ...,
  '/home': (_) => const HomeScreen(),
  '/my-feature': (_) => const MyFeatureScreen(), // ← Novo
},
```

### Passo 3: Navegar

```dart
Navigator.pushNamed(context, '/my-feature');
```

---

## 🛠️ Usar os Mockups do Figma

Cada tela foi inspirada nos mockups do Figma. Ao implementar uma nova:

1. **Abra o Figma** e localize o frame/artboard
2. **Identifique os elementos:**
   - Cards, inputs, buttons
   - Cores (use `AppColors.*`)
   - Tipografia (use `Theme.of(context).textTheme.*`)
3. **Replique a layout:**
   - Use `Column`, `Row`, `Stack` para organizar
   - Use `Container`, `Card`, `ListTile` para componentes
   - Use `BorderRadius.circular(16)` para arredondamento padrão
4. **Estilize com AppColors:**
   - Background: `AppColors.darkBackground`
   - Card: `AppColors.darkCard`
   - Texto primário: `AppColors.textPrimaryDark`
   - Botões: `AppColors.primaryBlue`

---

## 📦 Dependências Principais

```yaml
# UI & Temas
google_fonts: ^6.1.0        # Tipografia Inter
flutter_bloc: ^8.1.5         # Gerenciamento de estado
go_router: ^13.2.0           # Navegação

# APIs & Dados
dio: ^5.4.0                  # HTTP client
retrofit: ^4.1.0             # REST client generator
shared_preferences: ^2.2.3   # Cache local
flutter_secure_storage: ^9.0.0 # Tokens seguros

# Autenticação
google_sign_in: ^6.2.1       # Google Sign In

# Utilitários
intl: ^0.19.0                # Internacionalização
logger: ^2.3.0               # Logs
```

---

## ✅ Checklist para Implementar Nova Tela

- [ ] Criar o arquivo `[feature]_screen.dart`
- [ ] Seguir o padrão `StatefulWidget`
- [ ] Usar cores de `AppColors`
- [ ] Usar tipografia do `TextTheme`
- [ ] Adicionar à navegação em `app.dart`
- [ ] Testar no Chrome com `flutter run -d chrome`
- [ ] Adicionar dados mock ou conectar com API
- [ ] Documentar no `README.md`

---

**Próximas prioridades:**
1. Tela de Projetos (US02, US04)
2. Tela de Tarefas (US07, US08, US11, US12)
3. Tela de Chat (US05, US06, US14)
4. Tela de Progresso (US16, US17)

Bora continuar! 🚀
