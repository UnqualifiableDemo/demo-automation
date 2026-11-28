# Automatisation mobile V1

MOB-01 crée le client fictif Mme. Camille Martin dans la build iOS Release de `demo-mobile`. Le scénario vérifie la liste vide, les valeurs et états du formulaire, la confirmation, la carte retrouvée par e-mail et le compteur final. Les suites utilisent le même environnement Python verrouillé que le POC compteur.

## Architecture

| Fichier | Responsabilité |
|---|---|
| `tests/mobile/creation_client.robot` | Données fictives, étapes métier en français, mise en place et teardown |
| `resources/mobile/session.resource` | Ouverture XCUITest, capture en cas d’échec et fermeture |
| `resources/mobile/navigation.resource` | Ouverture du formulaire, enregistrement, confirmation et retour |
| `resources/mobile/formulaire.resource` | Choix de la civilité et du type, saisie des coordonnées et contrôle des préférences |
| `resources/mobile/clients.resource` | Compteur, résolution dynamique du client et contrôles de la carte |
| `resources/mobile/interactions.resource` | Visibilité, lecture d’attributs, contrôle d’unicité, normalisation et gestes |
| `variables/mobile/` | Sélecteurs et configuration Appium, dont l’UDID fourni par l’environnement |
| `tools/demo-mobile/demo.sh` | Démarrage du relais historique et d’Appium, exécution et arrêt des processus lancés |

Les valeurs de formulaire sont relues dans l’arbre après la saisie. XCUITest peut exposer les attributs d’un contrôle alors que son indicateur de visibilité est faux après un défilement. La suite vérifie la visibilité avant les interactions et lit les valeurs directement lors de la vérification finale du formulaire.

Les capacités `noReset`, `forceAppLaunch` et `shouldTerminateApp` sont reprises du POC. Les données de la build V1 résident en mémoire et un nouveau processus repart avec une liste vide. Chaque test ferme sa session en teardown, avec une capture préalable en cas d’échec d’une session ouverte.

Le mot-clé `Retrouver le client par son adresse e-mail` renvoie l’identifiant applicatif déduit du nœud d’accessibilité. La vérification de la carte réutilise cet identifiant. Les mots-clés du formulaire utilisent la localisation française de Robot Framework avec les primitives natives d’AppiumLibrary en anglais dans les ressources.

## Synchronisation et corrections

- La visibilité est attendue après les transitions. Les lectures utilisent la valeur de chaque champ, `selected` pour la civilité et `value` pour les notifications. Les états `true/false` et `1/0` sont convertis en booléens.
- Le défilement masque le clavier iOS et rend les contrôles hors écran accessibles. Le journal Appium a montré que `Swipe By Percent` envoyait un déplacement horizontal pour le retour vers le haut dans cette version. La suite utilise `Swipe` avec un point de départ et un point d’arrivée calculés à partir des dimensions de la fenêtre.
- Un premier essai a mis en évidence une collision entre les arguments métier et les variables des sélecteurs, car Robot Framework ignore la casse. Les sélecteurs de saisie portent désormais le préfixe `CHAMP_`.
- Une coupure ponctuelle du proxy WDA pendant la saisie de la ville a été observée. La capture d’échec et la fermeture de session ont réussi. L’essai suivant a franchi la saisie de la ville.

Voir le [guide d’exécution](run-mobile-demo.md), les [stratégies de localisation](locator-strategies.md), la [qualification iOS](qualification-ios-v1.md) et le [contrat d’accessibilité](accessibility-contract.md). Les deux documents de qualification sont des copies de référence du dépôt applicatif. Leurs liens relatifs vers les captures et le design se consultent depuis le dépôt applicatif d’origine.

## Bilan du 28 novembre 2026

| Contrôle | Résultat |
|---|---|
| RobotCode 2.8.0, analyse du POC et de MOB-01 | 9 fichiers, 0 erreur, 0 avertissement |
| Robocop et syntaxe Bash du lanceur | Contrôles réussis |
| Dry run Robot Framework 7.5.1 | 2 scénarios réussis, dont le compteur historique |
| Essai complet sur iPhone 14 Pro avec aperçu QuickTime | 1 réussite en 24 s, compteur de 0 à 1 et session fermée |
| Série consécutive sur iPhone 14 Pro | 3 réussites sur 3, avec la même suite et sans réinitialisation manuelle. À chaque passage, compteur de 0 à 1 et session fermée. |
| Arrêt des services | Les deux ports locaux étaient libres à la sortie du lanceur |

Les trois rapports de la série figurent dans `results/demo-mobile/session.tMBR7W/robot-1/`, `robot-2/` et `robot-3/`.

Rapports de l’essai et du dry run sous `results/demo-mobile/session.q1AwFl/robot-1/` et `results/demo-mobile/dryrun-all/`.
