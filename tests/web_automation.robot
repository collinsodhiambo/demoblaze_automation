*** Settings ***
Documentation     Web automation test suite for the DemoBlaze e-commerce website.
Resource          ../resources/common.robot
Library           String

# This ensures the browser opens before each test and closes after, keeping tests independent.
Test Setup        Open DemoBlaze Application
Test Teardown     Close DemoBlaze Application

*** Test Cases ***
TC_001_User_Registration
    [Documentation]    Verifies that a new user can successfully register.
    
    # Generate a unique username to avoid conflicts
    ${random_string}=    Generate Random String    6    [LOWER]
    ${username}=         Set Variable    robot_${random_string}
    ${password}=         Set Variable    SecurePassword123!
    
    # Open the Sign Up modal
    Click Link    id=signin2
    Wait Until Element Is Visible    id=signInModal    timeout=5s
    
    # Fill in the credentials
    Input Text    id=sign-username    ${username}
    Input Text    id=sign-password    ${password}
    
    # Submit the form
    Click Button    xpath=//button[text()='Sign up']
    
    # Verify the success alert and accept it
    Alert Should Be Present    Sign up successful.    action=ACCEPT
