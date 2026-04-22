*** Settings ***
Library    SeleniumLibrary

*** Keywords ***
ouvrir le navigateur sur le site salesforce
    [Documentation]    Ouvrir Le Navigateur
    Open Browser    https://login.salesforce.com/    chrome
    Maximize Browser Window
renseigner le formulaire de login avec des identifients non valides
    Input Text    name:username    testuser
    Input Password    name:pw    testpw
    Click Button    name:Login
    Sleep    3
valider que message d'erreur s'affiche
    Element Text Should Be    id:error    Erreur : Vérifiez votre nom d'utilisateur et votre mot de passe. Si vous ne parvenez toujours pas à vous connecter, contactez votre administrateur Salesforce.


