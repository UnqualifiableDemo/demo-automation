Language: fr

*** Paramètres ***
Documentation    Mots-clés du parcours clients (navigation).
Ressource    interactions.resource


*** Mots-clés ***
Ouvrir le formulaire de création
    [Documentation]    Ouvre le formulaire depuis la liste.
    Appuyer sur le contrôle visible    ${NOUVEAU_CLIENT}
    Attendre la visibilité du contrôle    ${FORMULAIRE_CLIENT}

Enregistrer le client
    [Documentation]    Déclenche l’enregistrement du formulaire.
    Appuyer sur le contrôle visible    ${ENREGISTRER}

L’enregistrement doit être confirmé
    [Documentation]    Attend et vérifie le message de confirmation.
    Contrôler un attribut textuel    ${CONFIRMATION}    value    Client enregistré

Revenir à la liste des clients
    [Documentation]    Revient à la liste et attend le compteur.
    Appuyer sur le contrôle visible    ${RETOUR_CLIENTS}
    Attendre la visibilité du contrôle    ${COMPTEUR_CLIENTS}
