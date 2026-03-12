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

TC_002_Product_Browse_Add_To_Cart
    [Documentation]    Logs in, browses for a specific phone, adds it to the cart, and verifies it.
    
    # Log in with a pre-existing demo user
    Click Link    id=login2
    Wait Until Element Is Visible    id=logInModal    timeout=5s
    Input Text    id=loginusername    testuser_demo123
    Input Text    id=loginpassword    testpassword
    Click Button    xpath=//button[text()='Log in']
    
    # Wait for login to complete by checking for the "Welcome" message
    Wait Until Element Is Visible    id=nameofuser    timeout=5s
    
    # Navigate to the "Phones" category 
    # (It's usually the default page, but clicking it ensures we are in the right state)
    Click Link    xpath=//a[text()='Phones']
    
    # Select a specific phone
    Wait Until Element Is Visible    xpath=//a[text()='Samsung galaxy s6']    timeout=5s
    Click Link    xpath=//a[text()='Samsung galaxy s6']
    
    # Verify the product details page loads correctly
    Wait Until Element Is Visible    xpath=//h2[text()='Samsung galaxy s6']    timeout=5s
    
    # Click "Add to cart"
    Click Link    xpath=//a[text()='Add to cart']
    
    # Accept the "Product added" alert
    Alert Should Be Present    Product added.    action=ACCEPT    timeout=5s
    
    # Navigate to the "Cart"
    Click Link    id=cartur
    
    # Verify the added product is visible in the cart
    Wait Until Element Is Visible    xpath=//td[text()='Samsung galaxy s6']    timeout=5s

TC_003_Place_Order
    [Documentation]    Adds an item to the cart, fills out the checkout form, and verifies the purchase confirmation.
    
    # Pre-requisite: Quickly add a product to the cart (Guest mode)
    Wait Until Element Is Visible    xpath=//a[text()='Samsung galaxy s6']    timeout=5s
    Click Link    xpath=//a[text()='Samsung galaxy s6']
    Wait Until Element Is Visible    xpath=//a[text()='Add to cart']    timeout=5s
    Click Link    xpath=//a[text()='Add to cart']
    Alert Should Be Present    Product added.    action=ACCEPT    timeout=5s
    
    # Navigate to the Cart
    Click Link    id=cartur
    
    # Click "Place Order"
    Wait Until Element Is Visible    xpath=//button[text()='Place Order']    timeout=5s
    Click Button    xpath=//button[text()='Place Order']
    
    # Fill in all required order details (Wait for modal first)
    Wait Until Element Is Visible    id=orderModal    timeout=5s
    Input Text    id=name       Test User
    Input Text    id=country    Kenya
    Input Text    id=city       Nairobi
    Input Text    id=card       1234567890123456
    Input Text    id=month      12
    Input Text    id=year       2026
    
    # Click "Purchase"
    Click Button    xpath=//button[text()='Purchase']
    
    # Verify the "Thank you for your purchase!" message
    Wait Until Element Is Visible    xpath=//h2[text()='Thank you for your purchase!']    timeout=5s
    
    # Capture and log the confirmation details (Id and Amount)
    # The details are stored inside a paragraph with the class 'lead text-muted'
    ${confirmation_data}=    Get Text    xpath=//p[contains(@class, 'lead')]
    
    # We use console=True so it prints directly to the terminal when running the test
    Log    \n--- Purchase Confirmation Details ---\n${confirmation_data}    console=True
    
    # Close the confirmation dialog
    Click Button    xpath=//button[text()='OK']
