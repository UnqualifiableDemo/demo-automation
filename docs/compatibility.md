# Compatibilité V1

La matrice décrit la combinaison de référence pour MOB‑01. Elle ne définit pas de versions minimales.

| Composant | Version ou référence |
|---|---|
| Application `demo-mobile` | Release Git `v1.0.0` préparée. Build iOS Release qualifiée issue de `108172a`, manifeste `0.1.0+1`, bundle `fr.unqualifiable.demoMobile`. |
| Projet `demo-automation` | Release Git `v1.0.0` préparée. Base MOB‑01 `8ff1051`, manifeste Python `0.1.0`. |
| Flutter | 3.50.1 |
| Dart | 3.14.0 |
| Xcode | 27.2 |
| iOS | 27.2.1 relevé dans l’inventaire local de l’iPhone 14 Pro physique |
| Python | 3.14.6 |
| Robot Framework | 7.5.1 |
| AppiumLibrary | 3.2.1 |
| Appium Python Client | 5.3.1 |
| Selenium | 4.46.0 |
| RobotCode | 2.8.0 |
| Robocop | 9.4.0 |
| Node.js | 26.10.0 |
| Appium | 4.0.2 |
| XCUITest | 13.1.0 |
| WebDriverAgent | 17.0.2 |

**WebDriverAgent doit être démarré manuellement depuis Xcode** sur l’iPhone connecté et déverrouillé. Le lanceur de démonstration utilise le runner actif via le relais USB local. Les outils Python sont restaurés avec `uv sync --locked`.

Le [guide d’exécution](run-mobile-demo.md) détaille les paramètres locaux. La [qualification iOS](qualification-ios-v1.md) et le [bilan d’automatisation](automation-mobile-v1.md) décrivent les validations physiques.
