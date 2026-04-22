*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}=    https://www.tutorialspoint.com/selenium/practice/selenium_automation_practice.php
${Browser}=    chrome

*** Test Cases ***
cocher radio et checkbox
    Open Browser        ${URL}    ${Browser}
    Maximize Browser Window
    ${titrePage}=    Get Title
    Log       ${titrePage}
    Log To Console       ${titrePage}
    Tit le Should Be    Selenium Practice - Student Registration Form
    sleep    3s
    Click Element      id:gender    
    Select Checkbox        id:hobbies
    Sleep    3s
    Unselect Checkbox          id:hobbies
    Select From List By Label    id:demo_basic    option 2






*** Keywords ***
