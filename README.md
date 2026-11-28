# demo-automation

Socle Robot Framework pour les tests transverses. Le scénario V1 contrôle le compteur Flutter POC installé sur un iPhone via Appium et WebDriverAgent.

Sur le MacBook Pro, utiliser Python 3.14.6 et uv existants. Depuis le dépôt, créer l’environnement du projet à partir du verrou validé avec `uv sync --locked`, puis vérifier les versions avec `uv run --locked --no-sync robotcode discover info`. Le nom interne `rf-hybrid-demo` dans les fichiers Python est conservé pour reprendre le manifeste et le verrou à l’identique.

`tests/` contient les suites, `resources/` et `variables/` accueillent les futurs éléments partagés, `tools/` contient les scripts et `docs/` les procédures. L’exécution USB se fait sur le Mac connecté à l’iPhone, notamment l’iMac de démonstration. L’automatisation cible le bundle installé et ses identifiants d’accessibilité.

[Installation locale et exécution du POC](docs/poc-ios.md)
