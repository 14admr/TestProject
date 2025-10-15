*** Settings ***
Documentation   UltimateQA Complicated Page.
Resource        ../Resources/ComplicatedPage.resource
Resource        ../Resources/Env.resource
Suite Setup     Open Complicated Page In Edge
Suite Teardown  Close All Browsers

*** Test Cases ***
Click First Button In Buttons Section
    Click First Button
    Location Should Contain     complicated-page

# Click All Buttons (12)
#     Click All 12 Buttons
#     Location Should Contain     complicated-page

# Click All Social Links (10)
#     Click All 10 Social Links
#     Location Should Contain     complicated-page

Open Toggle And See Content
    Toggle And Verify
    Page Should Contain Element     ${TOGGLE_CONTENT}

Submit First Contact Form
    Fill Contact Form 0 And Submit
    Wait Until Page Contains        Thanks for contacting us        timeout=${DEFAULT_TIMEOUT}

Attempt A Login (First Block)
    Attempt Login (First Block)
    Location Should Contain         backoffice
