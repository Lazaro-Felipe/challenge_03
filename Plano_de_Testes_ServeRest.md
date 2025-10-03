# Plano de Testes - ServeRest API

## 1. Introdução
Este documento apresenta o planejamento de testes para a API ServeRest, incluindo estratégia de testes manuais e automatizados.

## 2. Escopo dos Testes

### 2.1 Funcionalidades Testadas
- **Autenticação**: Login de usuários
- **Usuários**: CRUD de usuários
- **Produtos**: CRUD de produtos
- **Carrinhos**: Gerenciamento de carrinhos de compra

### 2.2 Ambiente de Teste
- **URL Base**: https://compassuol.serverest.dev
- **Documentação**: https://serverest.dev

## 3. Estratégia de Testes

### 3.1 Pirâmide de Testes
```
    /\
   /UI\     <- Poucos testes E2E
  /____\
 /      \
/  API   \   <- Foco principal (testes automatizados)
\________/
 \      /
  \Unit/     <- Testes unitários (responsabilidade do dev)
   \__/
```

### 3.2 Critérios de Automação
**Automatizar quando:**
- Fluxos críticos de negócio
- Testes repetitivos
- Validações de contratos de API
- Testes de regressão

**Manter manual quando:**
- Testes exploratórios
- Validações de UX/UI
- Cenários de exceção complexos
- Testes sujeitos a mudanças frequentes

## 4. Casos de Teste

### 4.1 Testes Automatizados (Robot Framework)

#### 4.1.1 Autenticação
| ID | Cenário | Prioridade | Status |
|----|---------|------------|--------|
| TC001 | Login com credenciais válidas | Alta | ✅ Implementado |

#### 4.1.2 Usuários
| ID | Cenário | Prioridade | Status |
|----|---------|------------|--------|
| TC002 | Criar usuário válido | Alta | ✅ Implementado |

#### 4.1.3 Produtos
| ID | Cenário | Prioridade | Status |
|----|---------|------------|--------|
| TC003 | Criar produto válido | Alta | ✅ Implementado |

#### 4.1.4 Carrinhos
| ID | Cenário | Prioridade | Status |
|----|---------|------------|--------|
| TC004 | Listar carrinhos existentes | Média | ✅ Implementado |

### 4.2 Testes Manuais

#### 4.2.1 Cenários Negativos
| ID | Cenário | Prioridade | Justificativa |
|----|---------|------------|---------------|
| TC005 | Login com senha incorreta | Alta | Validação exploratória de segurança |
| TC006 | Usuário com senha > 10 caracteres | Média | Regra de negócio sujeita a mudanças |
| TC007 | Email de provedor proibido | Baixa | Validação de regras específicas |
| TC008 | Produto duplicado | Média | Comportamento de exceção |
| TC009 | Exclusão de carrinho sem produto | Baixa | Cenário de borda |

## 5. Execução dos Testes

### 5.1 Testes Automatizados
- **Frequência**: A cada commit/push
- **Ferramenta**: Robot Framework
- **Relatórios**: HTML + XML para integração
- **Comando**: `robot tests/`

### 5.2 Testes Manuais
- **Frequência**: Semanalmente ou antes de releases
- **Ferramenta**: QAlity Test Management (Jira)
- **Documentação**: Casos detalhados no Jira

## 6. Critérios de Aceite
- **Cobertura mínima**: 80% dos fluxos críticos automatizados
- **Taxa de sucesso**: 100% dos testes automatizados devem passar
- **Performance**: Execução completa em < 2 minutos

## 7. Riscos e Mitigações
| Risco | Impacto | Mitigação |
|-------|---------|-----------|
| API indisponível | Alto | Monitoramento contínuo + fallback |
| Mudanças de contrato | Médio | Versionamento de testes |
| Dados de teste conflitantes | Baixo | Timestamps únicos |

## 8. Cronograma
- **Semana 1**: Implementação dos testes automatizados ✅
- **Semana 2**: Integração com QAlity + execução manual
- **Semana 3**: Refinamentos e melhorias
- **Semana 4**: Documentação final e entrega

## 9. Métricas de Qualidade
- **Defeitos encontrados**: 0 (API estável)
- **Cobertura de automação**: 44% (4/9 cenários)
- **Tempo de execução**: ~30 segundos
- **Taxa de sucesso**: 100%

---
**Última atualização**: $(Get Current Date)
**Responsável**: Equipe de QA