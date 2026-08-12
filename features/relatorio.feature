# language: pt

Funcionalidade: Relatório de Pacientes
  Como um usuário do sistema
  Eu quero gerar um relatório dos pacientes cadastrados
  Para visualizar as informações de cadastro, triagem e atendimento

  # ===========================================================================
  # 1. TESTES FUNCIONAIS (O que o sistema faz: Consulta e Exibição dos Dados)
  # ===========================================================================

  # ---------------------------------------------------------------------------
  # CT-07: Geração de Relatórios
  # ---------------------------------------------------------------------------

  Cenário: CT-07.1 - Gerar relatório com registros existentes
    Dado que o usuário está autenticado no sistema
    E está localizado na tela "Relatório"
    Quando o usuário clica no botão "Gerar Relatório"
    Então o sistema deve listar todos os pacientes cadastrados
    E deve exibir as informações disponíveis de cada paciente

  Cenário: CT-07.2 - Exibir dados completos do paciente
    Dado que existe um paciente com cadastro, triagem e atendimento registrados
    Quando o usuário gera o relatório
    Então o sistema deve exibir o ID do paciente
    E deve exibir o Nome
    E deve exibir o CPF
    E deve exibir a Data de Nascimento
    E deve exibir os Sintomas
    E deve exibir o Nível de Risco
    E deve exibir o Setor
    E deve exibir o Nome do Médico
    E deve exibir o Diagnóstico
    E deve exibir a Prescrição
    E deve exibir o Status

  Cenário: CT-07.3 - Paciente sem triagem
    Dado que existe um paciente cadastrado sem registro de triagem
    Quando o usuário gera o relatório
    Então o paciente deve ser exibido normalmente
    E os campos da triagem devem permanecer vazios

  Cenário: CT-07.4 - Paciente sem atendimento
    Dado que existe um paciente com cadastro e triagem
    E não possui atendimento registrado
    Quando o usuário gera o relatório
    Então o paciente deve ser exibido normalmente
    E os campos do atendimento devem permanecer vazios

  Cenário: CT-07.5 - Atualização do relatório após novo cadastro
    Dado que um novo paciente foi cadastrado
    Quando o usuário gera o relatório
    Então o novo paciente deve aparecer na listagem

  Cenário: CT-07.6 - Atualização do relatório após registro de triagem
    Dado que um paciente possui uma triagem registrada
    Quando o usuário gera o relatório
    Então o sistema deve exibir corretamente o nível de risco
    E deve exibir corretamente o setor

  Cenário: CT-07.7 - Atualização do relatório após registro de atendimento
    Dado que um paciente possui atendimento registrado
    Quando o usuário gera o relatório
    Então o sistema deve exibir corretamente o nome do médico
    E deve exibir corretamente o diagnóstico
    E deve exibir corretamente a prescrição
    E deve exibir corretamente o status

  Cenário: CT-07.8 - Relatório sem registros
    Dado que não existem pacientes cadastrados
    Quando o usuário clica no botão "Gerar Relatório"
    Então o sistema deve informar que não existem registros
    Ou deve apresentar um relatório vazio sem erros

  # ===========================================================================
  # 2. TESTES NÃO FUNCIONAIS (Como o sistema responde: Acessibilidade e Usabilidade)
  # ===========================================================================

  # ---------------------------------------------------------------------------
  # CT-08: Acessibilidade, Usabilidade e Desempenho
  # ---------------------------------------------------------------------------

  Cenário: CT-08.1 - Sequência lógica de foco utilizando a tecla Tab
    Dado que o usuário está na tela "Relatório"
    Quando o usuário pressiona a tecla "Tab" repetidamente
    Então o foco visual deve alternar sequencialmente na seguinte ordem:
      | 1 | Área do Relatório |
      | 2 | Gerar Relatório   |

  Cenário: CT-08.2 - Acionamento do botão Gerar Relatório via tecla Enter
    Dado que o usuário está na tela "Relatório"
    E posicionou o foco do teclado no botão "Gerar Relatório"
    Quando o usuário pressiona a tecla "Enter"
    Então o sistema deve gerar o relatório
    E não deve exigir o uso do mouse

  Cenário: CT-08.3 - Tempo de resposta da geração do relatório
    Dado que existem registros cadastrados
    Quando o usuário gera o relatório
    Então o sistema deve concluir a consulta em tempo aceitável
    E não deve apresentar lentidão ou travamentos

  Cenário: CT-08.4 - Legibilidade das informações
    Dado que o relatório foi gerado
    Quando o usuário visualizar os dados
    Então as informações devem estar organizadas
    E devem ser legíveis
    E devem possuir separação adequada entre os registros

  Cenário: CT-08.5 - Funcionamento da barra de rolagem
    Dado que existem muitos pacientes cadastrados
    Quando o usuário gerar o relatório
    Então a barra de rolagem deve funcionar corretamente
    E todos os registros devem ser acessíveis

  Cenário: CT-08.6 - Tratamento de falha na conexão com o banco de dados
    Dado que o banco de dados está indisponível
    Quando o usuário clicar no botão "Gerar Relatório"
    Então o sistema deve exibir uma mensagem de erro
    E não deve encerrar inesperadamente a aplicação