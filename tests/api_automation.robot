*** Settings ***
Documentation     API automation test suite verifying product/post details.
Library           RequestsLibrary
Library           Collections

*** Variables ***
${API_BASE_URL}   https://jsonplaceholder.typicode.com

*** Test Cases ***
TC_004_API_Product_Verification
    [Documentation]    Sends a GET request to verify data consistency and HTTP status.
    
    # Create a session to the base URL
    Create Session    placeholder_api    ${API_BASE_URL}
    
    # Send the GET request to the specific endpoint
    ${response}=    GET On Session    placeholder_api    /posts/1
    
    # Verify the HTTP status code is 200 (OK)
    Status Should Be    200    ${response}
    
    # Parse the JSON response
    ${json_data}=    Set Variable    ${response.json()}
    
    # Assert that specific fields exist and match expected values
    Dictionary Should Contain Key    ${json_data}    id
    Dictionary Should Contain Key    ${json_data}    title
    Dictionary Should Contain Key    ${json_data}    body
    Should Be Equal As Integers      ${json_data}[id]    1
    
    # Log the response body for inspection in the terminal
    Log    \n--- API Response JSON ---\n${json_data}    console=True
