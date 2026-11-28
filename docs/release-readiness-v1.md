# Préparation de la release V1 — 28 novembre 2026

Ce document consigne les derniers ajustements avant la publication des releases `v1.0.0` de `demo-mobile` et `demo-automation`. Il rassemble les corrections, le scénario définitif, les versions et les résultats de validation. Il se termine par le verdict et les opérations Git restantes.

## Corrections réalisées

| Domaine | Correction |
|---|---|
| Mots-clés métier | Un mot-clé paramétré par interaction du formulaire. La civilité et le type de client sont des arguments, jamais des valeurs codées dans l’implémentation. |
| Cases à cocher | `Définir l’état d’une case` lit l’état courant, appuie seulement s’il diffère, puis attend l’état voulu. Les quatre mots-clés de cochage et décochage sont idempotents. |
| Mot-clé agrégé | `Renseigner les coordonnées du client` est conservé et enchaîne les cinq saisies unitaires. |
| Vérifications | Civilité, type de client et préférences de communication sont passés en arguments aux vérifications du formulaire et de la carte. |
| Recherche de la ville | Classement `ABSENT`, `HORS_ECRAN` ou `VISIBLE`. Défilement borné pour les deux premiers. Échec immédiat sur plusieurs correspondances ou erreur Appium. Recherche par classe et filtrage conservés. |
| Lanceur | Contrôle préalable et erreurs préfixées `[Configuration]`, `[uv]`, `[Python]`, `[Appium]`, `[Relais USB]`, `[WDA]` et `[Ports]`. Nettoyage par `trap` inchangé. |
| Documentation | Liens de la copie de qualification vers le design et les captures de `demo-mobile`, liens croisés entre READMEs, guides et compatibilité mis à jour. |
| IDE | Le gestionnaire d’environnement imposé est retiré. Seul l’interpréteur par défaut `.venv` du projet est conservé. |
| Versions | `demo-mobile` `1.0.0+2`, manifeste Python `1.0.0`. |

Les stratégies de localisation validées sont conservées. Les sélecteurs construits pour MOB‑01 sont identiques caractère pour caractère aux sélecteurs validés, comme le montrent les journaux. Le POC historique, le mécanisme WDA, les versions des outils et les dépendances sont inchangés. Aucun comportement fonctionnel ni élément graphique de l’application n’a été modifié.

## Scénario Robot Framework définitif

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

## Mots-clés métier disponibles

| Ressource | Mot-clé | Arguments | Rôle |
|---|---|---|---|
| `navigation` | `Ouvrir le formulaire de création` | — | Ouvre le formulaire depuis la liste |
| `navigation` | `Enregistrer le client` | — | Appuie sur Enregistrer |
| `navigation` | `L’enregistrement doit être confirmé` | — | Vérifie « Client enregistré » |
| `navigation` | `Revenir à la liste des clients` | — | Revient à la liste et attend le compteur |
| `formulaire` | `Sélectionner la civilité` | civilité (`Mme.` ou `M.`) | Prédicat iOS sur identifiant et libellé, puis `selected` vrai |
| `formulaire` | `Saisir le nom` | nom | Accessibility ID |
| `formulaire` | `Saisir le prénom` | prénom | XPath |
| `formulaire` | `Saisir l’adresse e-mail` | e-mail | Prédicat iOS |
| `formulaire` | `Saisir le téléphone` | téléphone | Chaîne de classes |
| `formulaire` | `Saisir la ville` | ville | Classe et filtrage, puis fermeture du clavier |
| `formulaire` | `Sélectionner le type de client` | type | Chaîne de classes pour ouvrir, prédicat sur le libellé de l’option, relecture par identifiant |
| `formulaire` | `Cocher les notifications e-mail` / `Décocher les notifications e-mail` | — | Réglage idempotent par Accessibility ID |
| `formulaire` | `Cocher les notifications SMS` / `Décocher les notifications SMS` | — | Réglage idempotent par XPath |
| `formulaire` | `Renseigner les coordonnées du client` | nom, prénom, e-mail, téléphone, ville | Enchaîne les cinq saisies unitaires |
| `formulaire` | `Les coordonnées doivent être correctes` | nom, prénom, e-mail, téléphone, ville | Remonte en haut du formulaire et relit les cinq valeurs |
| `formulaire` | `La civilité doit être sélectionnée` | civilité | Relit `selected` |
| `clients` | `La liste des clients doit être vide` | — | Attend le message de liste vide |
| `clients` | `Le compteur de clients doit valoir` | nombre | Libellé exact au singulier ou au pluriel |
| `clients` | `Retrouver le client par son adresse e-mail` | e-mail | Renvoie l’identifiant de la carte |
| `clients` | `La carte doit afficher l’identité du client` | id, nom complet, e-mail | Carte visible, nom et e-mail exacts |
| `clients` | `La carte doit afficher les coordonnées du client` | id, type, téléphone, ville | Type en majuscules, téléphone et ville dans le résumé |
| `clients` | `La carte doit afficher les préférences de communication` | id, e-mail actif, SMS actif | Booléens traduits en « oui » ou « non » |

