*** Settings ***
Resource    ../recources/recources.robot
Suite Teardown    Close ALL Tabs

*** Test Cases ***
LOGIN_TEST
    Sign Up
    Log In
    Buy Product
    Log Out
