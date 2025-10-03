*** Settings ***
Resource    ../../resources/keywords.robot
Suite Setup    Setup Suite

*** Test Cases ***
Criar produto válido
    ${timestamp}=    Get Current Date    result_format=epoch
    ${headers}=    Create Dictionary    Authorization=${TOKEN}
    &{body}=    Create Dictionary    nome=Produto RF ${timestamp}    preco=100    descricao=Produto teste    quantidade=10
    ${resp}=    POST On Session    api    /produtos    json=&{body}    headers=${headers}
    Should Be Equal As Integers    ${resp.status_code}    201
