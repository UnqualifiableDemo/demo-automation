Language: fr

*** Paramètres ***
Bibliothèque    AppiumLibrary    run_on_failure=No Operation
Ressource    ../../variables/mobile/configuration.resource

*** Mots-clés ***
Ouvrir une session sur l’application clients
    Should Not Be Empty    ${UDID_IPHONE}    Exporter DEMO_PHONE_UDID avant l’exécution sur iPhone.
    Open Application    ${URL_APPIUM}
    ...    platformName=iOS
    ...    appium:automationName=XCUITest
    ...    appium:udid=${UDID_IPHONE}
    ...    appium:webDriverAgentUrl=${URL_WDA}
    ...    appium:bundleId=${BUNDLE_CLIENTS}
    ...    appium:noReset=${True}
    ...    appium:forceAppLaunch=${True}
    ...    appium:shouldTerminateApp=${True}
    VAR    ${SESSION_CLIENTS_OUVERTE}    ${True}    scope=TEST

Fermer la session de l’application clients
    ${ouverte}=    Get Variable Value    \${SESSION_CLIENTS_OUVERTE}    ${False}
    TRY
        IF    $ouverte
            Run Keyword If Test Failed    Capture Page Screenshot
        END
    FINALLY
        Close All Applications
    END
