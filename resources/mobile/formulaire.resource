Language: fr

*** Paramètres ***
Bibliothèque    Collections
Ressource    interactions.resource

*** Mots-clés ***
Choisir la civilité Madame
    Appuyer sur le contrôle visible    ${CIVILITE_MME}
    Wait Until Keyword Succeeds    ${ATTENTE_MOBILE}    250ms
    ...    Contrôler un état binaire    ${CIVILITE_MME}    selected    ${True}

Renseigner les coordonnées du client
    [Arguments]    ${nom}    ${prenom}    ${courriel}    ${telephone}    ${ville}
    Saisir dans un champ    ${CHAMP_NOM}    ${nom}
    Saisir dans un champ    ${CHAMP_PRENOM}    ${prenom}
    Saisir dans un champ    ${CHAMP_COURRIEL}    ${courriel}
    Saisir dans un champ    ${CHAMP_TELEPHONE}    ${telephone}
    ${champ}=    Atteindre le champ Ville
    Clear Text    ${champ}
    Input Text    ${champ}    ${ville}
    Fermer le clavier par défilement

Les coordonnées et la civilité doivent être correctes
    [Arguments]    ${nom}    ${prenom}    ${courriel}    ${telephone}    ${ville}
    Défiler dans le formulaire    35    70
    Contrôler un état binaire    ${CIVILITE_MME}    selected    ${True}
    Lire et comparer le texte    ${CHAMP_NOM}    value    ${nom}
    Lire et comparer le texte    ${CHAMP_PRENOM}    value    ${prenom}
    Lire et comparer le texte    ${CHAMP_COURRIEL}    value    ${courriel}
    Lire et comparer le texte    ${CHAMP_TELEPHONE}    value    ${telephone}
    ${champ}=    Trouver le champ Ville
    Lire et comparer le texte    ${champ}    value    ${ville}

Choisir le type Professionnel
    Atteindre un contrôle par défilement    ${MENU_TYPE_VIDE}
    Appuyer sur le contrôle visible    ${MENU_TYPE_VIDE}
    Appuyer sur le contrôle visible    ${PROFESSIONNEL}
    Contrôler un attribut textuel    ${MENU_TYPE}    value    Professionnel

Activer uniquement les notifications par e-mail
    Atteindre un contrôle par défilement    ${NOTIFICATIONS_MAIL}
    ${active}=    Lire un état binaire    ${NOTIFICATIONS_MAIL}    value
    IF    not $active    Click Element    ${NOTIFICATIONS_MAIL}
    Wait Until Keyword Succeeds    ${ATTENTE_MOBILE}    250ms
    ...    Contrôler un état binaire    ${NOTIFICATIONS_MAIL}    value    ${True}
    Atteindre un contrôle par défilement    ${NOTIFICATIONS_SMS}
    Contrôler un état binaire    ${NOTIFICATIONS_SMS}    value    ${False}

Saisir dans un champ
    [Arguments]    ${selecteur}    ${texte}
    Atteindre un contrôle par défilement    ${selecteur}
    Input Text    ${selecteur}    ${texte}

Atteindre le champ Ville
    FOR    ${tentative}    IN RANGE    4
        ${visible}    ${champ}=    Run Keyword And Ignore Error    Trouver le champ Ville visible
        IF    $visible == 'PASS'    RETURN    ${champ}
        Défiler dans le formulaire
    END
    ${champ}=    Trouver le champ Ville visible
    RETURN    ${champ}

Trouver le champ Ville visible
    ${ville}=    Trouver le champ Ville
    Contrôler un état binaire    ${ville}    visible    ${True}
    RETURN    ${ville}

Trouver le champ Ville
    ${champs}=    Get Webelements    ${CHAMPS_TEXTE}
    VAR    @{correspondances}
    FOR    ${champ}    IN    @{champs}
        ${nom}=    Get Element Attribute    ${champ}    name
        IF    $nom == $NOM_CHAMP_VILLE    Append To List    ${correspondances}    ${champ}
    END
    ${ville}=    Exiger un seul élément    ${correspondances}    ${NOM_CHAMP_VILLE}
    RETURN    ${ville}

Fermer le clavier par défilement
    ${affiche}=    Is Keyboard Shown
    IF    $affiche
        Défiler dans le formulaire
        Wait Until Keyword Succeeds    ${ATTENTE_MOBILE}    250ms    Vérifier que le clavier est fermé
    END

Vérifier que le clavier est fermé
    ${affiche}=    Is Keyboard Shown
    Should Be Equal    ${affiche}    ${False}
