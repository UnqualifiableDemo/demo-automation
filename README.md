# demo-automation

La V1 automatise la création d’un client dans l’application Flutter `demo-mobile` sur iPhone physique. MOB‑01 saisit le formulaire, enregistre le client et retrouve sa carte par e-mail. Le scénario combine plusieurs stratégies de localisation iOS avec Robot Framework et AppiumLibrary.

## Exécuter la démonstration

Avec Python 3.14.6 et uv, depuis la racine du dépôt :

```sh
uv sync --locked
uv run --locked --no-sync robotcode discover info
```

Installer la build iOS Release signée de `demo-mobile`, préparer les paramètres locaux et démarrer WebDriverAgent manuellement depuis Xcode. Le lanceur démarre le relais USB et Appium, exécute MOB‑01 et conserve les rapports sous `results/demo-mobile/`.

```sh
tools/demo-mobile/demo.sh test
tools/demo-mobile/demo.sh validate
```

Le scénario métier est dans `tests/mobile/`, les mots-clés dans `resources/mobile/` et les sélecteurs et paramètres dans `variables/mobile/`. Le projet conserve le nom interne `rf-hybrid-demo` dans son manifeste Python et son verrou.

- [Guide d’exécution](docs/run-mobile-demo.md)
- [Versions compatibles](docs/compatibility.md)
- [Stratégies de localisation](docs/locator-strategies.md)
- [Bilan de qualification](docs/automation-mobile-v1.md)
- [Rejeu du POC compteur historique](docs/poc-ios.md)
