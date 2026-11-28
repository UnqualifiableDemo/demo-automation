# Stratégies d’identification de MOB-01

La matrice ci-dessous décrit l’usage des sélecteurs dans le scénario. Les types et les attributs observés sur l’iPhone figurent dans le [contrat d’accessibilité](accessibility-contract.md).

| Cible | Sélecteur ou stratégie | Vérification |
|---|---|---|
| Civilité Mme. | `predicate=name == "civility_female_radio" AND label == "Mme."` | `selected` vrai |
| Nom | `accessibility_id=lastname_input` | `value` égale à Martin |
| Prénom | `xpath=//XCUIElementTypeTextField[@name="firstname_input"]` | `value` égale à Camille |
| E-mail | `predicate=type == "XCUIElementTypeTextField" AND name == "email_input"` | `value` égale à camille@example.test |
| Téléphone | `` chain=**/XCUIElementTypeTextField[`name == "phone_input"`] `` | `value` égale à 0612345678, zéro initial compris |
| Ville | `class=XCUIElementTypeTextField`, puis filtre exact sur `name == city_input` | Un seul résultat visible et `value` égale à Paris |
| Type de client | `` chain=**/XCUIElementTypeButton[`name == "customer_type_dropdown"`] `` à l’ouverture, puis `accessibility_id=customer_type_dropdown` | `value` égale à Professionnel |
| Option Professionnel | `predicate=label == "Professionnel"` dans le menu ouvert | Après sélection, relire le contrôle fermé |
| Notifications e-mail | `accessibility_id=email_notifications_checkbox` | `value` normalisée à vrai après activation si nécessaire |
| Notifications SMS | `xpath=//XCUIElementTypeSwitch[@name="sms_notifications_checkbox"]` | `value` normalisée à faux |
| Liste vide et compteur | `accessibility_id=empty_clients_message`, `accessibility_id=clients_count` | Visibilité du message vide puis `value` exacte du compteur (singulier ou pluriel) |
| Navigation et confirmation | `new_client_button`, `client_form`, `save_client_button`, `success_message`, `back_to_clients_button` par Accessibility ID | Visibilité des cibles, `value` égale à Client enregistré pour la confirmation |
| E-mail sur la carte | `predicate=name BEGINSWITH "client_email_" AND label == "camille@example.test"` | Un seul résultat, lecture de `name` et retrait du préfixe |
| Carte et nom affiché | XPath sur `name="client_card_<id>"`, puis Accessibility ID sur `client_name_<id>` et `client_email_<id>` | `label` de la carte pour les détails, `value` exacte pour le nom complet et l’e-mail |

Le menu Flutter fermé passe de `XCUIElementTypeButton` à `XCUIElementTypeStaticText` après le choix. Son identifiant reste stable. Dans le menu ouvert, `accessibility_id=customer_type_professional` et `predicate=value == "Professionnel"` sont des alternatives pour cette option. La qualification a exercé la stratégie par valeur sur « Particulier » et celle par identifiant sur « Association ».

Pour la ville, `Get Webelements` renvoie des objets `WebElement`. La méthode `_element_find` d’AppiumLibrary 3.2.1 accepte l’objet lui-même. `Clear Text`, `Input Text` et `Get Element Attribute` utilisent ainsi le champ issu du filtrage. La visibilité est lue sur l’objet avec `Get Element Attribute`, car le Libdoc de `Expect Element` déclare un sélecteur de type chaîne.

Le suffixe de carte est calculé à partir de l’e-mail à chaque recherche. Son format et sa valeur restent sous le contrôle de l’application.
