*** Settings ***
Library    SeleniumLibrary

*** Keywords ***
ouvrir le navigateur sur le site orange demo
    [Documentation]    Ouvrir Le Navigateur
    Open Browser    https://opensource-demo.orangehrmlive.com/web/index.php/auth/login    chrome
    Maximize Browser Window
renseigner le formulaire de login avec des identifients valides
    Input Text    name:username    Admin
    Input Password    name:password    admin123
    Click Button    type:submit
    sleep    5

voir le message dans la page d accueil
    Element Text Should Be
