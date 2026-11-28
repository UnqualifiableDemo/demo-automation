# Revue finale V1 — 28 novembre 2026

Les deux releases Git `v1.0.0` sont préparées. Les numéros embarqués sont alignés : `1.0.0+2` pour `demo-mobile` et `1.0.0` pour le manifeste Python de `demo-automation`. La build iOS Release correspondante a été reconstruite, signée, installée et requalifiée avec MOB‑01 sur iPhone. Le bilan de publication figure dans la [préparation de release](release-readiness-v1.md).

## Revue de l’automatisation

| Point | Résultat |
|---|---|
| Lecture du scénario | MOB‑01 appelle un mot-clé métier par interaction : civilité, nom, prénom, e-mail, téléphone, ville, type de client, case e-mail et case SMS. Les données fictives sont des variables de la suite, y compris la civilité, le type et les préférences. |
| Découpage | Les ressources regroupent session, navigation, formulaire, clients et interactions techniques. Les sélecteurs fixes et les paramètres vivent dans `variables/mobile/`. Les sélecteurs liés à une donnée métier sont construits dans le mot-clé avec la stratégie validée. |
| Stratégies | Accessibility ID, XPath, prédicats iOS, chaînes de classes et filtrage d’objets WebElement par classe sont réellement utilisés. Le journal Appium de la série finale le confirme pour chaque exécution. |
| Synchronisation | Les attentes précèdent les interactions et les transitions. Le défilement iOS est borné et calculé à partir de la fenêtre. Les cases sont lues avant tout appui. Les attributs peuvent être relus sans exiger une nouvelle visibilité. |
| Fermeture | Le teardown prend une capture si le test échoue après l’ouverture de session. Le bloc `FINALLY` ferme les sessions même si la capture échoue. Le lanceur conserve le statut du test et arrête les processus démarrés. |
| Portabilité | L’UDID, l’emplacement d’Appium et le répertoire des rapports sont fournis localement. Les ports en boucle locale et le bundle sont documentés. Le canal qualifié est macOS, Xcode et iPhone physique par USB. |

### Corrections appliquées lors de la revue Robocop

Robocop 9.4.0 signalait initialement 183 diagnostics sur le périmètre Robot. Les réglages préservent la casse française des mots-clés métier et la casse des primitives natives. Les exceptions de documentation et d’espacement du compteur sont limitées au fichier historique. Les exceptions locales de longueur du scénario (`LEN04`, `LEN06`) et de portée test du drapeau de session préservent respectivement la lecture du parcours et la fermeture conditionnelle. L’exception `LEN04` a été ajoutée avec le découpage en mots-clés unitaires, car le scénario expose désormais chaque interaction.

### Améliorations appliquées avant release

| Proposition de revue | Traitement |
|---|---|
| **Lisibilité pédagogique.** Une interaction de formulaire par mot-clé | Mots-clés unitaires paramétrés. `Renseigner les coordonnées du client` est conservé et enchaîne les cinq saisies. Les cases utilisent un réglage idempotent commun. |
| **Ville et défilement.** Distinguer absent ou hors écran d’ambigu | `Localiser le champ Ville` renvoie `ABSENT`, `HORS_ECRAN` ou `VISIBLE`. Seuls les deux premiers états déclenchent un défilement. Plusieurs correspondances et les erreurs Appium échouent immédiatement avec un message explicite. La recherche par classe et le filtrage sur `name` sont conservés. |
| **Diagnostic de démarrage.** Contrôle préalable de l’environnement | Le lanceur vérifie la configuration locale, uv, Python et les dépendances, Appium, le relais USB et WDA, avec un préfixe de catégorie par erreur. Le nettoyage par `trap` est inchangé. |
| **Qualification copiée.** Liens relatifs sans cible locale | La copie pointe vers le design et les captures de `demo-mobile` à la release `v1.0.0`, sans dupliquer les images. |
| **Réglage IDE.** Gestionnaire d’environnement imposé | Le gestionnaire `python-envs` est retiré. Seul `python.defaultInterpreterPath` vers `.venv` du projet est conservé, pour que RobotCode résolve AppiumLibrary depuis l’environnement verrouillé. |
| **Versions embarquées** | `demo-mobile` passe à `1.0.0+2`, le manifeste Python à `1.0.0`. Le verrou uv ne change que pour la version du projet. |

## Contrôles et fichiers de release

