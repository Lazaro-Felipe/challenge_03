# Refinamento de Testes Automatizados

## Automatizados
- Login válido (POST /login)
- Criar usuário válido (POST /usuarios)
- Criar produto válido (POST /produtos)
- Criar carrinho com produto válido (POST /carrinhos)

## Apenas manuais
- Login inválido (senha incorreta).
- Usuário com senha > 10 caracteres.
- Usuário com e-mail de provedor proibido.
- Produto duplicado.
- Exclusão de carrinho sem produto.

## Justificativa
Os cenários automatizados foram escolhidos por representarem os **fluxos críticos** da aplicação.  
Os manuais foram mantidos para validação exploratória e por estarem sujeitos a mudanças de regra de negócio.
