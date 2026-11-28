# Revue finale V1 — 28 novembre 2026

Les deux releases Git `v1.0.0` sont préparées dans la documentation. La build iOS qualifiée porte le numéro `0.1.0+1` et le manifeste Python porte `0.1.0`. Avant le tag, décider si le numéro Git suffit ou si le numéro embarqué doit aussi passer à `1.0.0`. Dans le second cas, reconstruire et signer la build iOS, puis rejouer MOB‑01 sur iPhone.

## Revue de l’automatisation

| Point | Résultat |
|---|---|
| Lecture du scénario | Le test expose en français les étapes du parcours, les données fictives et les assertions. La répétition des coordonnées entre saisie et vérification rend explicites les valeurs attendues. |
| Découpage | Les ressources regroupent session, navigation, formulaire, clients et interactions techniques. Les sélecteurs fixes et les paramètres vivent dans `variables/mobile/`. Les sélecteurs de carte sont construits près de la recherche métier par e-mail. |
| Stratégies | Accessibility ID, XPath, prédicats iOS, chaînes de classes et filtrage d’objets WebElement par classe sont réellement utilisés. L’assertion du choix réutilise l’identifiant stable après le changement de type natif du menu. |
| Synchronisation | Les attentes précèdent les interactions et les transitions. Le défilement iOS est borné et calculé à partir de la fenêtre. Les attributs peuvent être relus sans exiger une nouvelle visibilité. |
| Fermeture | Le teardown prend une capture si le test échoue après l’ouverture de session. Le bloc `FINALLY` ferme les sessions même si la capture échoue. Le lanceur conserve le statut du test et arrête les processus démarrés. |
| Portabilité | L’UDID, l’emplacement d’Appium et le répertoire des rapports sont fournis localement. Les ports en boucle locale et le bundle sont documentés. Le canal qualifié est macOS, Xcode et iPhone physique par USB. |

### Corrections appliquées

Robocop 9.4.0 signalait initialement 183 diagnostics sur le périmètre Robot. Les nouveaux réglages préservent la casse française des mots-clés métier et la casse des primitives natives. Les exceptions de documentation et d’espacement du compteur sont limitées au fichier historique. Les exceptions locales de longueur du scénario et de portée test du drapeau de session préservent respectivement la lecture du parcours et la fermeture conditionnelle. Les autres diagnostics sont traités par des descriptions, des espacements cohérents et des corrections d’affectation et de variables inutilisées. La syntaxe du lanceur et le scénario historique sont restés identiques.

### Améliorations proposées

- **Ville et défilement.** Les tentatives de recherche interceptent aussi une ambiguïté ou une erreur Appium avant de réessayer. Distinguer temporairement « absent ou hors écran » d’« ambigu » permettrait d’échouer immédiatement sur un doublon. Garder la recherche par classe et le contrôle d’unicité.
- **Diagnostic de démarrage.** La vérification HTTP de disponibilité appelle Python dans l’environnement uv. Si celui-ci est absent ou incomplet, le lanceur peut afficher une indisponibilité WDA. Un contrôle préalable de l’environnement rendrait le message plus précis.
- **Qualification copiée.** Les références relatives aux captures et au design dans `docs/qualification-ios-v1.md` sont valides depuis `demo-mobile`. La copie dans le dépôt d’automatisation a des liens relatifs sans cible locale. Le [bilan d’automatisation](automation-mobile-v1.md) indique leur provenance.
- **Réglage IDE.** Le fichier `.vscode/settings.json` suivi impose un gestionnaire d’environnement Python, sans chemin personnel. Confirmer que ce choix est voulu pour les contributeurs avant de conserver ce réglage dans le jalon.

## Contrôles et fichiers de release

| Contrôle | Résultat |
|---|---|
| RobotCode 2.8.0 | 9 fichiers, aucune erreur ni aucun avertissement |
| Robocop 9.4.0 | Aucun diagnostic après corrections, avec la configuration du dépôt |
| Dry run | MOB‑01 et compteur historique réussis. Rapports locaux sous `results/review-v1/dryrun/` |
| Verrou Python | `uv lock --check` et `uv sync --locked --offline --check` réussis. 59 paquets vérifiés, manifeste et verrou inchangés |
| Verrou Flutter | Restauration dans un cache neuf avec `flutter pub get --enforce-lockfile` réussie. `pubspec.lock` identique octet par octet. Le cache historique ne contenait pas les fichiers d’empreinte, d’où l’avertissement de la première vérification hors ligne. |
| Flutter 3.50.1 et Dart 3.14.0 | Analyse sans diagnostic et 8 tests réussis dans une copie temporaire. |
| Lanceur et relais | `bash -n` et `node --check` réussis. La procédure décrit les versions, le démarrage manuel de WDA, les variables locales et les rapports |
| Qualification physique | 3 réussites consécutives, plus un essai réussi avec QuickTime lors de la qualification précédente. La revue présente a rejoué le dry run |
| READMEs | Relus, liens documentaires vérifiés, procédures mises à jour |
| Contrôle de secrets | Aucun signal dans le contrôle ciblé des fichiers suivis et nouveaux candidats pour les clés, jetons courants, UDID, chemins personnels et fichiers de signature. Rapports et caches ignorés. Ce contrôle repose sur des motifs textuels et les noms des fichiers |
| Git | Les deux dépôts étaient sur `develop` et alignés sur leurs références locales `origin/develop` avant les modifications de revue. Aucun fetch pendant la revue |

