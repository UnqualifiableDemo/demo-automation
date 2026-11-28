# Stratégies d’identification de MOB-01

La matrice ci-dessous décrit l’usage des sélecteurs dans le scénario. Les sélecteurs fixes sont dans `variables/mobile/locators.resource`. Les sélecteurs qui dépendent d’une donnée métier (civilité, type de client, e-mail de la carte) sont construits par les mots-clés à partir de la valeur reçue, avec la même stratégie que le sélecteur validé. Les types et les attributs observés sur l’iPhone figurent dans le [contrat d’accessibilité](accessibility-contract.md).

| Cible | Sélecteur ou stratégie | Vérification |
|---|---|---|
| Civilité | `predicate=name == "<identifiant>" AND label == "<libellé>"`, identifiant tiré de `&{IDENTIFIANTS_CIVILITE}` (`Mme.` → `civility_female_radio`, `M.` → `civility_male_radio`). Pour MOB‑01 : `predicate=name == "civility_female_radio" AND label == "Mme."` | `selected` vrai |
| Nom | `accessibility_id=lastname_input` | `value` égale à Martin |
| Prénom | `xpath=//XCUIElementTypeTextField[@name="firstname_input"]` | `value` égale à Camille |
| E-mail | `predicate=type == "XCUIElementTypeTextField" AND name == "email_input"` | `value` égale à camille@example.test |
| Téléphone | `` chain=**/XCUIElementTypeTextField[`name == "phone_input"`] `` | `value` égale à 0612345678, zéro initial compris |
| Ville | `class=XCUIElementTypeTextField`, puis filtre exact sur `name == city_input` | Résultat classé absent, hors écran ou visible. Défilement seulement si absent ou hors écran. Échec immédiat si plusieurs champs ou erreur Appium. `value` égale à Paris |
| Type de client | `` chain=**/XCUIElementTypeButton[`name == "customer_type_dropdown"`] `` à l’ouverture, puis `accessibility_id=customer_type_dropdown` | `value` égale à Professionnel |
| Option du type | `predicate=label == "<type>"` dans le menu ouvert. Pour MOB‑01 : `predicate=label == "Professionnel"` | Après sélection, relire `value` du contrôle fermé |
| Notifications e-mail | `accessibility_id=email_notifications_checkbox` | `value` lue avant action. Appui seulement si l’état diffère, puis `value` normalisée à l’état voulu |
| Notifications SMS | `xpath=//XCUIElementTypeSwitch[@name="sms_notifications_checkbox"]` | Même logique idempotente. Dans MOB‑01, la case reste décochée sans appui |
| Liste vide et compteur | `accessibility_id=empty_clients_message`, `accessibility_id=clients_count` | Visibilité du message vide puis `value` exacte du compteur (singulier ou pluriel) |
| Navigation et confirmation | `new_client_button`, `client_form`, `save_client_button`, `success_message`, `back_to_clients_button` par Accessibility ID | Visibilité des cibles, `value` égale à Client enregistré pour la confirmation |
| E-mail sur la carte | `predicate=name BEGINSWITH "client_email_" AND label == "camille@example.test"` | Un seul résultat, lecture de `name` et retrait du préfixe |
| Carte et nom affiché | XPath sur `name="client_card_<id>"`, puis Accessibility ID sur `client_name_<id>` et `client_email_<id>` | `value` exacte pour le nom complet et l’e-mail. `label` de la carte pour le type en majuscules, le téléphone, la ville et les préférences « oui » ou « non » |

Le menu Flutter fermé passe de `XCUIElementTypeButton` à `XCUIElementTypeStaticText` après le choix. Son identifiant reste stable. Dans le menu ouvert, `accessibility_id=customer_type_professional` et `predicate=value == "Professionnel"` sont des alternatives pour cette option. La qualification a exercé la stratégie par valeur sur « Particulier » et celle par identifiant sur « Association ».

Pour la ville, `Get Webelements` renvoie des objets `WebElement`. La méthode `_element_find` d’AppiumLibrary 3.2.1 accepte l’objet lui-même. `Clear Text`, `Input Text` et `Get Element Attribute` utilisent ainsi le champ issu du filtrage. La visibilité est lue sur l’objet avec `Get Element Attribute`, car le Libdoc de `Expect Element` déclare un sélecteur de type chaîne.

Le suffixe de carte est calculé à partir de l’e-mail à chaque recherche. Son format et sa valeur restent sous le contrôle de l’application.

Pour les textes insérés dans un prédicat, le mot-clé `Convertir en littéral de prédicat` produit une chaîne entre guillemets avec échappement JSON. Une valeur contenant des guillemets reste ainsi un littéral.

La recherche de la ville distingue cinq situations. Un champ absent ou présent hors écran déclenche un défilement, au plus quatre fois. Un champ unique et visible est renvoyé. Plusieurs correspondances provoquent un échec explicite sans défilement supplémentaire. Une erreur Appium pendant la recherche ou la lecture de visibilité provoque un échec qui cite l’erreur d’origine, sans être traitée comme une absence. La relecture finale accepte un champ hors écran, car XCUITest expose sa valeur après défilement.
