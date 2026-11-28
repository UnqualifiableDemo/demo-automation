Language: fr

*** Paramètres ***
Documentation    Sélecteurs natifs iOS utilisés par MOB-01.


*** Variables ***
${COMPTEUR_CLIENTS}    accessibility_id=clients_count
${LISTE_VIDE}          accessibility_id=empty_clients_message
${NOUVEAU_CLIENT}     accessibility_id=new_client_button
${FORMULAIRE_CLIENT}  accessibility_id=client_form
${CIVILITE_MME}       predicate=name == "civility_female_radio" AND label == "Mme."
${CHAMP_NOM}                accessibility_id=lastname_input
${CHAMP_PRENOM}             xpath=//XCUIElementTypeTextField[@name="firstname_input"]
${CHAMP_COURRIEL}           predicate=type == "XCUIElementTypeTextField" AND name == "email_input"
${CHAMP_TELEPHONE}          chain=**/XCUIElementTypeTextField[`name == "phone_input"`]
${CHAMPS_TEXTE}       class=XCUIElementTypeTextField
${NOM_CHAMP_VILLE}    city_input
${MENU_TYPE_VIDE}     chain=**/XCUIElementTypeButton[`name == "customer_type_dropdown"`]
${MENU_TYPE}          accessibility_id=customer_type_dropdown
${PROFESSIONNEL}      predicate=label == "Professionnel"
${NOTIFICATIONS_MAIL}    accessibility_id=email_notifications_checkbox
${NOTIFICATIONS_SMS}     xpath=//XCUIElementTypeSwitch[@name="sms_notifications_checkbox"]
${ENREGISTRER}        accessibility_id=save_client_button
${CONFIRMATION}       accessibility_id=success_message
${RETOUR_CLIENTS}     accessibility_id=back_to_clients_button
${PREFIXE_COURRIEL_CLIENT}    client_email_
