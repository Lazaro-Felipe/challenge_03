# Estratégia de Testes - ServeRest API

## 1. Análise do Planejamento Inicial

### 1.1 O que funcionou bem?
✅ **Identificação correta dos fluxos críticos**
- Login, CRUD de usuários, produtos e carrinhos são realmente os cenários principais
- Priorização adequada dos testes de alta importância

✅ **Escolha adequada da ferramenta**
- Robot Framework se mostrou eficiente para testes de API
- Sintaxe clara e relatórios detalhados

### 1.2 O que precisa melhorar?
⚠️ **Cobertura de cenários negativos**
- Foco inicial apenas em happy path
- Necessário incluir mais validações de erro

⚠️ **Gestão de dados de teste**
- Problemas iniciais com dados duplicados
- Implementação de timestamps únicos resolveu

⚠️ **Documentação de casos de teste**
- Casos iniciais muito básicos
- Necessário detalhar pré-condições e validações

## 2. Estratégia Refinada

### 2.1 Abordagem Híbrida
```
Testes Manuais (55%)     Testes Automatizados (45%)
├── Exploratórios        ├── Smoke Tests
├── Cenários Negativos   ├── Regressão
├── Validações de UX     ├── Contratos de API
└── Casos de Borda       └── Fluxos Críticos
```

### 2.2 Critérios de Decisão Atualizados

#### Automatizar quando:
- ✅ Fluxo crítico de negócio
- ✅ Teste repetitivo (regressão)
- ✅ Validação de contrato estável
- ✅ Dados de entrada previsíveis
- ✅ Resultado determinístico

#### Manter manual quando:
- ⚠️ Cenário exploratório
- ⚠️ Validação de experiência do usuário
- ⚠️ Regra de negócio instável
- ⚠️ Teste de exceção complexa
- ⚠️ Validação visual/comportamental

## 3. Rodada de Execução Atual

### 3.1 Fase 1: Testes Automatizados (Diário)
```bash
# Execução automática
robot tests/
```
- **Duração**: ~30 segundos
- **Frequência**: A cada commit
- **Cobertura**: Fluxos críticos (4 cenários)

### 3.2 Fase 2: Testes Manuais (Semanal)
- **Ferramenta**: QAlity Test Management
- **Duração**: ~2 horas
- **Cobertura**: Cenários negativos e exploratórios (5 cenários)

### 3.3 Fase 3: Testes de Aceitação (Release)
- Execução completa de todos os cenários
- Validação final antes da entrega
- Documentação de evidências

## 4. Melhorias Implementadas

### 4.1 Técnicas
- ✅ **Timestamps únicos** para evitar conflitos de dados
- ✅ **Keywords reutilizáveis** para manutenibilidade
- ✅ **Validações de status HTTP** adequadas
- ✅ **Tratamento correto de JSON responses**

### 4.2 Estruturais
- ✅ **Separação clara** entre resources e tests
- ✅ **Organização por módulos** (login, usuarios, produtos, carrinhos)
- ✅ **Documentação atualizada** e versionada
- ✅ **Relatórios estruturados** para QAlity

### 4.3 Processuais
- ✅ **Integração com Git** para versionamento
- ✅ **Padronização de nomenclatura** de testes
- ✅ **Critérios claros** de automação vs manual
- ✅ **Métricas de qualidade** definidas

## 5. Próximos Passos

### 5.1 Curto Prazo (1-2 semanas)
- [ ] Implementar mais cenários negativos automatizados
- [ ] Configurar integração contínua (CI/CD)
- [ ] Criar dashboard de métricas
- [ ] Documentar casos manuais no QAlity

### 5.2 Médio Prazo (1 mês)
- [ ] Implementar testes de performance
- [ ] Adicionar validações de segurança
- [ ] Criar ambiente de dados de teste isolado
- [ ] Implementar testes de contrato (Pact)

### 5.3 Longo Prazo (3 meses)
- [ ] Automação de deploy de testes
- [ ] Monitoramento contínuo da API
- [ ] Testes de carga automatizados
- [ ] Integração com ferramentas de observabilidade

## 6. Lições Aprendidas

### 6.1 Técnicas
- **Robot Framework** é excelente para APIs REST
- **Timestamps únicos** resolvem problemas de dados duplicados
- **Separação de concerns** facilita manutenção

### 6.2 Estratégicas
- **Nem tudo precisa ser automatizado** - foco no que agrega valor
- **Documentação clara** é fundamental para manutenibilidade
- **Feedback rápido** é mais importante que cobertura 100%

### 6.3 Processuais
- **Versionamento** de testes é tão importante quanto código
- **Métricas simples** são mais efetivas que dashboards complexos
- **Colaboração** entre dev e QA acelera a entrega

---
**Conclusão**: A estratégia atual balanceia eficiência (automação dos fluxos críticos) com qualidade (validação manual dos cenários complexos), resultando em uma cobertura adequada com tempo de execução otimizado.