Les captures de qualification dans `demo-mobile/docs/captures/` et le projet Xcode sont des fichiers suivis. Les builds signées et les fichiers générés localement restent hors du lot de release. Les commandes de validation d’automatisation reproductibles figurent dans le [guide d’exécution](run-mobile-demo.md).

## Notes de release proposées

### demo-mobile v1.0.0

Première version de l’application Flutter de gestion des clients, avec création, modification, suppression par glissement et confirmation. Les données résident en mémoire et repartent de zéro au démarrage d’un nouveau processus. L’interface suit le design system Un-Quali-Fiable. Le contrat d’accessibilité iOS documente les sélecteurs, états et comportements utilisés par l’automatisation. La build Release a été qualifiée sur iPhone 14 Pro physique.

### demo-automation v1.0.0

Première démonstration de Robot Framework et AppiumLibrary sur iPhone physique. MOB‑01 vérifie la création d’un client, recherche sa carte par adresse e-mail et confirme le passage du compteur de zéro à un. Le parcours illustre cinq familles de localisation iOS. Le lanceur vérifie la disponibilité de WDA, démarre le relais USB et Appium, exécute le test et conserve les rapports. WebDriverAgent se démarre manuellement depuis Xcode.

## Opérations Git restantes

| Dépôt | Commit présent dans `develop` et absent de `main` | Lot local à intégrer |
|---|---|---|
| `UnqualifiableDemo/demo-mobile` | `108172a` (`first commit`) | README et CHANGELOG |
| `UnqualifiableDemo/demo-automation` | `8ff1051` (`first`) | Corrections Robocop, configuration de lint, README, CHANGELOG et documents de revue et de compatibilité |

Après validation du lot et décision sur les versions embarquées, créer les commits de préparation sur `develop`. Avec accord explicite, vérifier les références distantes, intégrer les commits dans `main`, créer le tag `v1.0.0` dans chaque dépôt, puis pousser et publier les releases correspondantes.

## Sources intégrales pour validation pédagogique

Les blocs suivants reproduisent la suite et les cinq ressources après les corrections Robocop.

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
${NOM_CLIENT}    Martin
${PRENOM_CLIENT}    Camille
${COURRIEL_CLIENT}    camille@example.test
${TELEPHONE_CLIENT}    0612345678
${VILLE_CLIENT}    Paris


*** Cas de test ***
MOB-01 Créer un nouveau client    # robocop: off=LEN06
    [Documentation]    Vérifie la création du client et sa présence dans la liste après enregistrement.
    La liste des clients doit être vide
    Le compteur de clients doit valoir    0
    Ouvrir le formulaire de création
    Choisir la civilité Madame
    Renseigner les coordonnées du client
    ...    ${NOM_CLIENT}    ${PRENOM_CLIENT}    ${COURRIEL_CLIENT}    ${TELEPHONE_CLIENT}    ${VILLE_CLIENT}
    Choisir le type Professionnel
    Activer uniquement les notifications par e-mail
    Les coordonnées et la civilité doivent être correctes
    ...    ${NOM_CLIENT}    ${PRENOM_CLIENT}    ${COURRIEL_CLIENT}    ${TELEPHONE_CLIENT}    ${VILLE_CLIENT}
    Enregistrer le client
    L’enregistrement doit être confirmé
    Revenir à la liste des clients
    ${id}=    Retrouver le client par son adresse e-mail    ${COURRIEL_CLIENT}
    La carte doit afficher les informations du client
    ...    ${id}    Mme. ${PRENOM_CLIENT} ${NOM_CLIENT}    ${COURRIEL_CLIENT}    ${TELEPHONE_CLIENT}    ${VILLE_CLIENT}
    Le compteur de clients doit valoir    1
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
    ${litteral}=    Evaluate    json.dumps($courriel, ensure_ascii=False)    modules=json
    VAR    ${selecteur}=    predicate=name BEGINSWITH "${PREFIXE_COURRIEL_CLIENT}" AND label == ${litteral}
    Attendre la visibilité du contrôle    ${selecteur}
    ${elements}=    Get Webelements    ${selecteur}
    ${element}=    Exiger un seul élément    ${elements}    ${courriel}
    ${nom}=    Get Element Attribute    ${element}    name
    Should Start With    ${nom}    ${PREFIXE_COURRIEL_CLIENT}
    ${id}=    Remove String Using Regexp    ${nom}    ^${PREFIXE_COURRIEL_CLIENT}
    Should Not Be Empty    ${id}
    RETURN    ${id}

La carte doit afficher les informations du client
    [Documentation]    Vérifie le nom, l’e-mail et le résumé de la carte.
    [Arguments]    ${id}    ${nom_complet}    ${courriel}    ${telephone}    ${ville}
    VAR    ${carte}=    xpath=//*[@name="client_card_${id}"]
    Attendre la visibilité du contrôle    ${carte}
    Contrôler un attribut textuel    accessibility_id=client_name_${id}    value    ${nom_complet}
    Contrôler un attribut textuel    accessibility_id=client_email_${id}    value    ${courriel}
    ${details}=    Get Element Attribute    ${carte}    label
    Should Contain    ${details}    PROFESSIONNEL
    Should Contain    ${details}    ${telephone}
    Should Contain    ${details}    ${ville}
    Should Contain    ${details}    Notifications par e-mail : oui
    Should Contain    ${details}    Notifications par SMS : non
```

### `resources/mobile/formulaire.resource`

```robotframework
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