| Contrôle | Résultat |
|---|---|
| RobotCode 2.8.0 | 9 fichiers, aucune erreur ni aucun avertissement |
| Robocop 9.4.0 | Aucun diagnostic avec la configuration du dépôt |
| Dry run | MOB‑01 et compteur historique réussis. Rapports sous `results/release-v1/dryrun/` |
| Verrou Python | `uv lock --check` et `uv sync --locked --offline --check` réussis. 59 paquets vérifiés. Seule la version `rf-hybrid-demo` change dans `uv.lock` |
| Verrou Flutter | `flutter pub get --enforce-lockfile --offline` réussi. `pubspec.lock` identique octet par octet |
| Flutter 3.50.1 et Dart 3.14.0 | Format sans modification, analyse sans diagnostic et 8 tests réussis |
| Lanceur | `bash -n` réussi. Chemins d’erreur exercés hors appareil pour la configuration, uv, Python, Appium et WDA |
| Qualification physique | Build `1.0.0+2` : 1 essai, 3 réussites consécutives et 1 essai avec aperçu QuickTime |
| Contrôle de secrets | Aucun UDID, identifiant d’équipe, chemin personnel ni fichier de signature dans les fichiers suivis et modifiés |
| Git | Les deux dépôts sont sur `develop`. Aucun commit, merge, tag ou push pendant la préparation |

Les commandes de validation d’automatisation reproductibles figurent dans le [guide d’exécution](run-mobile-demo.md).

## Notes de release proposées

### demo-mobile v1.0.0

Première version de l’application Flutter de gestion des clients, avec création, modification, suppression par glissement et confirmation. Les données résident en mémoire et repartent de zéro au démarrage d’un nouveau processus. L’interface suit le design system Un-Quali-Fiable. Le contrat d’accessibilité iOS documente les sélecteurs, états et comportements utilisés par l’automatisation. La build Release `1.0.0+2` a été qualifiée sur iPhone 14 Pro physique.

### demo-automation v1.0.0

Première démonstration de Robot Framework et AppiumLibrary sur iPhone physique. MOB‑01 expose chaque interaction du formulaire par un mot-clé métier en français, vérifie la création d’un client, recherche sa carte par adresse e-mail et confirme le passage du compteur de zéro à un. Le parcours illustre cinq familles de localisation iOS. Le lanceur contrôle l’environnement, démarre le relais USB et Appium, exécute le test, conserve les rapports et arrête ses processus. WebDriverAgent se démarre manuellement depuis Xcode.

## Opérations Git restantes

