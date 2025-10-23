*** Settings ***
Library      SeleniumLibrary
Variables    ./locators.py
Variables    ./testData.py

*** Keywords ***

Sign Up
    Open Browser    ${baseUrl}    Chrome
    Maximize Browser Window
    Wait Until Element Is Visible    ${signUpButton}    10s
    Click Element    ${signUpButton}

    
    Wait Until Element Is Visible    ${signUpUsername}    10s
    Sleep    1s                      # optional but helps
    Scroll Element Into View        ${signUpUsername}
    Wait Until Element Is Enabled   ${signUpUsername}    5s

    Input Text    ${signUpUsername}    ${login}
    Input Password    ${signUpPassword}    ${password}
    Click Element    ${signUpFormButton}
    Sleep    1s
    Handle Alert  timeout=10s
    Sleep    1s



Log In
    Open Browser    ${baseUrl}    Chrome
    Maximize Browser Window

    Wait Until Element Is Visible    ${logInButton}    10s
    Click Element    ${logInButton}

    Wait Until Element Is Visible    ${loginUsernameField}    10s
    Sleep    10s    
    Scroll Element Into View    ${loginUsernameField}

    Input Text    ${loginUsernameField}    ${login}
    Input Password    ${loginPasswordField}    ${password}
    Click Element    ${logInFormButton}
    Sleep    2s



Log Out
    Wait Until Element Is Visible    ${logOutButton}    10s
    Click Element    ${logOutButton}
    Sleep    1s

Buy Product
    Click Element    ${productLink}
    Wait Until Element Is Visible    ${addToCartButton}    10s
    Click Element    ${addToCartButton}
    Sleep    2s
    Handle Alert
    Click Element    ${cartLink}
    Wait Until Element Is Visible    ${placeOrderButton}    10s
    Click Element    ${placeOrderButton}
    Sleep    2s
    Click Element    ${closeButton}
    Sleep    1s

Close ALL Tabs
    Close All Browsers

