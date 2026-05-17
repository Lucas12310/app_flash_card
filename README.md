# App Flash Card

Aplicativo de Flash Cards desenvolvido em Flutter com persistência local utilizando Hive.

## Objetivo

O aplicativo permite:

- Criar Decks
- Adicionar cartões
- Realizar quizzes
- Visualizar resultados finais
- Persistir dados localmente

---

# Tecnologias Utilizadas

- Flutter
- Dart
- Hive
- Hive Flutter
- GetIt
- Mobx

---

# Estrutura do Projeto

```txt
lib/
├── models/
├── repositories/
├── screens/
├── services/
├── stores/
├── widgets/
├── colors.dart
└── main.dart
```

---

# Funcionalidades

## Decks

O usuário pode:

- Criar decks
- Visualizar decks
- Selecionar decks

### Dados do Deck

- Título

---

## Cartões

O usuário pode:

- Adicionar cartões
- Visualizar cartões

### Dados do Cartão

- Pergunta
- Resposta

---

## Quiz

Fluxo do quiz:

1. Exibe pergunta
2. Usuário clica em:
   - Visualizar resposta
3. Exibe resposta
4. Usuário responde:
   - Acertei
   - Errei
5. Próximo cartão
6. Resultado final:
   - Total de acertos
   - Total de erros
   - Quantidade de cartões

---

# Persistência Local

O projeto utiliza Hive para:

- Salvar decks
- Salvar cartões
- Persistir dados localmente

---

# Como Executar

## Instalar dependências

```bash
flutter pub get
```

## Executar o projeto

```bash
flutter run
```

## Verificar erros

```bash
flutter analyze
```

---

# Organização do Projeto

## models/

Contém:

- DeckModel
- CardModel

## repositories/

Responsável pela persistência dos dados.

## stores/

Gerenciamento de estado da aplicação.

## screens/

Telas do aplicativo.

## widgets/

Widgets reutilizáveis.

## services/

Inicialização e configuração do Hive.

---

# Fluxo do Aplicativo

## Home

Lista todos os decks cadastrados.

## Novo Deck

Permite criar um novo deck.

## Deck

Exibe:

- Nome do deck
- Quantidade de cartões
- Lista de cartões

## Novo Cartão

Permite cadastrar:

- Pergunta
- Resposta

## Quiz

Executa o fluxo completo de perguntas e respostas.

## Resultado Final

Exibe:

- Pontuação
- Quantidade de acertos
- Quantidade de erros

---

# Regras do Projeto

- Não criar projetos duplicados
- Não criar estruturas paralelas
- Não criar arquivos `_copy`, `_old`, `_backup`
- Sempre reutilizar código existente
- Manter código simples e organizado

---

# Status do Projeto

✅ Cadastro de decks  
✅ Cadastro de cartões  
✅ Fluxo de quiz  
✅ Resultado final  
✅ Persistência local com Hive

---

# Autor

Lucas Fernandes
