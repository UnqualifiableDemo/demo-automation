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
