*** Settings ***
Resource    ../../resources/keywords.robot
Suite Setup    Setup Suite

*** Test Cases ***
Login com credenciais válidas
    ${token}=    Login As Admin
    Should Contain    ${token}    Bearer
