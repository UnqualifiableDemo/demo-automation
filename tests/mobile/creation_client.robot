Language: fr

*** Paramètres ***
Documentation    Parcours de création d’un client sur iPhone.
Ressource    ../../resources/mobile/navigation.resource
Ressource    ../../resources/mobile/formulaire.resource
Ressource    ../../resources/mobile/clients.resource
Mise en place de test    Ouvrir une session sur l’application clients
Démontage de test    Fermer la session de l’application clients


*** Variables ***
${NOM_CLIENT}    Martin
${PRENOM_CLIENT}    Camille
${COURRIEL_CLIENT}    camille@example.test
${TELEPHONE_CLIENT}    0612345678
${VILLE_CLIENT}    Paris


*** Cas de test ***
MOB-01 Créer un nouveau client    # robocop: off=LEN06
    [Documentation]    Vérifie la création du client et sa présence dans la liste après enregistrement.
    La liste des clients doit être vide
    Le compteur de clients doit valoir    0
    Ouvrir le formulaire de création
    Choisir la civilité Madame
    Renseigner les coordonnées du client
    ...    ${NOM_CLIENT}    ${PRENOM_CLIENT}    ${COURRIEL_CLIENT}    ${TELEPHONE_CLIENT}    ${VILLE_CLIENT}
    Choisir le type Professionnel
    Activer uniquement les notifications par e-mail
    Les coordonnées et la civilité doivent être correctes
    ...    ${NOM_CLIENT}    ${PRENOM_CLIENT}    ${COURRIEL_CLIENT}    ${TELEPHONE_CLIENT}    ${VILLE_CLIENT}
    Enregistrer le client
    L’enregistrement doit être confirmé
    Revenir à la liste des clients
    ${id}=    Retrouver le client par son adresse e-mail    ${COURRIEL_CLIENT}
    La carte doit afficher les informations du client
    ...    ${id}    Mme. ${PRENOM_CLIENT} ${NOM_CLIENT}    ${COURRIEL_CLIENT}    ${TELEPHONE_CLIENT}    ${VILLE_CLIENT}
    Le compteur de clients doit valoir    1