Les primitives AppiumLibrary restent en anglais dans les ressources (`Click Element`, `Input Text`, `Get Element Attribute`, `Swipe`…). Les mots-clés techniques de `interactions.resource` et `session.resource` sont inchangés, hormis l’ajout de `Convertir en littéral de prédicat`.

## Versions internes

| Élément | Avant | Release |
|---|---|---|
| `demo-mobile` `pubspec.yaml` | `0.1.0+1` | `1.0.0+2` |
| Build iOS installée | `0.1.0+1` | `CFBundleShortVersionString` 1.0.0, `CFBundleVersion` 2 |
| Build Web | — | `version.json` : 1.0.0, build 2 |
| `demo-automation` `pyproject.toml` | `0.1.0` | `1.0.0` |
| `uv.lock` | `rf-hybrid-demo` 0.1.0 | `rf-hybrid-demo` 1.0.0. Aucune autre ligne modifiée |

Les versions des outils restent celles de la [matrice de compatibilité](compatibility.md) : Flutter 3.50.1, Dart 3.14.0, Xcode 27.2, Python 3.14.6, Robot Framework 7.5.1, AppiumLibrary 3.2.1, RobotCode 2.8.0, Robocop 9.4.0, Node.js 26.10.0, Appium 4.0.2, XCUITest 13.1.0 et WebDriverAgent 17.0.2.

## Résultats Flutter

| Contrôle | Résultat |
|---|---|
| `dart format lib test` | 11 fichiers, 0 modifié |
| `flutter analyze` | Aucun problème |
| `flutter test` | 8 tests réussis |
| `flutter pub get --enforce-lockfile --offline` | Réussi, `pubspec.lock` identique octet par octet |
| `flutter build web` | Réussi |
| Build iOS Release | `flutter build ios --release --no-codesign`, puis `xcodebuild` Release signé avec l’équipe fournie localement : `BUILD SUCCEEDED` |
| Signature | `codesign --verify --deep --strict` : valide et conforme à l’exigence désignée. Équipe identique au certificat local |
| Installation et lancement | `devicectl` : installation réussie, version 1.0.0 build 2 relue sur l’iPhone, lancement réussi hors débogueur |

## Résultats RobotCode et Robocop

| Contrôle | Résultat |
|---|---|
| `uv lock --check` et `uv sync --locked --offline --check` | Réussis, 59 paquets vérifiés, aucune modification |
| `robotcode analyze code tests resources variables` | 9 fichiers, 0 erreur, 0 avertissement |
| `robocop check --no-cache tests resources variables` | Aucun diagnostic |
| Dry run POC et MOB‑01 | 2 tests réussis |
| `bash -n tools/demo-mobile/demo.sh` | Réussi |
| Contrôle hors appareil de la recherche de la ville | Bibliothèque factice temporaire : visible, absent puis visible, hors écran puis visible, absent ou hors écran persistant, ambiguïté et erreur Appium se comportent comme prévu. Ambiguïté et erreur échouent sans défilement supplémentaire |

## Exécutions physiques

iPhone 14 Pro, iOS 27.2.1, build `1.0.0+2`, WebDriverAgent démarré manuellement depuis Xcode, lanceur `tools/demo-mobile/demo.sh`.

| Exécution | Résultat | Durée du test | Rapports locaux |
|---|---|---|---|
| Essai unique | PASS | 24,9 s | `results/release-v1/session.mz3qj5/robot-1/` |
| Série 1/3 | PASS | 24,3 s | `results/release-v1/session.csnJET/robot-1/` |
| Série 2/3 | PASS | 25,1 s | `results/release-v1/session.csnJET/robot-2/` |
| Série 3/3 | PASS | 23,3 s | `results/release-v1/session.csnJET/robot-3/` |
| Avec aperçu QuickTime | PASS | 24,7 s | `results/release-v1/session.v2BAkK/robot-1/` |

