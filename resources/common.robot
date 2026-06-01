*** Settings ***
Library    SeleniumLibrary
Library    String
Library    Collections

*** Variables ***
${BROWSER}             chrome
${URL}                 https://automationexercise.com/
${TIMEOUT}             30s
${DELAY}               0.2s

${NAV_HOME}            xpath://a[@href='/']
${NAV_PRODUCTS}        xpath://a[@href='/products']
${NAV_CART}            xpath://a[@href='/view_cart']
${NAV_LOGIN}           xpath://a[@href='/login']
${NAV_CONTACT}         xpath://a[@href='/contact_us']

${LOGIN_EMAIL_INPUT}   xpath://input[@data-qa='login-email']
${SIGNUP_NAME_INPUT}   xpath://input[@data-qa='signup-name']

*** Keywords ***
Open AutomationExercise Website
    ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver

    ${arg1}=    Set Variable    --disable-notifications
    ${arg2}=    Set Variable    --disable-popup-blocking
    ${arg3}=    Set Variable    --disable-save-password-bubble
    ${arg4}=    Set Variable    --disable-features=AutofillAddressSavePrompt,AutofillServerCommunication,PasswordManagerOnboarding
    ${arg5}=    Set Variable    --start-maximized
    # ${arg6}=    Set Variable    --headless=new
    ${arg7}=    Set Variable    --window-size=1920,1080

    Call Method    ${options}    add_argument    ${arg1}
    Call Method    ${options}    add_argument    ${arg2}
    Call Method    ${options}    add_argument    ${arg3}
    Call Method    ${options}    add_argument    ${arg4}
    Call Method    ${options}    add_argument    ${arg5}
    # Call Method    ${options}    add_argument    ${arg6}
    Call Method    ${options}    add_argument    ${arg7}

    ${prefs}=    Create Dictionary
    ...    credentials_enable_service=${False}
    ...    profile.password_manager_enabled=${False}
    ...    autofill.profile_enabled=${False}
    ...    autofill.credit_card_enabled=${False}
    ...    profile.default_content_setting_values.notifications=2

    Call Method    ${options}    add_experimental_option    prefs    ${prefs}

    Create Webdriver    Chrome    options=${options}
    Go To    ${URL}
    Set Selenium Speed    ${DELAY}
    Remove Ads
    Wait Until Page Contains Element    ${NAV_PRODUCTS}    ${TIMEOUT}

Close AutomationExercise Website
    Close Browser

    
Close Chrome Popup And Ads
    Run Keyword And Ignore Error    Press Keys    NONE    ESC
    Sleep    1s
    Run Keyword And Ignore Error    Execute Javascript    document.querySelectorAll("iframe, ins, .adsbygoogle, [id^='aswift'], [id*='google_ads'], [class*='overlay'], [class*='modal-backdrop']").forEach(e => e.remove());
    Run Keyword And Ignore Error    Execute Javascript    document.querySelectorAll("div").forEach(e => { if(e.innerText && e.innerText.includes("Close")) e.click(); });

Remove Ads
    Run Keyword And Ignore Error    Press Keys    NONE    ESC
    Run Keyword And Ignore Error    Execute Javascript    document.querySelectorAll("iframe, ins, .adsbygoogle, [id^='aswift'], [id*='google_ads'], [class*='overlay'], [class*='modal-backdrop']").forEach(e => e.remove());

Close Vignette If Present
    Run Keyword And Ignore Error    Press Keys    NONE    ESC
    Run Keyword And Ignore Error    Execute Javascript    window.location.href='https://automationexercise.com/';
    Sleep    1s
    Run Keyword And Ignore Error    Execute Javascript    document.querySelectorAll("iframe, ins, .adsbygoogle, [id^='aswift'], [id*='google_ads'], [class*='overlay'], [class*='modal-backdrop']").forEach(e => e.remove());

Go Home
    Go To    ${URL}
    Sleep    1s
    Remove Ads
    Wait Until Page Contains Element    ${NAV_PRODUCTS}    ${TIMEOUT}

Navigate To Login
    Go To    https://automationexercise.com/login
    Sleep    1s
    Remove Ads
    Wait Until Element Is Visible    ${LOGIN_EMAIL_INPUT}    ${TIMEOUT}
    Wait Until Element Is Visible    ${SIGNUP_NAME_INPUT}    ${TIMEOUT}

Navigate To Products
    Go To    https://automationexercise.com/products
    Sleep    2s
    Remove Ads
    Wait Until Page Contains    All Products    60s

Navigate To Cart
    Go Home
    Click Element    ${NAV_CART}
    Remove Ads
    Wait Until Page Contains    Shopping Cart    ${TIMEOUT}

Navigate To Contact
    Go Home
    Click Element    ${NAV_CONTACT}
    Remove Ads
    Wait Until Page Contains    Get In Touch    ${TIMEOUT}

Make Unique Email
    [Arguments]    ${prefix}=auto
    ${random}=    Generate Random String    8    [LOWER][NUMBERS]
    ${email}=    Set Variable    ${prefix}_${random}@example.com
    RETURN    ${email}
