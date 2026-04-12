import '../models/user_model.dart';
import '../models/project_model.dart';
import '../models/task_model.dart';
import '../models/chat_model.dart';

/// Usuário atual logado (mock)
class MockSession {
  static User currentUser = mockManager; // troque para mockStudent para ver visão aluno
  static bool get isManager => currentUser.role == UserRole.projectManager;
  static bool get isStudent => currentUser.role == UserRole.student;
  static bool get isTeacher => currentUser.role == UserRole.teacher;
}

// ─── Usuários ───────────────────────────────────────
final User mockManager = User(
  id: 'u1',
  name: 'Shen Rei',
  email: 'shen@agiu.edu',
  photoUrl: null,
  role: UserRole.projectManager,
  createdAt: DateTime(2024, 1, 10),
  initials: 'SR',
);

final User mockStudent = User(
  id: 'u2',
  name: 'Sofia',
  email: 'sofia@agiu.edu',
  photoUrl: null,
  role: UserRole.student,
  createdAt: DateTime(2024, 2, 5),
  initials: 'S',
);

final User userJoao = User(
  id: 'u3',
  name: 'João Diniz',
  email: 'joao@agiu.edu',
  photoUrl: null,
  role: UserRole.projectManager,
  createdAt: DateTime(2024, 1, 15),
  initials: 'JD',
);

final User userAna = User(
  id: 'u4',
  name: 'Ana Martins',
  email: 'ana@agiu.edu',
  photoUrl: null,
  role: UserRole.student,
  createdAt: DateTime(2024, 1, 20),
  initials: 'AM',
);

final User userRicardo = User(
  id: 'u5',
  name: 'Ricardo Silva',
  email: 'ricardo@agiu.edu',
  photoUrl: null,
  role: UserRole.student,
  createdAt: DateTime(2024, 2, 1),
  initials: 'RS',
  jobTitle: 'DEV BACKEND',
);

final User userMariana = User(
  id: 'u6',
  name: 'Mariana Oliveira',
  email: 'mariana@agiu.edu',
  photoUrl: null,
  role: UserRole.student,
  createdAt: DateTime(2024, 2, 1),
  initials: 'MO',
  jobTitle: 'SCRUM MASTER',
);

final User userAnaBeatriz = User(
  id: 'u7',
  name: 'Ana Beatriz',
  email: 'anab@agiu.edu',
  photoUrl: null,
  role: UserRole.student,
  createdAt: DateTime(2024, 2, 1),
  initials: 'AB',
  jobTitle: 'UX SPECIALIST',
);

final User userMarcos = User(
  id: 'u8',
  name: 'Marcos Silva',
  email: 'marcos@agiu.edu',
  photoUrl: null,
  role: UserRole.student,
  createdAt: DateTime(2024, 2, 1),
  initials: 'MS',
  jobTitle: 'BACKEND DEV',
);

final User userClara = User(
  id: 'u9',
  name: 'Clara Mendes',
  email: 'clara@agiu.edu',
  photoUrl: null,
  role: UserRole.student,
  createdAt: DateTime(2024, 2, 1),
  initials: 'CM',
  jobTitle: 'PRODUCT OWNER',
);

final User userThiago = User(
  id: 'u10',
  name: 'Thiago Oliveira',
  email: 'thiago@agiu.edu',
  photoUrl: null,
  role: UserRole.student,
  createdAt: DateTime(2024, 2, 1),
  initials: 'TO',
  jobTitle: 'FRONTEND DEV',
);

// ─── Projetos ───────────────────────────────────────
final Project projectDashboard = Project(
  id: 'p1',
  name: 'Desenvolvimento de Dashboard',
  description: 'Criação do dashboard principal da plataforma AGIU ÁGIL.',
  discipline: 'UX Design',
  startDate: DateTime(2024, 8, 1),
  deadline: DateTime(2024, 11, 15),
  projectManager: userJoao,
  members: [userJoao, userAna, userRicardo, userMariana],
  status: ProjectStatus.inProgress,
  progress: 45,
  createdAt: DateTime(2024, 8, 1),
  needsManager: true,
);