| Vérification | Constat |
|---|---|
| Assertions | Toutes réussies à chaque passage : liste vide, compteur 0, civilité, cinq valeurs, type, deux cases, confirmation, carte retrouvée par e-mail, identité, coordonnées et préférences de la carte, compteur 1 |
| Stratégies de localisation | Requêtes de la série dans le journal Appium : 93 `accessibility id`, 33 `-ios predicate string`, 27 `xpath`, 18 `-ios class chain` et 6 `class name`, soit les cinq familles à chaque exécution |
| Sélecteurs construits | Les appuis journalisés portent exactement `predicate=name == "civility_female_radio" AND label == "Mme."` et `predicate=label == "Professionnel"` |
| Idempotence | Un appui sur la case e-mail et aucun sur la case SMS par passage |
| Ville | Trouvée unique et visible à la première recherche. Aucun cas ambigu ni d’erreur Appium |
| État initial | Liste vide et compteur à 0 à chaque passage, sans réinitialisation manuelle |
| Fermeture des sessions | `Close All Applications` réussi à chaque teardown, requêtes `DELETE /session` présentes dans chaque journal |
| Arrêt des processus | Ports 18100 et 14723 libres et aucun processus du relais, d’Appium ou de Robot restant après chaque lanceur |
| Rapports | `output.xml`, `log.html` et `report.html` présents pour chaque exécution, avec `appium.log` et `usb.log` |

Aucune relance automatique n’a été utilisée. Les trois exécutions de la série sont consécutives, dans le même processus Appium.

## Problèmes rencontrés

- **Outils hors `PATH`.** Flutter et Appium ne sont pas dans le `PATH` par défaut du Mac. Les versions validées de l’outillage local du POC ont été utilisées, avec les variables du fichier d’environnement local. Aucun outil n’a été installé ou mis à jour.
- **Verrou uv hors ligne.** `uv lock --offline` ne trouvait pas les métadonnées dans le cache. `uv lock` en ligne a résolu les mêmes versions et n’a modifié que la version du projet. Les contrôles hors ligne réussissent ensuite.
- **Diagnostics de l’éditeur.** L’extension VS Code signalait des mots-clés AppiumLibrary introuvables, car elle n’utilisait pas `.venv`. Le réglage `python.defaultInterpreterPath` relatif au projet a été conservé pour cette raison. La CLI RobotCode, qui fait foi, ne signale aucun diagnostic.
- **Liens vers `demo-mobile`.** Les liens de la copie de qualification visent la release `v1.0.0` de `demo-mobile`. Ils ne fonctionneront qu’après la création et le push de ce tag.
- **Diagnostic Python sans `.venv`.** Si `.venv` est absent, uv peut retenir un interpréteur système 3.14.6. Le lanceur signale alors un environnement non conforme au verrou plutôt qu’un interpréteur absent. L’action proposée, `uv sync --locked`, reste la bonne.

## Verdict

**GO pour la publication des releases `v1.0.0`**, sous réserve de ton accord et des opérations Git ci-dessous. Les deux projets sont fonctionnels, les versions internes sont alignées, la build `1.0.0+2` est signée et installée, et les corrections de revue ont été rejouées sur l’iPhone physique sans échec ni relance.

## Opérations Git restantes

Aucune de ces opérations n’a été effectuée. Les deux dépôts sont sur `develop`.

| Dépôt | État local | Opérations à réaliser après accord |
|---|---|---|
| `UnqualifiableDemo/demo-mobile` | `develop` à `108172a`. Modifications non commitées : `pubspec.yaml`, `README.md`, `CHANGELOG.md`, `docs/qualification-ios-v1.md` | Commit de préparation sur `develop`, puis merge dans `main`, tag `v1.0.0`, push et publication de la release |
| `UnqualifiableDemo/demo-automation` | `develop` à `7cacbf1`. Modifications non commitées : scénario, ressources, sélecteurs, lanceur, `pyproject.toml`, `uv.lock`, `.vscode/settings.json` et documentation, dont ce document | Commit de préparation sur `develop`, puis merge dans `main`, tag `v1.0.0`, push et publication de la release |

Ordre conseillé : `fetch` et vérification des références distantes, puis publier `demo-mobile` en premier pour que les liens de `demo-automation` vers son tag soient valides. Utiliser les notes proposées dans la [revue V1](review-v1.md#notes-de-release-proposées). Dater les entrées `v1.0.0` des CHANGELOG au moment du tag.
