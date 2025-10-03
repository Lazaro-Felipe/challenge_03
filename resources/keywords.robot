*** Settings ***
Library    RequestsLibrary
Library    Collections
Library    BuiltIn
Library    DateTime
Resource   ./variables.robot

*** Keywords ***
Start Session
    Create Session    api    ${BASE_URL}

Login As Admin
    [Documentation]    Faz login e guarda o token
    &{body}=    Create Dictionary    email=${ADMIN_EMAIL}    password=${ADMIN_PASSWORD}
    ${resp}=    POST On Session    api    /login    json=&{body}
    Should Be Equal As Integers    ${resp.status_code}    200
    ${json}=    Set Variable    ${resp.json()}
    ${token}=    Set Variable    ${json}[authorization]
    Set Global Variable    ${TOKEN}    ${token}
    RETURN    ${token}

Setup Suite
    Start Session
    Login As Admin
