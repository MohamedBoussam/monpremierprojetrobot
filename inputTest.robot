*** Settings ***
Library    SeleniumLibrary
*** Variables ***
${URL}=    https://login.salesforce.com/
${Browser}=    chrome

*** Test Cases ***
Tester les input boxes
    Open Browser    ${URL}    ${Browser}
    Maximize Browser Window
    ${titrePage}=    Get Title
    Log       ${titrePage}
    Log To Console       ${titrePage}
    Title Should Be    Connexion | Salesforce
    Element Should Be Visible   id:username
    Clear Element Text    id:username
    Input Text    id:username    ayoub test
    Element Should Be Visible   id:password
    Clear Element Text    id:password
    Input Password    id:password    test
    Click Button    id:Login
    Sleep    2s
    Element Should Be Visible    id:error
     

*** Keywords ***

