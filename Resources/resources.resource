*** Settings ***
Library    SeleniumLibrary
Library    RequestsLibrary
Library    JSONLibrary
Library    Collections

*** Variables ***
${statuscode}=    200

*** Keywords ***
Getting Data From GET Method
    [Arguments]    ${endpoint}    ${para}
    ${url}=    Get Env Var    URL
    Create Session    sess    ${url}    verify=true
    ${resp}    GET On Session    sess    ${endpoint}   params=query=1
    Status Should Be    200    ${resp}
    ${data}=    Set Variable    ${resp.json()}
    Log To Console    ${data}
    Log To Console    All data => ${data[0]}[userId]
    Status Code Should Be    ${resp}    200
    Data Should Contain Value    ${resp}    delectus aut autem
    Content Type Should Be    ${resp}    application/json; charset=utf-8

Sending Data From POST Method
    [Arguments]    ${endpoint}    ${data}    ${header}
    ${url}=    Get Env Var    URL
    Create Session    mysession    ${url}    verify=true
    ${resp}=    POST On Session    mysession    ${endpoint}    json=${data}    headers=${header}
    Status Code Should Be    ${resp}    201
    Data Should Contain Value    ${resp}    ganesh
    Log To Console    ${resp.content}
    Content Type Should Be    ${resp}    application/json; charset=utf-8

Sending PUT Request
    [Arguments]    ${endpoint}    ${data}    ${header}
    ${url}=    Get Env Var    URL
    Create Session    mysession    ${url}    verify=true
    ${resp}=    PUT on session    mysession    ${endpoint}    json=${data}    headers=${header}
    Status Code Should Be    ${resp}    200
    Data Should Contain Value    ${resp}    ganeshtelore
    log to console    ${resp.content}

Sending PATCH Request
    [Arguments]    ${endpoint}    ${data}    ${header}
    ${url}=    Get Env Var    URL
    Create Session    mysession    ${url}    verify=true
    ${resp}=    patch on session    mysession    ${endpoint}    json=${data}    headers=${header}
    Status Code Should Be    ${resp}    200
    Data Should Contain Value    ${resp}    Ganesh Telore
    log to console    ${resp.content}

Sending DELETE Request
    [Arguments]    ${endpoint}
    ${url}=    Get Env Var    URL
    Create Session    mysession    ${url}    verify=true
    ${resp}=    delete on session    mysession    ${endpoint}
    Status Code Should Be    ${resp}    200
    Should be empty    ${resp.json()}
    log to console    ${resp.content}


#Assertions
Status Code Should Be
    [Arguments]    ${response}    ${code}
    ${status_code}    Convert to string    ${response.status_code}
    should be equal    ${status_code}    ${code}

Data Should Contain Value
    [Arguments]    ${response}    ${value}
    ${data}    convert to string    ${response.content}
    should contain    ${data}    ${value}

Content Type Should Be
    [Arguments]    ${response}    ${value}
    ${headers}=    convert to string    ${response.headers}
    Log To Console    ${headers}
    ${key}=    get from dictionary    ${headers}    Content-Type
    should be equal    ${key}    ${value}

