*** Settings ***
Documentation     A shared resource file containing common variables and keywords for the DemoBlaze automation project.
Library           SeleniumLibrary
Library           RequestsLibrary

*** Variables ***
${BROWSER}        Chrome
${BASE_URL}       https://www.demoblaze.com/
${API_BASE_URL}   https://jsonplaceholder.typicode.com/
${DELAY}          0.5s 

*** Keywords ***
Open DemoBlaze Application
    Open Browser    ${BASE_URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Speed    ${DELAY}

Close DemoBlaze Application
    Close Browser
