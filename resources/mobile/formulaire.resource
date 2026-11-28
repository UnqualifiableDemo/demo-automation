Language: fr

*** Paramètres ***
Documentation    Mots-clés du parcours clients (formulaire).
Bibliothèque    Collections
Ressource    interactions.resource


*** Mots-clés ***
Choisir la civilité Madame
    [Documentation]    Sélectionne Mme. et vérifie l’état de la radio.
    Appuyer sur le contrôle visible    ${CIVILITE_MME}
    Wait Until Keyword Succeeds    ${ATTENTE_MOBILE}    250ms
    ...    Contrôler un état binaire    ${CIVILITE_MME}    selected    ${True}

Renseigner les coordonnées du client
    [Documentation]    Saisit les cinq champs avec les stratégies du parcours.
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
    [Documentation]    Relit les attributs après saisie et sélection.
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
    [Documentation]    Ouvre le menu par chaîne de classes et relit le choix par identifiant.
    Atteindre un contrôle par défilement    ${MENU_TYPE_VIDE}
    Appuyer sur le contrôle visible    ${MENU_TYPE_VIDE}
    Appuyer sur le contrôle visible    ${PROFESSIONNEL}
    Contrôler un attribut textuel    ${MENU_TYPE}    value    Professionnel

Activer uniquement les notifications par e-mail
    [Documentation]    Active l’e-mail et vérifie que le SMS reste désactivé.
    Atteindre un contrôle par défilement    ${NOTIFICATIONS_MAIL}
    ${active}=    Lire un état binaire    ${NOTIFICATIONS_MAIL}    value
    IF    not $active    Click Element    ${NOTIFICATIONS_MAIL}
    Wait Until Keyword Succeeds    ${ATTENTE_MOBILE}    250ms
    ...    Contrôler un état binaire    ${NOTIFICATIONS_MAIL}    value    ${True}
    Atteindre un contrôle par défilement    ${NOTIFICATIONS_SMS}
    Contrôler un état binaire    ${NOTIFICATIONS_SMS}    value    ${False}

Saisir dans un champ
    [Documentation]    Affiche le champ avant d’y saisir le texte.
    [Arguments]    ${selecteur}    ${texte}
    Atteindre un contrôle par défilement    ${selecteur}
    Input Text    ${selecteur}    ${texte}

Atteindre le champ Ville
    [Documentation]    Fait défiler le formulaire jusqu’au champ Ville visible.
    FOR    ${_}    IN RANGE    4
        ${visible}    ${champ}=    Run Keyword And Ignore Error    Trouver le champ Ville visible
        IF    $visible == 'PASS'    RETURN    ${champ}
        Défiler dans le formulaire
    END
    ${champ}=    Trouver le champ Ville visible
    RETURN    ${champ}

Trouver le champ Ville visible
    [Documentation]    Renvoie le champ Ville après contrôle de sa visibilité.
    ${ville}=    Trouver le champ Ville
    Contrôler un état binaire    ${ville}    visible    ${True}
    RETURN    ${ville}

Trouver le champ Ville
    [Documentation]    Filtre les champs texte par nom et exige un résultat unique.
    ${champs}=    Get Webelements    ${CHAMPS_TEXTE}
    VAR    ${correspondances}=    ${{ [] }}
    FOR    ${champ}    IN    @{champs}
        ${nom}=    Get Element Attribute    ${champ}    name
        IF    $nom == $NOM_CHAMP_VILLE    Append To List    ${correspondances}    ${champ}
    END
    ${ville}=    Exiger un seul élément    ${correspondances}    ${NOM_CHAMP_VILLE}
    RETURN    ${ville}

Fermer le clavier par défilement
    [Documentation]    Ferme le clavier iOS par un geste si nécessaire.
    ${affiche}=    Is Keyboard Shown
    IF    $affiche
        Défiler dans le formulaire
        Wait Until Keyword Succeeds    ${ATTENTE_MOBILE}    250ms    Vérifier que le clavier est fermé
    END

Vérifier que le clavier est fermé
    [Documentation]    Contrôle l’absence du clavier iOS.
    ${affiche}=    Is Keyboard Shown
    Should Be Equal    ${affiche}    ${False}
