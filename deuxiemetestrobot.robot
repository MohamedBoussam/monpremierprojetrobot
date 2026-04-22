*** Settings ***
Resource    ressource2.resource
Documentation    suite de test pour tester login

*** Test Cases ***
valider connexion echouée
    Given ouvrir le navigateur sur le site orange demo
    when renseigner le formulaire de login avec des identifients valides
    then voir le message dans la page d accueil
