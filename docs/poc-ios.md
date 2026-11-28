# Rejeu du POC sur iPhone

## Préparer le Mac connecté à l’iPhone

1. Utiliser Xcode 27.2, Node.js 26.10.0, Appium 4.0.2 et le pilote XCUITest 13.1.0 du DÉMO. Le pilote validé résout WebDriverAgent 17.0.2 et Remote XPC 6.0.4. Réutiliser l’outillage local existant.
2. Depuis la racine du dépôt, exécuter `uv sync --locked` avec Python 3.14.6 déjà disponible.
3. Ajouter l’exécutable Appium au `PATH` et exporter `APPIUM_HOME` vers le répertoire local du pilote validé. Pour le lanceur, ces exports peuvent aussi être placés dans un fichier shell local désigné par `DEMO_ENV_FILE`.
4. Brancher et déverrouiller l’iPhone, approuver l’appairage et activer le mode développeur. Récupérer son identifiant avec `xcrun xctrace list devices`, puis le fournir localement via `DEMO_PHONE_UDID`.
5. Installer la build Release signée du compteur POC sur l’iPhone. Son bundle par défaut est `com.rfhybriddemo.flutterCounter`. Exporter `DEMO_POC_BUNDLE_ID` si la build a été signée avec un autre identifiant. Le scénario attend `poc_counter` avec l’attribut `value` et l’identifiant `poc_increment`.

## Lancer les services et les tests

1. Avec le même environnement Appium, exécuter `appium driver run xcuitest open-wda`. Dans Xcode, sélectionner le schéma signé **WebDriverAgentRunner** et l’iPhone, puis lancer **Product → Test**. Laisser le runner actif après le message `ServerURLHere`.
2. Exécuter `tools/poc-mobile/demo.sh validate`. Le script démarre Appium sur `127.0.0.1:14723` et le relais USB sur `127.0.0.1:18100` vers le port 8100 de WDA. Il vérifie la disponibilité, exécute trois fois le test et arrête les deux processus à la sortie.
3. Pour inspecter séparément, exécuter `tools/poc-mobile/demo.sh serve`. Dans un second terminal, utiliser `tools/poc-mobile/demo.sh status` pour vérifier WDA et `tools/poc-mobile/demo.sh test` pour un essai unique. Arrêter `serve` avec **Ctrl+C** avant une série `validate`.

Les rapports et journaux sont écrits dans `results/poc-mobile/` par défaut. `DEMO_OUTPUT_DIR` permet de choisir un autre emplacement local. Fournir les réglages dans chaque terminal qui en a besoin. Les deux ports de boucle locale font partie du parcours validé et doivent être libres avant le démarrage.

Pour un contrôle sans iPhone, exécuter `DEMO_PHONE_UDID=dry-run uv run --locked --no-sync robotcode robot --dryrun --outputdir results/dry-run tests/poc-mobile`. L’exécution à blanc vérifie la suite sans ouvrir de session Appium.
