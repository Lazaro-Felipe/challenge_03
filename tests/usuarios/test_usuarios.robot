*** Settings ***
Resource    ../../resources/keywords.robot
Suite Setup    Setup Suite

*** Test Cases ***
Criar usuário válido
    ${timestamp}=    Get Current Date    result_format=epoch
    &{body}=    Create Dictionary    nome=Usuario RF    email=usuario_rf_${timestamp}@qa.com    password=12345    administrador=true
    ${resp}=    POST On Session    api    /usuarios    json=&{body}
    Should Be Equal As Integers    ${resp.status_code}    201
