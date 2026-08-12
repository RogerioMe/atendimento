# language: pt

Funcionalidade: Navegação e Menu Principal
  Como um usuário do sistema
  Eu quero navegar pelos botões do menu principal
  Para acessar as funcionalidades de Cadastro, Triagem, Atendimento e Relatório

  # ===========================================================================
  # 1. TESTES FUNCIONAIS (O que o sistema faz: Rotas e Redirecionamentos)
  # ===========================================================================

  # ---------------------------------------------------------------------------
  # CT-01: Redirecionamento de Links e Navegação
  # ---------------------------------------------------------------------------

  Cenário: CT-01.1 - Navegação para Cadastro de Paciente via clique
    Dado que o usuário está autenticado no sistema
    E está localizado na tela inicial
    Quando o usuário clica no botão "Cadastro de Paciente"
    Então o sistema deve redirecionar o usuário para a tela de Cadastro de Pacientes
    E a página deve carregar com sucesso sem erros de rota

  Cenário: CT-01.2 - Navegação para Triagem via clique
    Dado que o usuário está autenticado no sistema
    E está localizado na tela inicial
    Quando o usuário clica no botão "Triagem"
    Então o sistema deve redirecionar o usuário para a tela de Triagem
    E a página deve carregar com sucesso sem erros de rota

  Cenário: CT-01.3 - Navegação para Atendimento via clique
    Dado que o usuário está autenticado no sistema
    E está localizado na tela inicial
    Quando o usuário clica no botão "Atendimento"
    Então o sistema deve redirecionar o usuário para a tela de Atendimento
    E a página deve carregar com sucesso sem erros de rota

  Cenário: CT-01.4 - Navegação para Relatório via clique
    Dado que o usuário está autenticado no sistema
    E está localizado na tela inicial
    Quando o usuário clica no botão "Relatório"
    Então o sistema deve redirecionar o usuário para a tela de Relatórios
    E a página deve carregar com sucesso sem erros de rota


  # ===========================================================================
  # 2. TESTES NÃO FUNCIONAIS (Como o sistema responde: Acessibilidade e Usabilidade)
  # ===========================================================================

  # ---------------------------------------------------------------------------
  # CT-02: Acessibilidade e Atalhos de Teclado
  # ---------------------------------------------------------------------------

  Cenário: CT-02.1 - Sequência lógica de foco ao utilizar a tecla Tab
    Dado que o usuário está na tela inicial do sistema
    Quando o usuário pressiona a tecla "Tab" repetidamente
    Então o foco visual deve alternar sequencialmente na seguinte ordem:
      | 1 | Cadastro de Paciente |
      | 2 | Triagem              |
      | 3 | Atendimento          |
      | 4 | Relatório            |

  Cenário: CT-02.2 - Acionamento do botão focado via tecla Enter
    Dado que o usuário está na tela inicial
    E posicionou o foco do teclado no botão "Triagem"
    Quando o usuário pressiona a tecla "Enter"
    Então o sistema deve acionar a ação do botão sem a necessidade do mouse
    E deve redirecionar o usuário para a tela de Triagem

  Cenário: CT-02.3a - Acionamento de atalho rápido via tecla F1
    Dado que o usuário está autenticado no sistema
    E está localizado na tela inicial
    Quando o usuário pressiona a tecla de atalho "F1"
    Então o sistema deve acionar imediatamente o atalho mapeado
    E deve redirecionar o usuário para a tela de Cadastro de Pacientes

  Cenário: CT-02.3b - Acionamento de atalho rápido via tecla F2
    Dado que o usuário está autenticado no sistema
    E está localizado na tela inicial
    Quando o usuário pressiona a tecla de atalho "F2"
    Então o sistema deve acionar imediatamente o atalho mapeado
    E deve redirecionar o usuário para a tela de Triagem