final Project projectKinetic = Project(
  id: 'p2',
  name: 'Neural Dynamics in Autonomous Kinetic Systems',
  description: 'Um repositório de pesquisa abrangente explorando a interseção entre deep learning e movimento mecânico em ambientes de alta pressão.',
  discipline: 'Computer Science',
  startDate: DateTime(2023, 1, 1),
  deadline: DateTime(2024, 12, 31),
  projectManager: userAna,
  members: [userAna, userRicardo, userMariana, userAnaBeatriz, userMarcos, userClara],
  status: ProjectStatus.inProgress,
  progress: 68,
  createdAt: DateTime(2023, 1, 1),
  needsManager: false,
  version: 'v4.2.0-alpha',
  storageInfo: '45.2 MB Sincronizados',
  lastModified: DateTime(2023, 10, 24),
);

// ─── Tarefas ────────────────────────────────────────
final List<Task> mockTasks = [
  Task(
    id: 't1',
    projectId: 'p1',
    title: 'Definição de Design System',
    description: 'Criar o design system base com componentes reutilizáveis.',
    topicId: 'topic1',
    assignee: userAna,
    status: TaskStatus.inProgress,
    priority: TaskPriority.high,
    deadline: DateTime(2024, 8, 24),
    createdAt: DateTime(2024, 8, 1),
    createdBy: userJoao,
    discipline: 'DESIGN',
  ),
  Task(
    id: 't2',
    projectId: 'p1',
    title: 'Arquitetura de Dados',
    description: 'Definir a estrutura de dados e fluxos da aplicação.',
    topicId: 'topic2',
    assignee: userRicardo,
    status: TaskStatus.pending,
    priority: TaskPriority.high,
    deadline: DateTime(2024, 8, 28),
    createdAt: DateTime(2024, 8, 1),
    createdBy: userJoao,
    discipline: 'ENGINEERING',
  ),
  Task(
    id: 't3',
    projectId: 'p1',
    title: 'Arquitetura do Sistema',
    description: 'Definição dos padrões de comunicação entre microsserviços e estrutura de banco de dados.',
    topicId: 'topic2',
    assignee: userAna,
    status: TaskStatus.pending,
    priority: TaskPriority.medium,
    deadline: DateTime(2024, 11, 28),
    createdAt: DateTime(2024, 8, 1),
    createdBy: userJoao,
    discipline: 'ENGINEERING',
    hasVisibility: true,
  ),
  Task(
    id: 't4',
    projectId: 'p1',
    title: 'Design de Interface',
    description: 'Criar os mockups de alta fidelidade para as telas principais.',
    topicId: 'topic1',
    assignee: mockStudent,
    status: TaskStatus.inProgress,
    priority: TaskPriority.high,
    deadline: DateTime.now().add(const Duration(days: 2)),
    createdAt: DateTime(2024, 8, 1),
    createdBy: userJoao,
    discipline: 'DESIGN',
    sprintName: 'Sprint 04 • Dev Academy',
    progress: 85,
  ),
];

// ─── Tarefas do inventário (não atribuídas) ─────────
final List<InventoryTask> mockInventory = [
  InventoryTask(
    id: 'inv1',
    title: 'Neural Networks: Backpropagation Optimization',
    description: 'Refine o treinamento de base de redes aprendizadas para performance de aprendizagem navegadora.',
    discipline: 'Computer Science',
    category: 'PROGRAMAÇÃO CINÉTICA',
    difficulty: 'DIFÍCIL',
    difficultyColor: 0xFFFF3D3D,
  ),
  InventoryTask(
    id: 'inv2',
    title: 'Interactive Prototyping: Mobile Checkout',
    description: 'Criar um Protótipo Interativo para o módulo de E-commerce. Necessário para progressão da plataforma.',
    discipline: 'UX Design',
    category: 'SPORT ATIVO',
    difficulty: 'MÉDIO',
    difficultyColor: 0xFFFFB300,
  ),
  InventoryTask(
    id: 'inv3',
    title: 'Cálculo III: Multiple Integrals Report',
    description: 'Estudo avançado de cálculo do relatório com formações em LaTeX e visualizações 3D para relatório final.',
    discipline: 'Computer Science',
    category: 'COMPUTAÇÃO APLICADA',
    difficulty: 'ALTA DIFICULDADE',
    difficultyColor: 0xFFFF3D3D,
  ),
  InventoryTask(
    id: 'inv4',
    title: 'Peer Review: Agile Methodology',
    description: 'Revisar o processo de metodologia ágil em modelos ao estilo do Spotify. Feedback de 80 participantes esperado.',
    discipline: 'Gestão',
    category: 'RAPID DEV',
    difficulty: 'FÁCIL',
    difficultyColor: 0xFF00C853,
  ),
  InventoryTask(
    id: 'inv5',
    title: 'IoT Sensors: Data Filtering',
    description: 'Comparar a performance de filtro de Kalman vs. a plataforma Tikhonov nos sensores de dados extraídos.',
    discipline: 'Computer Science',
    category: 'DADOS',
    difficulty: 'ADMINISTRAÇÃO AVANÇADA',
    difficultyColor: 0xFF2979FF,
  ),
];

