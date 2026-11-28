Language: fr

*** Paramètres ***
Documentation    Mots-clés du parcours clients (clients).
Bibliothèque    String
Ressource    interactions.resource


*** Mots-clés ***
La liste des clients doit être vide
    [Documentation]    Attend le message de liste vide.
    Attendre la visibilité du contrôle    ${LISTE_VIDE}

Le compteur de clients doit valoir
    [Documentation]    Vérifie le libellé complet du compteur.
    [Arguments]    ${nombre}
    ${attendu}=    Convert To Integer    ${nombre}
    ${libelle}=    Set Variable If    $attendu == 1    1 client enregistré    ${attendu} clients enregistrés
    Contrôler un attribut textuel    ${COMPTEUR_CLIENTS}    value    ${libelle}

Retrouver le client par son adresse e-mail
    [Documentation]    Renvoie le suffixe du nœud e-mail trouvé par prédicat.
    [Arguments]    ${courriel}
    ${litteral}=    Convertir en littéral de prédicat    ${courriel}
    VAR    ${selecteur}=    predicate=name BEGINSWITH "${PREFIXE_COURRIEL_CLIENT}" AND label == ${litteral}
    Attendre la visibilité du contrôle    ${selecteur}
    ${elements}=    Get Webelements    ${selecteur}
    ${element}=    Exiger un seul élément    ${elements}    ${courriel}
    ${nom}=    Get Element Attribute    ${element}    name
    Should Start With    ${nom}    ${PREFIXE_COURRIEL_CLIENT}
    ${id}=    Remove String Using Regexp    ${nom}    ^${PREFIXE_COURRIEL_CLIENT}
    Should Not Be Empty    ${id}
    RETURN    ${id}

La carte doit afficher l’identité du client
    [Documentation]    Vérifie la carte, le nom complet et l’e-mail affichés pour l’identifiant.
    [Arguments]    ${id}    ${nom_complet}    ${courriel}
    Attendre la visibilité du contrôle    xpath=//*[@name="client_card_${id}"]
    Contrôler un attribut textuel    accessibility_id=client_name_${id}    value    ${nom_complet}
    Contrôler un attribut textuel    accessibility_id=client_email_${id}    value    ${courriel}

La carte doit afficher les coordonnées du client
    [Documentation]    Vérifie le type en majuscules, le téléphone et la ville dans le résumé de la carte.
    [Arguments]    ${id}    ${type}    ${telephone}    ${ville}
    ${details}=    Lire le résumé de la carte    ${id}
    ${type_affiche}=    Convert To Upper Case    ${type}
    Should Contain    ${details}    ${type_affiche}
    Should Contain    ${details}    ${telephone}
    Should Contain    ${details}    ${ville}

La carte doit afficher les préférences de communication
    [Documentation]    Vérifie les préférences e-mail et SMS (« oui » ou « non ») dans le résumé de la carte.
    [Arguments]    ${id}    ${notifications_courriel}    ${notifications_sms}
    ${details}=    Lire le résumé de la carte    ${id}
    ${courriel_affiche}=    Libellé d’une préférence    ${notifications_courriel}
    ${sms_affiche}=    Libellé d’une préférence    ${notifications_sms}
    Should Contain    ${details}    Notifications par e-mail : ${courriel_affiche}
    Should Contain    ${details}    Notifications par SMS : ${sms_affiche}

Lire le résumé de la carte
    [Documentation]    Renvoie le libellé de la carte, qui regroupe type, coordonnées et préférences.
    [Arguments]    ${id}
    ${details}=    Get Element Attribute    xpath=//*[@name="client_card_${id}"]    label
    RETURN    ${details}

Libellé d’une préférence
    [Documentation]    Traduit une préférence booléenne en « oui » ou « non » comme sur la carte.
    [Arguments]    ${active}
    Should Be True    isinstance($active, bool)    Préférence booléenne attendue : ${active}.
    IF    $active    RETURN    oui
    RETURN    non
