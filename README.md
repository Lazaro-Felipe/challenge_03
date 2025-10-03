# ServeRest API - Projeto de Testes Automatizados

## 📋 Visão Geral
Projeto de testes automatizados para a API ServeRest utilizando Robot Framework, com integração ao QAlity Test Management para gestão completa do ciclo de testes.

## 🚀 Tecnologias Utilizadas
- **Robot Framework** - Framework de automação
- **RequestsLibrary** - Biblioteca para testes de API
- **QAlity Test Management** - Gestão de casos de teste no Jira
- **Git** - Controle de versão

## 📁 Estrutura do Projeto
```
ServeRest_Robot/
├── resources/
│   ├── keywords.robot      # Keywords reutilizáveis
│   └── variables.robot     # Variáveis globais
├── tests/
│   ├── login/
│   │   └── test_login.robot
│   ├── usuarios/
│   │   └── test_usuarios.robot
│   ├── produtos/
│   │   └── test_produtos.robot
│   └── carrinhos/
│       └── test_carrinhos.robot
├── docs/
│   ├── Plano_de_Testes_ServeRest.md
│   ├── Estrategia_de_Testes.md
│   ├── QAlity_Integration_Guide.md
│   └── Refinamento.md
├── requirements.txt        # Dependências Python
├── README.md              # Este arquivo
└── run_tests.sh          # Script de execução
```

## ⚙️ Configuração do Ambiente

### Pré-requisitos
- Python 3.8+
- pip (gerenciador de pacotes Python)

### Instalação
```bash
# Clone o repositório
git clone <url-do-repositorio>
cd ServeRest_Robot

# Instale as dependências
pip install -r requirements.txt
```

### Dependências (requirements.txt)
```
robotframework==6.1.1
robotframework-requests==0.9.4
```

## 🧪 Execução dos Testes

### Executar todos os testes
```bash
robot tests/
```

### Executar testes específicos
```bash
# Apenas testes de login
robot tests/login/

# Apenas testes de usuários
robot tests/usuarios/

# Teste específico
robot tests/login/test_login.robot
```

### Opções úteis
```bash
# Executar com nível de log específico
robot --loglevel DEBUG tests/

# Gerar relatório em diretório específico
robot --outputdir results tests/

# Executar com tags específicas
robot --include smoke tests/
```

## 📊 Relatórios
Após a execução, são gerados automaticamente:
- **log.html** - Log detalhado da execução
- **report.html** - Relatório visual dos resultados
- **output.xml** - Dados estruturados para integração

## 🎯 Casos de Teste Implementados

### ✅ Testes Automatizados (4 casos)
| ID | Cenário | Módulo | Status |
|----|---------|--------|--------|
| TC001 | Login com credenciais válidas | Authentication | ✅ |
| TC002 | Criar usuário válido | Users | ✅ |
| TC003 | Criar produto válido | Products | ✅ |
| TC004 | Listar carrinhos existentes | Carts | ✅ |

### 📝 Testes Manuais (5 casos)
| ID | Cenário | Módulo | Justificativa |
|----|---------|--------|---------------|
| TC005 | Login com senha incorreta | Authentication | Validação exploratória |
| TC006 | Usuário com senha > 10 caracteres | Users | Regra de negócio instável |
| TC007 | Email de provedor proibido | Users | Validação específica |
| TC008 | Produto duplicado | Products | Comportamento de exceção |
| TC009 | Exclusão de carrinho sem produto | Carts | Cenário de borda |

## 🔧 Configurações da API

### Variáveis de Ambiente
```robot
${BASE_URL}       https://compassuol.serverest.dev
${ADMIN_EMAIL}    fulano@qa.com
${ADMIN_PASSWORD} teste
${TOKEN}          None  # Definido dinamicamente
```

### Endpoints Testados
- `POST /login` - Autenticação
- `POST /usuarios` - Criação de usuários
- `POST /produtos` - Criação de produtos
- `GET /carrinhos` - Listagem de carrinhos

## 📈 Métricas de Qualidade
- **Cobertura de Automação**: 44% (4/9 cenários)
- **Taxa de Sucesso**: 100% (4/4 testes passando)
- **Tempo de Execução**: ~30 segundos
- **Defeitos Encontrados**: 0

## 🔄 Integração Contínua
Os testes são executados automaticamente a cada:
- Commit no repositório
- Pull request
- Deploy para ambiente de teste

## 📋 QAlity Test Management
Para gestão completa dos casos de teste:
1. Acesse o Jira com QAlity instalado
2. Importe os casos usando `QAlity_Import.csv`
3. Execute os testes manuais conforme `QAlity_Integration_Guide.md`
4. Anexe evidências dos testes automatizados

## 🚧 Próximas Melhorias
- [ ] Implementar mais cenários negativos
- [ ] Configurar CI/CD pipeline
- [ ] Adicionar testes de performance
- [ ] Implementar testes de segurança
- [ ] Criar dashboard de métricas

## 📚 Documentação Adicional
- [Plano de Testes](Plano_de_Testes_ServeRest.md)
- [Estratégia de Testes](Estrategia_de_Testes.md)
- [Guia QAlity](QAlity_Integration_Guide.md)
- [Refinamento de Testes](Refinamento.md)

## 🤝 Contribuição
1. Fork o projeto
2. Crie uma branch para sua feature (`git checkout -b feature/nova-feature`)
3. Commit suas mudanças (`git commit -am 'Adiciona nova feature'`)
4. Push para a branch (`git push origin feature/nova-feature`)
5. Abra um Pull Request

## 📞 Contato
Para dúvidas ou sugestões sobre o projeto de testes, entre em contato com a equipe de QA.

---
**Última atualização**: $(Get Current Date)
**Versão**: 1.0.0