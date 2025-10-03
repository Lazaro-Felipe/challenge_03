*** Settings ***
Resource    ../../resources/keywords.robot
Suite Setup    Setup Suite

*** Test Cases ***
Listar carrinhos existentes
    ${resp}=    GET On Session    api    /carrinhos
    Should Be Equal As Integers    ${resp.status_code}    200
