*** Settings ***
Library    SeleniumLibrary
Library    RequestsLibrary
Library    JSONLibrary
Library    Collections
Library    ../Resources/env_loader.py
Library    ../Resources/env_loader.py
Resource   ../Resources/resources.resource

*** Variables ***
${endpoint}    /todos/
${para}        1

*** TestCases ***
Test For GET Method Data
    Getting Data From GET Method    ${endpoint}    ${para}
    Getting Data From GET Method    ${endpoint}    2

Test For POST Method
    ${body}=    create dictionary    title=ganesh    body=I Am GT    userId=1
    ${header}=    create dictionary    Content-Type=application/json; charset=UTF-8
    Sending Data From POST Method    /posts/    ${body}    ${header}

Test For PUT Method
    ${body}=    create dictionary    title=ganeshtelore    body=I Am Ganesh Telore    userId=101
    ${header}=    create dictionary    Content-Type=application/json; charset=UTF-8
    Sending PUT Request     /posts/1    ${body}    ${header}

Test For PATCH Method
    ${body}=    create dictionary    title=Ganesh Telore
    ${header}=    create dictionary    Content-Type=application/json; charset=UTF-8
    Sending PATCH Request     /posts/1    ${body}    ${header}

Test For DELETE Method
    Sending DELETE Request     /posts/1
