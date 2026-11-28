Language: fr

*** Paramètres ***
Documentation    Mots-clés du parcours clients (formulaire).
Bibliothèque    Collections
Ressource    interactions.resource


*** Mots-clés ***
Sélectionner la civilité
    [Documentation]    Sélectionne la civilité par son libellé (Mme. ou M.) et vérifie l’état de la radio.
    [Arguments]    ${civilite}
    ${selecteur}=    Construire le sélecteur de civilité    ${civilite}
    Appuyer sur le contrôle visible    ${selecteur}
    Wait Until Keyword Succeeds    ${ATTENTE_MOBILE}    250ms
    ...    Contrôler un état binaire    ${selecteur}    selected    ${True}

Saisir le nom
    [Documentation]    Saisit le nom par Accessibility ID.
    [Arguments]    ${nom}
    Saisir dans un champ    ${CHAMP_NOM}    ${nom}

Saisir le prénom
    [Documentation]    Saisit le prénom par XPath.
    [Arguments]    ${prenom}
    Saisir dans un champ    ${CHAMP_PRENOM}    ${prenom}

Saisir l’adresse e-mail
    [Documentation]    Saisit l’adresse e-mail par prédicat iOS.
    [Arguments]    ${courriel}
    Saisir dans un champ    ${CHAMP_COURRIEL}    ${courriel}

Saisir le téléphone
    [Documentation]    Saisit le téléphone par chaîne de classes.
    [Arguments]    ${telephone}
    Saisir dans un champ    ${CHAMP_TELEPHONE}    ${telephone}

Saisir la ville
    [Documentation]    Saisit la ville dans le champ obtenu par classe et filtrage, puis ferme le clavier.
    [Arguments]    ${ville}
    ${champ}=    Atteindre le champ Ville
    Clear Text    ${champ}
    Input Text    ${champ}    ${ville}
    Fermer le clavier par défilement

Sélectionner le type de client
    [Documentation]    Ouvre le menu par chaîne de classes, choisit l’option par libellé
    ...    et relit le choix par identifiant.
    [Arguments]    ${type}
    ${litteral}=    Convertir en littéral de prédicat    ${type}
    VAR    ${option}=    predicate=label == ${litteral}
    Atteindre un contrôle par défilement    ${MENU_TYPE_VIDE}
    Appuyer sur le contrôle visible    ${MENU_TYPE_VIDE}
    Appuyer sur le contrôle visible    ${option}
    Contrôler un attribut textuel    ${MENU_TYPE}    value    ${type}

Cocher les notifications e-mail
    [Documentation]    Coche la case e-mail si elle ne l’est pas déjà.
    Définir l’état d’une case    ${NOTIFICATIONS_MAIL}    ${True}

Décocher les notifications e-mail
    [Documentation]    Décoche la case e-mail si elle est cochée.
    Définir l’état d’une case    ${NOTIFICATIONS_MAIL}    ${False}

Cocher les notifications SMS
    [Documentation]    Coche la case SMS si elle ne l’est pas déjà.
    Définir l’état d’une case    ${NOTIFICATIONS_SMS}    ${True}

Décocher les notifications SMS
    [Documentation]    Décoche la case SMS si elle est cochée.
    Définir l’état d’une case    ${NOTIFICATIONS_SMS}    ${False}

Renseigner les coordonnées du client
    [Documentation]    Enchaîne les cinq saisies unitaires des coordonnées.
    [Arguments]    ${nom}    ${prenom}    ${courriel}    ${telephone}    ${ville}
    Saisir le nom    ${nom}
    Saisir le prénom    ${prenom}
    Saisir l’adresse e-mail    ${courriel}
    Saisir le téléphone    ${telephone}
    Saisir la ville    ${ville}

Les coordonnées doivent être correctes
    [Documentation]    Remonte en haut du formulaire et relit les cinq champs après saisie.
    [Arguments]    ${nom}    ${prenom}    ${courriel}    ${telephone}    ${ville}
    Défiler dans le formulaire    35    70
    Lire et comparer le texte    ${CHAMP_NOM}    value    ${nom}
    Lire et comparer le texte    ${CHAMP_PRENOM}    value    ${prenom}
    Lire et comparer le texte    ${CHAMP_COURRIEL}    value    ${courriel}
    Lire et comparer le texte    ${CHAMP_TELEPHONE}    value    ${telephone}
    La ville saisie doit être    ${ville}

