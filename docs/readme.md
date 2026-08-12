              
1. VISÃO GERAL DO PROJETO
-------------------------
Este documento apresenta um resumo consolidado das baterias de testes 
funcionais e não funcionais executadas no Sistema de Atendimento UPA. O escopo 
abrange a navegação do sistema, cadastro de pacientes, triagem, atendimento 
médico, geração de relatórios, persistência no banco de dados, integração entre 
módulos e testes de regressão.


2. TESTES FUNCIONAIS (O QUE O SISTEMA FAZ)
------------------------------------------
Os testes funcionais garantiram que todas as regras de negócio, fluxos de dados 
e funcionalidades operacionais atendem estritamente aos requisitos do sistema.

2.1. Menu Principal e Navegação
- Validação do direcionamento de rotas e botões do menu.
- Verificação da ausência de links quebrados ou erros de navegação (404/500).

2.2. Cadastro de Pacientes
- Validação do registro com dados válidos.
- Bloqueio de cadastros em caso de ausência de campos obrigatórios (Nome, CPF, etc.).
- Validação de formatos incorretos (ex: CPF ou Data de Nascimento inválida).

2.3. Triagem de Riscos
- Validação do vínculo obrigatório entre a triagem e o ID do paciente cadastrado.
- Obrigatoriedade dos campos de Nível de Risco e Setor de atendimento.
- Bloqueio de registros para pacientes inexistentes.

2.4. Atendimento Médico
- Registro do diagnóstico, prescrição, médico responsável e status do atendimento.
- Impedimento de registros com dados incompletos ou paciente não localizado.

2.5. Relatório e Consultas
- Exibição completa e unificada das informações (Cadastro + Triagem + Atendimento).
- Tratamento correto de cenários intermediários (ex: exibir paciente com triagem, 
  mas ainda sem atendimento).
- Atualização em tempo real do relatório após novas inserções.

2.6. Banco de Dados e Persistência
- Garantia de armazenamento definitivo (persistência após reiniciar a aplicação).
- Prevenção de duplicidade de registros (ex: restrição de CPF único).
- Garantia de integridade referencial via chaves estrangeiras.

2.7. Integração e Regressão
- Validação do fluxo completo do paciente (Cadastro -> Triagem -> Atendimento -> Relatório).
- Confirmação de que novas atualizações não quebraram funcionalidades legadas.


3. TESTES NÃO FUNCIONAIS (COMO O SISTEMA OPERA)
-----------------------------------------------
Os testes não funcionais avaliaram os critérios de qualidade, acessibilidade, 
desempenho, usabilidade e robustez do sistema.

3.1. Acessibilidade (Navegação via Teclado)
- Ordem de Foco (Tecla TAB): Navegação sequencial e lógica por todos os elementos 
  da tela sem retenção ("keyboard trap").
- Acionamento (Tecla Enter): Ativação de botões e confirmações de formulário sem 
  necessidade do uso do mouse.

3.2. Desempenho e Tempo de Resposta
- Medição do tempo de resposta para salvamento de cadastros, gravações no banco 
  e geração do relatório final.
- Garantia de execução fluida do fluxo completo sem travamentos ou lentidão.

3.3. Usabilidade e Ergonomia Visual
- Facilidade de edição, preenchimento e correção de dados nos formulários.
- Legibilidade do relatório e suporte a volume de dados por barra de rolagem.
- Suporte a atalhos de teclado para ganho de produtividade (ex: F1, F2).

3.4. Confiabilidade e Tolerância a Falhas
- Tratamento de queda do Banco de Dados: Exibição de mensagens de erro claras ao 
  usuário, impedindo o encerramento inesperado da aplicação ("crash").
- Integridade e recuperação de dados após reinicialização do ambiente.

3.5. Estabilidade e Disponibilidade
- Execução consecutiva de operações sem degradação do sistema.
- Disponibilidade contínua do banco de dados perante múltiplas requisições.


4. CRITÉRIOS DE ACEITAÇÃO E CONCLUSÃO
--------------------------------------
- Status: APROVADO (PASS)
- Requisitos: 
  * 100% dos testes funcionais de alta prioridade executados com sucesso.
  * Integração completa e consistente de dados entre todos os módulos.
  * Aprovação nos testes de acessibilidade via teclado e resiliência contra falhas.
