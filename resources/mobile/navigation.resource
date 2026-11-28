Language: fr

*** Paramètres ***
Ressource    interactions.resource

*** Mots-clés ***
Ouvrir le formulaire de création
    Appuyer sur le contrôle visible    ${NOUVEAU_CLIENT}
    Attendre la visibilité du contrôle    ${FORMULAIRE_CLIENT}

Enregistrer le client
    Appuyer sur le contrôle visible    ${ENREGISTRER}

L’enregistrement doit être confirmé
    Contrôler un attribut textuel    ${CONFIRMATION}    value    Client enregistré

Revenir à la liste des clients
    Appuyer sur le contrôle visible    ${RETOUR_CLIENTS}
    Attendre la visibilité du contrôle    ${COMPTEUR_CLIENTS}
