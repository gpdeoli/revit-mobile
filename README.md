## 📲 Revit Mobile

**Revit Mobile** é o aplicativo cliente móvel desenvolvido em Flutter para a rede social **Revit**, parte do meu Trabalho de Conclusão de Curso: uma plataforma digital centralizada voltada para a comunidade de entusiastas do cenário automotivo no Brasil.

O projeto visa fornecer um ecossistema completo para o gerenciamento e divulgação de eventos, grupos e a organização de viagens em comboio (rotas), promovendo o fortalecimento dos laços sociais entre entusiastas independente de suas localizações.

## ✨ Funcionalidades Principais

O aplicativo oferece um conjunto robusto de funcionalidades para o entusiasta automotivo, conforme os requisitos funcionais do projeto:

  * **Gerenciamento de Eventos:** Crie, edite, visualize e cancele eventos automotivos, definindo localização, data, horário e visibilidade. Os usuários podem marcar presença em eventos públicos ou nos quais foram convidados.
  * **Rotas e Geolocalização em Tempo Real:** Marque rotas ponto a ponto com um ponto de partida e um de destino. Convide amigos ou usuários próximos para participar e acompanhe a localização dos participantes em tempo próximo ao real durante o trajeto, utilizando o protocolo UDP para envio da localização.
  * **Gerenciamento de Grupos (Clubes):** Crie grupos automotivos com nome, descrição, foto e localidade (cidade) para organizar a comunidade. Administre membros, defina cargos e privacidade do grupo.
  * **Garagem Virtual:** Cadastre seus veículos com informações detalhadas, incluindo marca, modelo, ano, apelido, versão e fotos.
  * **Mapa Interativo:** A tela inicial do aplicativo exibe um mapa que mostra a localização atual do usuário, eventos futuros/ocorrendo em um raio específico e estabelecimentos.
  * **Rede Social:** Gerencie amizades, envie e receba solicitações, interaja com notificações de convites para grupos e eventos, e altere suas informações de perfil.

## 🏗️ Arquitetura Técnica

O aplicativo foi desenvolvido utilizando **Flutter** para garantir uma solução nativa e de alta performance para sistemas **iOS e Android** (requisito não funcional RNF02).

A arquitetura do projeto segue os princípios de **Clean Architecture**, com organização em camadas bem definidas e o uso do padrão **MVVM (Model-View-ViewModel)**. Essa abordagem visa:

  * **Separação de Preocupações (SOLID):** Promove um código de fácil escalabilidade e mantenabilidade (requisito não funcional RNF04).
  * **Testabilidade:** Facilita a escrita de testes unitários e de widget, separando a lógica de negócio da interface do usuário.
  * **Comunicação de Baixa Latência:** Utiliza o protocolo **UDP** e **WebSockets** para o envio e recebimento de atualizações de geolocalização em rotas ativas.
  * **Segurança de Dados:** Senhas e informações sensíveis são tratadas com criptografia de dados no banco de dados (requisito não funcional RNF01).

### Tecnologias do Ecossistema

| Componente | Tecnologia | Detalhes |
| :--- | :--- | :--- |
| **Frontend (Mobile)** | Flutter / Dart | Desenvolvimento mobile multiplataforma (iOS e Android). |
| **Padrão de Arquitetura** | Clean Architecture / MVVM | Foco em alta mantenabilidade e escalabilidade. |
| **Comunicação em Tempo Real** | Protocolo UDP e WebSockets | Utilizado para atualizações de geolocalização de rota. |
| **Backend (API)** | Go (com framework Fiber) | O servidor da API foi implementado em Go, utilizando o framework Fiber. |
| **Banco de Dados** | PostgreSQL com extensão PostGIS | Utilizado para armazenamento, indexação e consultas de dados geoespaciais (localização de usuários, rotas, e eventos). |

**Autor:** Gabriel Pereira Coelho de Oliveira **Orientador:** Prof. Dr. Alex Machado Borges