// ─── Mensagens de Chat ───────────────────────────────
final List<ChatMessage> mockChatMessages = [
  ChatMessage(
    id: 'msg1',
    chatId: 'chat_p1',
    sender: userJoao,
    content: 'Pessoal, precisamos definir o gestor do projeto esta semana!',
    timestamp: DateTime.now().subtract(const Duration(hours: 2)),
  ),
  ChatMessage(
    id: 'msg2',
    chatId: 'chat_p1',
    sender: userAna,
    content: 'Concordo! Vou iniciar a votação amanhã às 9h.',
    timestamp: DateTime.now().subtract(const Duration(hours: 1, minutes: 30)),
  ),
  ChatMessage(
    id: 'msg3',
    chatId: 'chat_p1',
    sender: userRicardo,
    content: 'Ótimo, estarei disponível. 👍',
    timestamp: DateTime.now().subtract(const Duration(hours: 1)),
  ),
  ChatMessage(
    id: 'msg4',
    chatId: 'chat_p1',
    sender: mockStudent,
    content: 'Também voto! Podemos fazer via app mesmo?',
    timestamp: DateTime.now().subtract(const Duration(minutes: 45)),
  ),
];

// ─── Conversas privadas ──────────────────────────────
final List<ConversationPreview> mockConversations = [
  ConversationPreview(
    id: 'conv1',
    user: userJoao,
    lastMessage: 'Pode me enviar o design atualizado?',
    timestamp: DateTime.now().subtract(const Duration(minutes: 10)),
    unread: 2,
  ),
  ConversationPreview(
    id: 'conv2',
    user: userRicardo,
    lastMessage: 'API está pronta para integração!',
    timestamp: DateTime.now().subtract(const Duration(hours: 1)),
    unread: 0,
  ),
  ConversationPreview(
    id: 'conv3',
    user: userAna,
    lastMessage: 'Reunião confirmada para amanhã',
    timestamp: DateTime.now().subtract(const Duration(hours: 3)),
    unread: 1,
  ),
];

// ─── Curso (Student view) ────────────────────────────
class CoursePreview {
  final String id;
  final String title;
  final String subtitle;
  final List<User> colleagues;
  final int totalColleagues;
  final int currentModule;
  final int totalModules;

  const CoursePreview({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.colleagues,
    required this.totalColleagues,
    required this.currentModule,
    required this.totalModules,
  });
}

final List<CoursePreview> mockCourses = [
  CoursePreview(
    id: 'c1',
    title: 'Cybersecurity Essentials',
    subtitle: 'Módulo 02: Network Security',
    colleagues: [userAna, userRicardo],
    totalColleagues: 12,
    currentModule: 2,
    totalModules: 8,
  ),
  CoursePreview(
    id: 'c2',
    title: 'Full Stack Development',
    subtitle: 'Módulo 05: React Advanced',
    colleagues: [userJoao, userMariana],
    totalColleagues: 8,
    currentModule: 5,
    totalModules: 10,
  ),
];

// ─── Modelos extras ──────────────────────────────────

class InventoryTask {
  final String id;
  final String title;
  final String description;
  final String discipline;
  final String category;
  final String difficulty;
  final int difficultyColor;

  const InventoryTask({
    required this.id,
    required this.title,
    required this.description,
    required this.discipline,
    required this.category,
    required this.difficulty,
    required this.difficultyColor,
  });
}

class ConversationPreview {
  final String id;
  final User user;
  final String lastMessage;
  final DateTime timestamp;
  final int unread;

  const ConversationPreview({
    required this.id,
    required this.user,
    required this.lastMessage,
    required this.timestamp,
    required this.unread,
  });
}