La ville saisie doit être
    [Documentation]    Relit la valeur du champ Ville présent dans l’arbre, sans exiger sa visibilité.
    [Arguments]    ${ville}
    ${etat}    ${champ}=    Localiser le champ Ville
    Should Not Be Equal    ${etat}    ABSENT    Champ ${NOM_CHAMP_VILLE} absent de l’arbre.
    Lire et comparer le texte    ${champ}    value    ${ville}

La civilité doit être sélectionnée
    [Documentation]    Relit l’état de la radio correspondant au libellé de civilité.
    [Arguments]    ${civilite}
    ${selecteur}=    Construire le sélecteur de civilité    ${civilite}
    Contrôler un état binaire    ${selecteur}    selected    ${True}

Construire le sélecteur de civilité
    [Documentation]    Associe le libellé de civilité à son identifiant dans un prédicat iOS.
    [Arguments]    ${civilite}
    Dictionary Should Contain Key    ${IDENTIFIANTS_CIVILITE}    ${civilite}
    ...    Civilité inconnue : ${civilite}. Valeurs possibles : ${{ ', '.join($IDENTIFIANTS_CIVILITE) }}.
    ${litteral}=    Convertir en littéral de prédicat    ${civilite}
    RETURN    predicate=name == "${IDENTIFIANTS_CIVILITE}[${civilite}]" AND label == ${litteral}

Définir l’état d’une case
    [Documentation]    Lit l’état courant, appuie seulement s’il diffère et vérifie l’état obtenu.
    [Arguments]    ${selecteur}    ${coche}
    Atteindre un contrôle par défilement    ${selecteur}
    ${actuel}=    Lire un état binaire    ${selecteur}    value
    IF    $actuel != $coche    Click Element    ${selecteur}
    Wait Until Keyword Succeeds    ${ATTENTE_MOBILE}    250ms
    ...    Contrôler un état binaire    ${selecteur}    value    ${coche}

Saisir dans un champ
    [Documentation]    Affiche le champ avant d’y saisir le texte.
    [Arguments]    ${selecteur}    ${texte}
    Atteindre un contrôle par défilement    ${selecteur}
    Input Text    ${selecteur}    ${texte}

Atteindre le champ Ville
    [Documentation]    Défile au plus quatre fois tant que le champ Ville est absent ou hors écran.
    ...    Une ambiguïté ou une erreur Appium interrompt la recherche sans défilement supplémentaire.
    VAR    ${etat}=    ABSENT
    FOR    ${tentative}    IN RANGE    5
        ${etat}    ${champ}=    Localiser le champ Ville
        IF    $etat == 'VISIBLE'    RETURN    ${champ}
        IF    ${tentative} < 4    Défiler dans le formulaire
    END
    Fail    Champ ${NOM_CHAMP_VILLE} toujours ${etat} après 4 défilements.

Localiser le champ Ville
    [Documentation]    Classe le résultat de la recherche par classe et filtrage.
    ...    Renvoie ABSENT, HORS_ECRAN ou VISIBLE avec le champ. Échoue si plusieurs champs correspondent
    ...    ou si la communication avec Appium échoue.
    ${correspondances}=    Filtrer les champs texte par nom    ${NOM_CHAMP_VILLE}
    ${nombre}=    Get Length    ${correspondances}
    IF    $nombre == 0    RETURN    ABSENT    ${None}
    IF    $nombre > 1
        Fail    ${nombre} champs ${NOM_CHAMP_VILLE} trouvés : sélection ambiguë, recherche interrompue.
    END
    VAR    ${champ}=    ${correspondances}[0]
    TRY
        ${visible}=    Get Element Attribute    ${champ}    visible
    EXCEPT    AS    ${erreur}
        Fail    Erreur de communication Appium pendant la lecture du champ ${NOM_CHAMP_VILLE} : ${erreur}
    END
    IF    str($visible).strip().lower() in ('true', '1')    RETURN    VISIBLE    ${champ}
    RETURN    HORS_ECRAN    ${champ}

Filtrer les champs texte par nom
    [Documentation]    Recherche les champs texte par classe et conserve ceux dont le nom est exact.
    ...    Une erreur Appium est signalée comme telle et n’est jamais assimilée à une absence.
    [Arguments]    ${nom_attendu}
    VAR    ${correspondances}=    ${{ [] }}
    TRY
        ${champs}=    Get Webelements    ${CHAMPS_TEXTE}
        FOR    ${champ}    IN    @{champs}
            ${nom}=    Get Element Attribute    ${champ}    name
            IF    $nom == $nom_attendu    Append To List    ${correspondances}    ${champ}
        END
    EXCEPT    AS    ${erreur}
        Fail    Erreur de communication Appium pendant la recherche du champ ${nom_attendu} : ${erreur}
    END
    RETURN    ${correspondances}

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
