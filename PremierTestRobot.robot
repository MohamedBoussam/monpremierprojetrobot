*** Settings ***
Resource    Ressource1.resource
Documentation    suite de test pour tester login

*** Test Cases ***
valider connexion réussite
    Given ouvrir le navigateur sur le site salesforce
    when renseigner le formulaire de login avec des identifients non valides
    then valider que message d'erreur s'affiche

