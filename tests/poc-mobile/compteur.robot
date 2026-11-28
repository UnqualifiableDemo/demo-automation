*** Settings ***
Library    AppiumLibrary    timeout=15s    run_on_failure=No Operation
Test Teardown    Fermer la session du compteur

*** Variables ***
${COMPTEUR}    accessibility_id=poc_counter
${INCREMENTATION}    accessibility_id=poc_increment

*** Test Cases ***
Incrémenter le compteur de zéro à un
    Ouvrir le compteur Flutter
    Le compteur doit afficher    0
    Incrémenter le compteur
    Le compteur doit afficher    1

*** Keywords ***
Ouvrir le compteur Flutter
    Open Application    http://127.0.0.1:14723
    ...    platformName=iOS
    ...    appium:automationName=XCUITest
    ...    appium:udid=%{DEMO_PHONE_UDID}
    ...    appium:webDriverAgentUrl=http://127.0.0.1:18100
    ...    appium:bundleId=%{DEMO_POC_BUNDLE_ID=com.rfhybriddemo.flutterCounter}
    ...    appium:noReset=${True}
    ...    appium:forceAppLaunch=${True}
    ...    appium:shouldTerminateApp=${True}
    Wait Until Page Contains Element    ${COMPTEUR}

Le compteur doit afficher
    [Arguments]    ${attendu}
    Wait Until Keyword Succeeds    5s    250ms    Vérifier la valeur du compteur    ${attendu}

Vérifier la valeur du compteur
    [Arguments]    ${attendu}
    ${valeur}=    Get Element Attribute    ${COMPTEUR}    value
    Should Be Equal As Strings    ${valeur}    ${attendu}

Incrémenter le compteur
    Wait Until Page Contains Element    ${INCREMENTATION}
    Click Element    ${INCREMENTATION}

Fermer la session du compteur
    Close All Applications