Voir la [préparation de release](release-readiness-v1.md#opérations-git-restantes).

## Sources intégrales pour validation pédagogique

Les blocs suivants reproduisent la suite, les cinq ressources et les sélecteurs dans leur version de release.

### `tests/mobile/creation_client.robot`

```robotframework
Language: fr

*** Paramètres ***
Documentation    Parcours de création d’un client sur iPhone.
Ressource    ../../resources/mobile/navigation.resource
Ressource    ../../resources/mobile/formulaire.resource
Ressource    ../../resources/mobile/clients.resource
Mise en place de test    Ouvrir une session sur l’application clients
Démontage de test    Fermer la session de l’application clients


*** Variables ***
${CIVILITE_CLIENT}    Mme.
${NOM_CLIENT}    Martin
${PRENOM_CLIENT}    Camille
${COURRIEL_CLIENT}    camille@example.test
${TELEPHONE_CLIENT}    0612345678
${VILLE_CLIENT}    Paris
${TYPE_CLIENT}    Professionnel
${NOTIFICATIONS_COURRIEL_CLIENT}    ${True}
${NOTIFICATIONS_SMS_CLIENT}    ${False}


*** Cas de test ***
MOB-01 Créer un nouveau client    # robocop: off=LEN04,LEN06
    [Documentation]    Vérifie la création du client et sa présence dans la liste après enregistrement.
    La liste des clients doit être vide
    Le compteur de clients doit valoir    0
    Ouvrir le formulaire de création
    Sélectionner la civilité    ${CIVILITE_CLIENT}
    Saisir le nom    ${NOM_CLIENT}
    Saisir le prénom    ${PRENOM_CLIENT}
    Saisir l’adresse e-mail    ${COURRIEL_CLIENT}
    Saisir le téléphone    ${TELEPHONE_CLIENT}
    Saisir la ville    ${VILLE_CLIENT}
    Sélectionner le type de client    ${TYPE_CLIENT}
    Cocher les notifications e-mail
    Décocher les notifications SMS
    Les coordonnées doivent être correctes
    ...    ${NOM_CLIENT}    ${PRENOM_CLIENT}    ${COURRIEL_CLIENT}    ${TELEPHONE_CLIENT}    ${VILLE_CLIENT}
    La civilité doit être sélectionnée    ${CIVILITE_CLIENT}
    Enregistrer le client
    L’enregistrement doit être confirmé
    Revenir à la liste des clients
    ${id}=    Retrouver le client par son adresse e-mail    ${COURRIEL_CLIENT}
    La carte doit afficher l’identité du client
    ...    ${id}    ${CIVILITE_CLIENT} ${PRENOM_CLIENT} ${NOM_CLIENT}    ${COURRIEL_CLIENT}
    La carte doit afficher les coordonnées du client
    ...    ${id}    ${TYPE_CLIENT}    ${TELEPHONE_CLIENT}    ${VILLE_CLIENT}
    La carte doit afficher les préférences de communication
    ...    ${id}    ${NOTIFICATIONS_COURRIEL_CLIENT}    ${NOTIFICATIONS_SMS_CLIENT}
    Le compteur de clients doit valoir    1
```

### `resources/mobile/formulaire.resource`

```robotframework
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
```

### `resources/mobile/clients.resource`

```robotframework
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
```

### `resources/mobile/interactions.resource`

```robotframework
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
```

### `resources/mobile/navigation.resource`

```robotframework
Language: fr

*** Paramètres ***
Documentation    Mots-clés du parcours clients (navigation).
Ressource    interactions.resource


*** Mots-clés ***
Ouvrir le formulaire de création
    [Documentation]    Ouvre le formulaire depuis la liste.
    Appuyer sur le contrôle visible    ${NOUVEAU_CLIENT}
    Attendre la visibilité du contrôle    ${FORMULAIRE_CLIENT}

Enregistrer le client
    [Documentation]    Déclenche l’enregistrement du formulaire.
    Appuyer sur le contrôle visible    ${ENREGISTRER}

L’enregistrement doit être confirmé
    [Documentation]    Attend et vérifie le message de confirmation.
    Contrôler un attribut textuel    ${CONFIRMATION}    value    Client enregistré

Revenir à la liste des clients
    [Documentation]    Revient à la liste et attend le compteur.
    Appuyer sur le contrôle visible    ${RETOUR_CLIENTS}
    Attendre la visibilité du contrôle    ${COMPTEUR_CLIENTS}
```

### `resources/mobile/session.resource`

```robotframework
Language: fr

*** Paramètres ***
Documentation    Mots-clés du parcours clients (session).
Bibliothèque    AppiumLibrary    run_on_failure=No Operation
Ressource    ../../variables/mobile/configuration.resource


*** Mots-clés ***
Ouvrir une session sur l’application clients
    [Documentation]    Ouvre XCUITest avec le bundle installé et le relais local.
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
    VAR    ${SESSION_CLIENTS_OUVERTE}=    ${True}    scope=TEST    # robocop: off=VAR06

Fermer la session de l’application clients
    [Documentation]    Capture un échec puis ferme les sessions, même si la capture échoue.
    ${ouverte}=    Get Variable Value    \${SESSION_CLIENTS_OUVERTE}    ${False}
    TRY
        IF    $ouverte
            Run Keyword If Test Failed    Capture Page Screenshot
        END
    FINALLY
        Close All Applications
    END
```

### `variables/mobile/locators.resource`

```robotframework
Language: fr

*** Paramètres ***
Documentation    Sélecteurs natifs iOS utilisés par MOB-01.


*** Variables ***
${COMPTEUR_CLIENTS}    accessibility_id=clients_count
${LISTE_VIDE}          accessibility_id=empty_clients_message
${NOUVEAU_CLIENT}     accessibility_id=new_client_button
${FORMULAIRE_CLIENT}  accessibility_id=client_form
&{IDENTIFIANTS_CIVILITE}    Mme.=civility_female_radio    M.=civility_male_radio
${CHAMP_NOM}                accessibility_id=lastname_input
${CHAMP_PRENOM}             xpath=//XCUIElementTypeTextField[@name="firstname_input"]
${CHAMP_COURRIEL}           predicate=type == "XCUIElementTypeTextField" AND name == "email_input"
${CHAMP_TELEPHONE}          chain=**/XCUIElementTypeTextField[`name == "phone_input"`]
${CHAMPS_TEXTE}       class=XCUIElementTypeTextField
${NOM_CHAMP_VILLE}    city_input
${MENU_TYPE_VIDE}     chain=**/XCUIElementTypeButton[`name == "customer_type_dropdown"`]
${MENU_TYPE}          accessibility_id=customer_type_dropdown
${NOTIFICATIONS_MAIL}    accessibility_id=email_notifications_checkbox
${NOTIFICATIONS_SMS}     xpath=//XCUIElementTypeSwitch[@name="sms_notifications_checkbox"]
${ENREGISTRER}        accessibility_id=save_client_button
${CONFIRMATION}       accessibility_id=success_message
${RETOUR_CLIENTS}     accessibility_id=back_to_clients_button
${PREFIXE_COURRIEL_CLIENT}    client_email_
```
