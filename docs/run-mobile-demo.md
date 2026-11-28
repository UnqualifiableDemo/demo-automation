# Exécuter la démonstration mobile

1. Sur le Mac, utiliser Python 3.14.6 puis exécuter `uv sync --locked` à la racine du dépôt. Réutiliser Node.js 26.10.0, Appium 4.0.2, XCUITest 13.1.0 et WDA 17.0.2 du POC.
2. Brancher et déverrouiller l’iPhone physique avec le mode développeur actif et la build Release `fr.unqualifiable.demoMobile` installée.
3. Ajouter Appium au `PATH` et exporter `APPIUM_HOME` et `DEMO_PHONE_UDID`. Le lanceur accepte aussi un fichier shell local via `DEMO_ENV_FILE`. Conserver ce fichier hors de Git.
4. Ouvrir le projet WDA via `appium driver run xcuitest open-wda`. Dans Xcode, sélectionner **WebDriverAgentRunner** et l’iPhone, lancer **Product → Test** et laisser le runner actif.
5. Lancer une première exécution, puis la série de trois.

```sh
tools/demo-mobile/demo.sh test
tools/demo-mobile/demo.sh validate
```

Avant de démarrer un service, le lanceur contrôle l’environnement et préfixe chaque erreur par sa catégorie :

| Catégorie | Contrôle | Action attendue |
|---|---|---|
| `[Configuration]` | `DEMO_ENV_FILE` lisible s’il est fourni, `DEMO_PHONE_UDID` et `APPIUM_HOME` définis | Créer ou corriger le fichier local, ou exporter les variables |
| `[uv]` | uv dans le `PATH`, `uv.lock` cohérent avec `pyproject.toml` | Installer uv ou vérifier le verrou |
| `[Python]` | Interpréteur 3.14.6 dans `.venv`, environnement conforme au verrou, imports de Robot Framework, AppiumLibrary, du client Appium et de RobotCode | `uv sync --locked` |
| `[Appium]` | Exécutable dans le `PATH`, pilote XCUITest dans `APPIUM_HOME`, puis `/status` prêt | Corriger le `PATH` ou `APPIUM_HOME`, lire `appium.log` |
| `[Relais USB]` | Node.js, module Remote XPC du pilote, processus du relais actif | Lire `usb.log` |
| `[WDA]` | Relais actif mais connexion au port 8100 refusée, ou `/status` non prêt | Déverrouiller l’iPhone, vérifier le câble et le runner dans Xcode |
| `[Ports]` | 18100 et 14723 libres | Arrêter le processus qui occupe le port |

Le lanceur utilise le relais USB historique sur `127.0.0.1:18100` vers WDA (port 8100 sur l’iPhone). Il vérifie WDA avant de démarrer Appium sur `127.0.0.1:14723`. Les deux ports locaux doivent être libres au lancement. Il ferme ses processus à la sortie et s’arrête au premier échec. Les rapports `output.xml`, `log.html` et `report.html` sont disponibles par exécution, avec les journaux des services dans le même dossier sous `results/demo-mobile/`. L’export local `DEMO_OUTPUT_DIR` permet de choisir la destination.

Pour la démonstration filmée, ouvrir **Fichier → Nouvel enregistrement vidéo** dans QuickTime Player, choisir l’iPhone comme source vidéo et vérifier que son écran s’affiche en direct. Laisser l’aperçu ouvert pendant `tools/demo-mobile/demo.sh test`. L’enregistrement est facultatif.

## Contrôles hors appareil

```sh
DEMO_PHONE_UDID=dry-run uv run --locked --no-sync robotcode analyze code tests resources variables
uv run --locked --no-sync robocop check --no-cache tests resources variables
DEMO_PHONE_UDID=dry-run uv run --locked --no-sync robotcode robot --dryrun --outputdir results/demo-mobile/dryrun tests
```

En cas de WDA indisponible, vérifier le câble, le déverrouillage, l’appairage et l’état du runner dans Xcode avant de relancer. Pour un échec du scénario, ouvrir le journal Robot et la capture du teardown dans le dossier de l’exécution.
