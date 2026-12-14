Modele logique de donnees (MLD)
SGBD choisi : MySQL.
Conventions

- PK : cle primaire.
- FK : cle etrangere.
- Les identifiants sont des nombres entiers qui s'incrementent automatiquement.
- Les montants utilisent DECIMAL(12,2) et les dates avec les heures utilisent DATETIME.

Relations
LIVREUR

- `id_livreur` : INT UNSIGNED, PK.
- `nom` : VARCHAR(100), obligatoire.
- `telephone` : VARCHAR(30).

MOTO

- `id_moto` : INT UNSIGNED, PK.
- `immatriculation` : VARCHAR(30), obligatoire et unique.
- `marque` : VARCHAR(100).
- `modele` : VARCHAR(100).

DEPOT

- `id_depot` : INT UNSIGNED, PK.
- `nom` : VARCHAR(100), obligatoire.
- `adresse` : VARCHAR(255).

ZONE

- `id_zone` : INT UNSIGNED, PK.
- `nom` : VARCHAR(100), obligatoire.

DISTANCE_DEPOT_ZONE

- `id_depot` : INT UNSIGNED, PK composee et FK vers `DEPOT(id_depot)`.
- `id_zone` : INT UNSIGNED, PK composee et FK vers `ZONE(id_zone)`.
- `distance_km` : DECIMAL(8,2), obligatoire et superieure ou egale a zero.

La combinaison du depot et de la zone permet de connaitre la distance entre les deux.

TOURNEE

- `id_tournee` : INT UNSIGNED, PK.
- `debut` : DATETIME, obligatoire.
- `fin` : DATETIME, obligatoire.
- `recette` : DECIMAL(12,2), obligatoire et superieure ou egale a zero.
- `cout_carburant` : DECIMAL(12,2), obligatoire et superieur ou egal a zero.
- `id_livreur` : INT UNSIGNED, FK vers `LIVREUR(id_livreur)`.
- `id_moto` : INT UNSIGNED, FK vers `MOTO(id_moto)`.
- `id_depot` : INT UNSIGNED, FK vers `DEPOT(id_depot)`.
- `id_zone` : INT UNSIGNED, FK vers `ZONE(id_zone)`.

La combinaison `id_depot` et `id_zone` doit aussi exister dans la table `DISTANCE_DEPOT_ZONE`.

PANNE

- `id_panne` : INT UNSIGNED, PK.
- `date_debut` : DATETIME, obligatoire.
- `date_fin` : DATETIME, obligatoire.
- `id_moto` : INT UNSIGNED, FK vers `MOTO(id_moto)`.

PARAMETRE_SALAIRE

- `id_parametre` : INT UNSIGNED, PK.
- `date_debut_application` : DATETIME, obligatoire.
- `date_fin_application` : DATETIME, indique jusqu'a quand le parametre est valable.
- `versement_minimum` : DECIMAL(12,2), obligatoire.
- `taux_si_minimum_atteint` : DECIMAL(5,2), taux applique lorsque le minimum est atteint (25 % par defaut).
- `taux_sinon` : DECIMAL(5,2), taux applique lorsque le minimum n'est pas atteint (8 % par defaut).
- `id_moto` : INT UNSIGNED, FK vers `MOTO(id_moto)`.

Relations et cardinalites

- Un livreur peut effectuer plusieurs tournees, mais une tournee est toujours attribuee a un seul livreur.
- Une moto peut etre utilisee dans plusieurs tournees. Chaque tournee utilise une seule moto.
- Un depot peut etre le point de depart de plusieurs tournees et etre associe a plusieurs zones.
- Une zone peut etre desservie depuis plusieurs depots.
- Chaque tournee doit utiliser un depot et une zone dont la distance est deja enregistree dans `DISTANCE_DEPOT_ZONE`.
- Une moto peut avoir plusieurs pannes au cours du temps.
- Une moto peut egalement avoir plusieurs parametres de salaire pour conserver les anciens taux.

Regles d'integrite a appliquer

- Pour une tournee ou une panne, la date de fin doit toujours etre apres la date de debut.
- La recette, le cout du carburant, la distance et le versement minimum doivent etre positifs ou egaux a zero.
- Une moto en panne ne peut pas effectuer une tournee pendant sa periode de panne.
- Pour une meme moto, les periodes d'application des parametres de salaire ne doivent pas se chevaucher.
- Le versement journalier est obtenu en additionnant les recettes de toutes les tournees effectuees par une moto pendant la journee.
- Le salaire est calcule en utilisant le parametre qui correspond a la date concernee.
- Les anciens taux de salaire sont conserves pour pouvoir retrouver les changements effectues.
- Un livreur peut changer de moto entre deux tournees, mais il doit garder la meme moto pendant toute une tournee.