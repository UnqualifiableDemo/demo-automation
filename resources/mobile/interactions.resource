Language: fr

*** Paramètres ***
Documentation    Mots-clés du parcours clients (interactions).
Ressource    session.resource
Ressource    ../../variables/mobile/locators.resource


*** Mots-clés ***
Attendre la visibilité du contrôle
    [Documentation]    Attend un élément visible avant interaction.
    [Arguments]    ${selecteur}
    Expect Element    ${selecteur}    visible    timeout=${ATTENTE_MOBILE}    retry_interval=250ms

Appuyer sur le contrôle visible
    [Documentation]    Attend le contrôle et appuie dessus.
    [Arguments]    ${selecteur}
    Attendre la visibilité du contrôle    ${selecteur}
    Click Element    ${selecteur}

Contrôler un attribut textuel
    [Documentation]    Attend la visibilité puis la valeur attendue.
    [Arguments]    ${selecteur}    ${attribut}    ${attendu}
    Attendre la visibilité du contrôle    ${selecteur}
    Wait Until Keyword Succeeds    ${ATTENTE_MOBILE}    250ms
    ...    Lire et comparer le texte    ${selecteur}    ${attribut}    ${attendu}

Lire et comparer le texte
    [Documentation]    Compare l’attribut lu sur un sélecteur ou un élément.
    [Arguments]    ${cible}    ${attribut}    ${attendu}
    ${lu}=    Get Element Attribute    ${cible}    ${attribut}
    Should Be Equal As Strings    ${lu}    ${attendu}

Lire un état binaire
    [Documentation]    Convertit les valeurs iOS 0/1 et true/false en booléen.
    [Arguments]    ${selecteur}    ${attribut}
    ${brut}=    Get Element Attribute    ${selecteur}    ${attribut}
    ${etat}=    Evaluate    str($brut).strip().lower()
    Should Match Regexp    ${etat}    ^(true|false|1|0)$
    RETURN    ${{ $etat in ('true', '1') }}

Contrôler un état binaire
    [Documentation]    Compare l’état normalisé au booléen attendu.
    [Arguments]    ${selecteur}    ${attribut}    ${attendu}
    ${etat}=    Lire un état binaire    ${selecteur}    ${attribut}
    Should Be Equal    ${etat}    ${attendu}

Défiler dans le formulaire
    [Documentation]    Calcule un geste vertical à partir des dimensions de la fenêtre.
    [Arguments]    ${depart}=65    ${arrivee}=35
    ${largeur}=    Get Window Width
    ${hauteur}=    Get Window Height
    ${x}=    Evaluate    $largeur // 2
    ${y_depart}=    Evaluate    $hauteur * int($depart) // 100
    ${y_arrivee}=    Evaluate    $hauteur * int($arrivee) // 100
    Swipe    start_x=${x}    start_y=${y_depart}    end_x=${x}    end_y=${y_arrivee}    duration=350ms

Atteindre un contrôle par défilement
    [Documentation]    Fait défiler le formulaire au plus quatre fois pour afficher le contrôle.
    [Arguments]    ${selecteur}
    FOR    ${_}    IN RANGE    4
        ${visible}=    Run Keyword And Return Status
        ...    Expect Element    ${selecteur}    visible    timeout=800ms    retry_interval=200ms    loglevel=NONE
        IF    $visible    RETURN
        Défiler dans le formulaire
    END
    Attendre la visibilité du contrôle    ${selecteur}

Convertir en littéral de prédicat
    [Documentation]    Entoure le texte de guillemets et échappe les caractères spéciaux pour un prédicat iOS.
    [Arguments]    ${texte}
    ${litteral}=    Evaluate    json.dumps($texte, ensure_ascii=False)    modules=json
    RETURN    ${litteral}

Exiger un seul élément
    [Documentation]    Renvoie le résultat unique ou échoue avec le contexte.
    [Arguments]    ${elements}    ${description}
    Length Should Be    ${elements}    1    Un seul élément attendu pour ${description}.
    RETURN    ${elements}[0]
