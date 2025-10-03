# Guia de Integração QAlity Test Management

## 1. Configuração Inicial no Jira

### 1.1 Instalação do QAlity
1. Acesse **Jira Administration** → **Apps** → **Find new apps**
2. Pesquise por "QAlity Test Management"
3. Instale e configure as permissões necessárias

### 1.2 Criação do Projeto
1. Crie um novo projeto: **"ServeRest API Testing"**
2. Tipo: **Software Development**
3. Template: **Scrum** ou **Kanban**

## 2. Estrutura de Casos de Teste

### 2.1 Hierarquia Proposta
```
ServeRest API Testing/
├── Test Plans/
│   └── Sprint Testing Plan
├── Test Cases/
│   ├── Authentication/
│   │   ├── TC001 - Login Válido
│   │   └── TC005 - Login Inválido
│   ├── Users/
│   │   ├── TC002 - Criar Usuário Válido
│   │   └── TC006 - Usuário Senha Longa
│   ├── Products/
│   │   ├── TC003 - Criar Produto Válido
│   │   └── TC008 - Produto Duplicado
│   └── Carts/
│       ├── TC004 - Listar Carrinhos
│       └── TC009 - Excluir Carrinho Vazio
└── Test Executions/
    └── Execução Sprint [Data]
```

### 2.2 Template de Caso de Teste
```
Título: [ID] - [Nome do Cenário]
Módulo: [Authentication/Users/Products/Carts]
Prioridade: [Alta/Média/Baixa]
Tipo: [Automatizado/Manual]
Pré-condições: [Requisitos para execução]
Passos:
1. [Passo detalhado]
2. [Passo detalhado]
Resultado Esperado: [Comportamento esperado]
Dados de Teste: [Inputs necessários]
```

## 3. Casos de Teste Detalhados

### 3.1 Testes Automatizados

#### TC001 - Login com Credenciais Válidas
- **Módulo**: Authentication
- **Prioridade**: Alta
- **Tipo**: Automatizado
- **Pré-condições**: API ServeRest disponível
- **Passos**:
  1. Enviar POST para /login
  2. Body: {"email": "fulano@qa.com", "password": "teste"}
  3. Validar response status 200
  4. Validar presença do token Bearer
- **Resultado Esperado**: Login realizado com sucesso, token retornado
- **Dados de Teste**: Email: fulano@qa.com, Password: teste

#### TC002 - Criar Usuário Válido
- **Módulo**: Users
- **Prioridade**: Alta
- **Tipo**: Automatizado
- **Pré-condições**: API ServeRest disponível
- **Passos**:
  1. Gerar timestamp único
  2. Enviar POST para /usuarios
  3. Body: {"nome": "Usuario RF", "email": "usuario_rf_[timestamp]@qa.com", "password": "12345", "administrador": "true"}
  4. Validar response status 201
- **Resultado Esperado**: Usuário criado com sucesso
- **Dados de Teste**: Nome: Usuario RF, Email único, Password: 12345

#### TC003 - Criar Produto Válido
- **Módulo**: Products
- **Prioridade**: Alta
- **Tipo**: Automatizado
- **Pré-condições**: Token de autenticação válido
- **Passos**:
  1. Obter token de autenticação
  2. Gerar timestamp único
  3. Enviar POST para /produtos com Authorization header
  4. Body: {"nome": "Produto RF [timestamp]", "preco": 100, "descricao": "Produto teste", "quantidade": 10}
  5. Validar response status 201
- **Resultado Esperado**: Produto criado com sucesso
- **Dados de Teste**: Nome único, Preço: 100, Quantidade: 10

#### TC004 - Listar Carrinhos Existentes
- **Módulo**: Carts
- **Prioridade**: Média
- **Tipo**: Automatizado
- **Pré-condições**: API ServeRest disponível
- **Passos**:
  1. Enviar GET para /carrinhos
  2. Validar response status 200
  3. Validar estrutura do JSON response
- **Resultado Esperado**: Lista de carrinhos retornada
- **Dados de Teste**: Nenhum

### 3.2 Testes Manuais

#### TC005 - Login com Senha Incorreta
- **Módulo**: Authentication
- **Prioridade**: Alta
- **Tipo**: Manual
- **Pré-condições**: API ServeRest disponível
- **Passos**:
  1. Enviar POST para /login
  2. Body: {"email": "fulano@qa.com", "password": "senhaerrada"}
  3. Validar response status 401
  4. Validar mensagem de erro
- **Resultado Esperado**: Erro de autenticação retornado
- **Dados de Teste**: Email válido, Password inválida

#### TC006 - Usuário com Senha > 10 Caracteres
- **Módulo**: Users
- **Prioridade**: Média
- **Tipo**: Manual
- **Pré-condições**: API ServeRest disponível
- **Passos**:
  1. Enviar POST para /usuarios
  2. Body com senha de 15 caracteres
  3. Validar comportamento da API
- **Resultado Esperado**: Validar se aceita ou rejeita senha longa
- **Dados de Teste**: Password: "senhamuitolonga123"

## 4. Execução de Testes

### 4.1 Criando uma Execução
1. Acesse **QAlity** → **Test Executions**
2. Clique em **"Create Test Execution"**
3. Nome: "Execução Sprint [Data] - ServeRest"
4. Adicione os casos de teste relevantes
5. Atribua responsáveis

### 4.2 Executando Testes Automatizados
1. Execute: `robot tests/`
2. Colete evidências (log.html, report.html)
3. No QAlity, marque os testes como:
   - ✅ **PASSED** se sucesso
   - ❌ **FAILED** se falha
   - ⚠️ **BLOCKED** se impedimento
4. Anexe evidências nos casos

### 4.3 Executando Testes Manuais
1. Siga os passos detalhados de cada caso
2. Documente resultados observados
3. Capture screenshots quando necessário
4. Atualize status no QAlity

## 5. Relatórios e Métricas

### 5.1 Dashboard Sugerido
- **Taxa de Sucesso**: % de testes passando
- **Cobertura**: Casos executados vs planejados
- **Tendência**: Evolução ao longo do tempo
- **Defeitos**: Bugs encontrados por módulo

### 5.2 Relatório Semanal
```
Período: [Data início] - [Data fim]
Testes Executados: X
Testes Passaram: Y (Z%)
Defeitos Encontrados: N
Módulos Testados: Authentication, Users, Products, Carts
Observações: [Comentários relevantes]
```

## 6. Integração com Automação

### 6.1 Importação de Resultados
- Configure webhook para receber resultados do Robot Framework
- Use o arquivo `output.xml` para atualização automática
- Implemente parser para converter XML em updates do QAlity

### 6.2 Notificações
- Configure alertas para falhas de teste
- Integre com Slack/Teams para notificações
- Crie regras de escalação para defeitos críticos

---
**Próximos Passos**:
1. Criar os casos de teste no QAlity seguindo este guia
2. Executar primeira rodada de testes manuais
3. Configurar integração com automação
4. Estabelecer rotina de execução e relatórios