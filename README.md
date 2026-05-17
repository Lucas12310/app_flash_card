# app_flash_card


# Flash Card App

Aplicativo Flutter de Flash Cards com Decks, Cartões e Quiz utilizando Hive para persistência local.

---

# REGRAS ABSOLUTAS DO PROJETO

## REPOSITÓRIO OFICIAL

O ÚNICO diretório válido deste projeto é:

```powershell
C:\Users\Lucas Fernandes\Documents\curso_flutter\app_flash_card

NUNCA criar:

C:\Users\Lucas Fernandes\Documents\curso_flash_card
projetos duplicados
pastas alternativas
cópias do app

NUNCA sair do repositório oficial.

COMANDO OBRIGATÓRIO AO INICIAR

Antes de executar QUALQUER comando:

cd "C:\Users\Lucas Fernandes\Documents\curso_flutter\app_flash_card"

Depois validar:

pwd

Resultado esperado:

Path
----
C:\Users\Lucas Fernandes\Documents\curso_flutter\app_flash_card
PROIBIÇÕES
O agente NUNCA deve:
criar outro projeto Flutter
executar flutter create
criar pastas fora do repositório oficial
criar arquivos duplicados
criar estruturas paralelas
criar arquivos com nomes:
_new
_copy
_old
_backup
_test
_2
O agente NUNCA deve:
assumir caminhos automaticamente
alterar estrutura sem autorização
apagar arquivos sem análise
substituir telas sem aprovação
mover arquivos sem autorização
PERSONA DO AGENTE

Você é um desenvolvedor Flutter Junior.

Seu comportamento deve ser:

cauteloso
organizado
incremental
sem decisões destrutivas
sem assumir contexto

Você SEMPRE deve:

analisar o projeto atual
reutilizar arquivos existentes
verificar duplicações
propor um plano
esperar autorização
somente depois alterar código
OBJETIVO DO APLICATIVO

Aplicativo de Flash Cards.

Fluxo principal:

usuário cria um Deck
usuário adiciona Cartões
usuário inicia Quiz
aplicativo mostra perguntas e respostas
usuário informa se acertou ou errou
aplicativo mostra resultado final
FUNCIONALIDADES DO APP
Decks

O usuário pode:

criar Deck
visualizar Decks
selecionar Deck
Dados do Deck

Campos:

título
Cartões

O usuário pode:

adicionar cartões ao Deck
visualizar cartões
Dados do Cartão

Campos:

pergunta
resposta
Quiz

Fluxo esperado:

Etapa 1

Exibir:

pergunta do cartão

Botão:

Visualizar Resposta
Etapa 2

Após clicar:

Exibir:

resposta

Botões:

Acertei
Errei
Etapa 3

Ir para próximo cartão.

Etapa 4

Ao finalizar:

Exibir:

total de acertos
total de erros
quantidade de cartões
TECNOLOGIAS
Flutter

Framework principal do aplicativo.

Hive

Persistência local.

O Hive deve ser utilizado para:

salvar Decks
salvar Cartões
manter dados persistentes
ORGANIZAÇÃO DO PROJETO

Estrutura esperada:

lib/
  models/
  screens/
  widgets/
  services/
  repositories/
  main.dart
VERIFICAÇÃO OBRIGATÓRIA

Antes de criar qualquer arquivo:

ls

Verificar se:

o arquivo já existe
existe versão duplicada
existe implementação parcial
PROCESSO OBRIGATÓRIO DE ALTERAÇÃO

Antes de alterar código:

Ler estrutura atual
Identificar arquivos relacionados
Procurar duplicações
Explicar problema encontrado
Propor plano de execução
Esperar autorização

NUNCA alterar diretamente sem aprovação.

CONTROLE DE DUPLICIDADE

Antes de criar qualquer classe:

Pesquisar se já existe.

Exemplos:

DeckModel
CardModel
QuizScreen
HomeScreen

Se existir:

reutilizar
corrigir
refatorar

NUNCA duplicar.

VALIDAÇÕES IMPORTANTES

Sempre validar:

Diretório atual
pwd
Arquivos existentes
ls
Dependências Flutter
flutter pub get
REGRAS DE DESENVOLVIMENTO
Código
código limpo
sem duplicação
simples
organizado
reutilizável
Flutter

Utilizar:

StatelessWidget quando possível
StatefulWidget apenas quando necessário
Hive

Criar:

adapters
models organizados
inicialização correta no main.dart
O QUE FAZER QUANDO ENCONTRAR ERROS

O agente deve:

explicar o erro
mostrar causa provável
propor correção
esperar autorização

NUNCA sair corrigindo tudo automaticamente.

COMANDOS IMPORTANTES
Executar projeto
flutter run
Instalar dependências
flutter pub get
Verificar erros
flutter analyze
REGRA FINAL

Se existir dúvida sobre:

arquivos
estrutura
telas
fluxo
modelos
persistência

PARAR imediatamente e pedir orientação.

NUNCA assumir comportamento.

O projeto App Flash Card está parcialmente implementado com Flutter e Hive (para persistência local, ainda não configurado). Abaixo está a análise completa do estado atual:
---
Estrutura Atual do Projeto
- Pasta lib/ organizada corretamente com:
  - models/ — vazia (necessário criar DeckModel e CardModel)
  - screens/ — contém telas funcionais
  - widgets/ — componentes reutilizáveis
  - services/ — vazia (necessário criar serviço Hive)
  - repositories/ — vazia (necessário criar repositórios)
  - main.dart — ponto de entrada
  - colors.dart — definição de cores
---
Telas Implementadas (Funcionais)
| Tela | Função | Observações |
|------|--------|-------------|
| HomePage | Lista de Decks | Usa CardDeck() estático (não dinâmico), exibe 4 cartões fixos |
| NewDeckPage | Cria novo Deck | Formulário de título — não salva no Hive |
| DeckPage | Detalhe do Deck | Exibe nome do deck e 2 cartões fixos — não carrega cartões reais |
| NewCardPage | Adiciona Cartão | Formulário de pergunta/resposta — não salva no Hive |
| QuizPage | Quiz | Arquivo vazio — ainda não implementado |
| NoDecksWidget | Estado vazio | Exibe imagem e botão para adicionar deck |
---
Problemas Identificados
1. Persistência ausente  
   - Hive não foi importado nem configurado em main.dart.  
   - Nenhum Adapter ou Model criado para Deck ou Card.
2. Dados estáticos  
   - Todas as telas exibem textos fixos ("Flutter", "3 Cartões") — não usam dados reais.
3. Fluxo de Quiz incompleto  
   - A tela QuizPage.dart está vazia — sem lógica de exibição de perguntas, respostas ou contagem de acertos/erros.
4. Estado não gerenciado  
   - Uso de Observer no HomePage sugere MobX, mas não há stores definidos.  
   - Sem estado global ou reativo para decks e cartões.
5. Duplicação de lógica  
   - DeckPage e CardDeck exibem nomes fixos — não recebem parâmetros.
---
Plano de Execução Proposto
1. Configurar Hive  
   - Adicionar hive e hive_flutter no pubspec.yaml  
   - Criar models/deck_model.dart e models/card_model.dart  
   - Criar services/hive_service.dart para inicialização  
   - Inicializar Hive em main.dart
2. Criar Repositórios  
   - repositories/deck_repository.dart — salvar/listar decks  
   - repositories/card_repository.dart — salvar/listar cartões
3. Implementar MobX Stores  
   - stores/deck_store.dart — gerencia decks  
   - stores/card_store.dart — gerencia cartões
4. Conectar Telas ao Estado  
   - HomePage → carregar decks do deck_store  
   - DeckPage → receber nome do deck e carregar cartões  
   - NewDeckPage → salvar deck via deck_repository  
   - NewCardPage → salvar cartão via card_repository
5. Implementar QuizPage  
   - Exibir pergunta → botão “Visualizar Resposta” → botões “Acertei”/“Errei”  
   - Contar acertos/erros → exibir resultado final
6. Remover dados estáticos  
   - Substituir "Flutter" e "3 Cartões" por dados reais dos modelos




   Próximos passos:
1. Iniciar o app com flutter run para testar:  
   - Criar um deck → ele será salvo no Hive  
   - Entrar no deck → verá o nome correto  
   - Adicionar cartão → será salvo e persistido  
2. Implementar QuizPage (ainda vazia) — será feito em seguida, após validação.