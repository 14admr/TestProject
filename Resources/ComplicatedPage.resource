*** Settings ***
Resource    ./Env.resource
Resource    ./Locators.resource
Library     SeleniumLibrary     timeout=${DEFAULT_TIMEOUT}  implicit_wait=0.5
Library     FakerLibrary

*** Keywords ***
Open Complicated Page In Edge
    Open Browser    ${BASE_URL}     ${BROWSER}
    Maximize Browser Window
    Wait Until Page Contains Element    ${PAGE_ANCHOR}

# ---- Helpers -------------------------------------------------------

Ensure On Complicated Page
    ${loc}=     Get Location
    IF  'complicated-page' not in '${loc}'
        Go To    ${BASE_URL}
    END
    Wait Until Page Contains Element    ${PAGE_ANCHOR}

Click And Settle On Same Page
    [Arguments]     ${locator}
    ${before}=      Get Location
    Scroll Element Into View    ${locator}
    Click Element   ${locator}
    Sleep   ${SHORT_PAUSE}
    ${after}=   Get Location
    IF  '${after}' != '${before}'
        Ensure On Complicated Page
    ELSE
        Wait Until Page Contains Element    ${PAGE_ANCHOR}
    END

# ---- Buttons section -----------------------------------------------

Click First Button
    Ensure On Complicated Page
    Click And Settle On Same Page   ${BTN1}

Click All 12 Buttons
    Ensure On Complicated Page
    FOR     ${B}    IN
    ...     ${BTN1}      ${BTN2}     ${BTN3}     ${BTN4}     ${BTN5}     ${BTN6}
    ...     ${BTN7}     ${BTN8}     ${BTN9}     ${BTN10}    ${BTN11}    ${BTN12}
            Click And Settle On Same Page   ${B}
    END

# ---- Social links (navigate away & come back each time) ------------

Click All 10 Social Links
    Ensure On Complicated Page
    FOR     ${S}    IN
    ...     ${SOCIAL1}  ${SOCIAL2}  ${SOCIAL3}  ${SOCIAL4}  ${SOCIAL5}
    ...     ${SOCIAL6}  ${SOCIAL7}  ${SOCIAL8}  ${SOCIAL9}  ${SOCIAL10}
            Scroll Element Into View    ${S}
            Click Element   ${S}
            Sleep   ${SHORT_PAUSE}
            Go Back
            Wait Until Page Contains Element    ${PAGE_ANCHOR}
    END

# ---- Toggle ---------------------------------------------------------

Toggle And Verify
    Ensure On Complicated Page
    Scroll Element Into View    ${TOGGLE_HEADER}
    Click Element               ${TOGGLE_HEADER}
    Wait Until Element Is Visible   ${TOGGLE_CONTENT}

# ----------------- Faker data -----------------

Generate Fake Contact
    ${name}=        Name
    ${email}=       Email
    ${message}=     Sentence    nb_words=12
    RETURN          ${name}     ${email}    ${message}

Generate Fake Login
    ${username}=    User Name
    ${password}=    Password    length=12    special_chars=True    digits=True    upper_case=True    lower_case=True
    RETURN          ${username}     ${password}

# ---- Contact form 0 ------------------------------------------------

Fill Contact Form 0 And Submit
    Ensure On Complicated Page
    ${name}     ${email}    ${message}=     Generate Fake Contact
    Wait Until Element Is Visible   ${FORM_NAME}
    Input Text      ${FORM_NAME}        ${name}
    Input Text      ${FORM_EMAIL}       ${email}
    Input Text      ${FORM_MESSAGE}     ${message}
    ${q}=           Get Text            ${FORM_CAPTCHA_Q}
    ${ans}=         Evaluate            sum(int(x) for x in "${q}".split() if x.isdigit())
    Input Text      ${FORM_CAPTCHA_A}   ${ans}
    Click Button    ${FORM_SUBMIT}

# ---- Login (first block) -------------------------------------------

Attempt Login (First Block)
    Ensure On Complicated Page
    ${u}    ${p}=   Generate Fake Login
    Wait Until Element Is Visible   ${LOGIN_USERNAME}
    Input Text      ${LOGIN_USERNAME}   ${u}
    Input Password  ${LOGIN_PASSWORD}   ${p}
    Click Button    ${LOGIN_BUTTON}
    Wait Until Location Contains    backoffice