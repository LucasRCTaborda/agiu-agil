
🚀 Agiu Ágil
O Agiu Ágil é um framework educacional que adapta princípios de metodologias ágeis (Scrum e Kanban) para o contexto acadêmico. O objetivo é eliminar a desorganização em trabalhos em equipe, promovendo clareza de papéis, autonomia e uma avaliação justa baseada em evidências reais de colaboração.

✨ Funcionalidades Principais
Gestão de Papéis: Atribuição clara de responsabilidades (Gestor, Desenvolvedor, Mediador).

Quadro de Tarefas (Kanban): Divisão do projeto em tópicos e tarefas granulares.

Acompanhamento em Tempo Real: Dashboard para professores/mediadores visualizarem o progresso.

Métricas de Participação: Avaliação baseada no fluxo de entregas e interação no app.

🛠️ Tecnologias e Dependências
Este projeto foi desenvolvido em Kotlin. Abaixo estão os requisitos e bibliotecas utilizados no desenvolvimento:

Pré-requisitos
JDK: 17 ou superior.

Android Studio: Jellyfish ou versão mais recente.

Gradle: 8.0+

Principais Dependências (Kotlin/Android)
Adicione estas dependências no seu arquivo build.gradle.kts (Module :app):

Kotlin

dependencies {
    // Core Kotlin & AndroidX
    implementation("androidx.core:core-ktx:1.12.0")
    implementation("androidx.lifecycle:lifecycle-runtime-ktx:2.7.0")
    
    // UI - Jetpack Compose (Recomendado para apps modernos)
    implementation(platform("androidx.compose:compose-bom:2024.02.00"))
    implementation("androidx.compose.ui:ui")
    implementation("androidx.compose.material3:material3")
    
    // Navegação
    implementation("androidx.navigation:navigation-compose:2.7.7")
    
    // Coroutines (Processamento Assíncrono)
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-android:1.7.3")

    // Banco de Dados Local (Room)
    val room_version = "2.6.1"
    implementation("androidx.room:room-runtime:$room_version")
    implementation("androidx.room:room-ktx:$room_version")
    kapt("androidx.room:room-compiler:$room_version")

    // Chamadas de API (Retrofit)
    implementation("com.squareup.retrofit2:retrofit:2.9.0")
    implementation("com.squareup.retrofit2:converter-gson:2.9.0")
}
🏗️ Como Rodar o Projeto
Clone o repositório:

Bash

git clone https://github.com/seu-usuario/agiu-agil.git
Abra no Android Studio.

Sincronize o Gradle: O Android Studio solicitará a sincronização das dependências listadas acima.

Execute no Emulador ou Dispositivo Físico.

📂 Estrutura do Projeto
/ui: Telas e componentes (Compose).

/data: Repositórios e fontes de dados (Room/Retrofit).

/domain: Modelos de dados e casos de uso (Business Logic).

/di: Configurações de Injeção de Dependência.

🤝 Contribuição
Sinta-se à vontade para abrir Issues ou enviar Pull Requests. Para mudanças de grande porte, abra uma issue primeiro para discutirmos o que você gostaria de alterar.
