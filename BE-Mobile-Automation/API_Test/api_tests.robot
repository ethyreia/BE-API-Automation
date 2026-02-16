*** Settings ***
Library    RequestsLibrary
Library    Collections

*** Variables ***
${BASE_URL}     https://jsonplaceholder.typicode.com

*** Test Cases ***
Verify User One Has Correct Email
    [Documentation]    Test a GET request to verify user data
    Create Session    api_session    ${BASE_URL}
    
    # Sending the request to the /users/1 endpoint
    ${response}=      GET On Session    api_session    /users/1
    
    # 1. Check Status Code (200 means Success)
    Status Should Be    200    ${response}
    
    # 2. Extract and verify data from the JSON response
    ${user_data}=       Set Variable    ${response.json()}
    Should Be Equal As Strings    Sincere@april.biz    ${user_data}[email]
    
    Log To Console      \nVerified Email for: ${user_data}[name]

Verify Creating A Post
    [Documentation]    Test a POST request to send data to the server
    # Adding verify=True helps with the HTTPS warning
    Create Session    api_session    ${BASE_URL}    verify=${True}
    
    ${body}=          Create Dictionary    title=Robot_Backend    body=Testing APIs is fast    userId=1
    ${response}=      POST On Session    api_session    /posts    json=${body}
    
    # 201 means 'Created Successfully'
    Status Should Be    201    ${response}
    Log To Console      \nCreated Post ID: ${response.json()}[id]