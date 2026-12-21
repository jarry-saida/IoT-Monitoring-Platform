-- Afficher toutes * les colonnes et toutes les lignes des tables

select * from Locations;

+----+-----------------------+------------------+------------------------------+
| Id | Nom                   | Adresse          | Description                  |
+----+-----------------------+------------------+------------------------------+
|  1 | Salle Serveur         | Agadir, Maroc    | Salle contenant les serveurs |
|  2 | Bureau Administration | Agadir, Maroc    | Espace administratif         |
|  3 | Salle de reunion      | Agadir, Maroc    | Salle de reunion             |
|  4 | Entrepot              | Inezgane, Maroc  | Zone de stockage             |
|  5 | Laboratoire           | Taroudant, Maroc | Laboratoire de tests         |
+----+-----------------------+------------------+------------------------------+

select * from Devices;

+----+----------------------+--------------+----------------+--------------+
| Id | Nom                  | Numero_serie | Etat           | Id_Locations |
+----+----------------------+--------------+----------------+--------------+
|  1 | Passerelle IoT       | IOT-001      | En ligne       |            1 |
|  2 | Camera intelligente  | IOT-002      | En ligne       |            2 |
|  3 | Controleur thermique | IOT-003      | Hors ligne     |            3 |
|  4 | Systeme surveillance | IOT-004      | En maintenance |            4 |
|  5 | Station meteo        | IOT-005      | En ligne       |            5 |
|  6 | Alarme connectee     | IOT-006      | En ligne       |            1 |
|  7 | Compteur intelligent | IOT-007      | Hors ligne     |            2 |
+----+----------------------+--------------+----------------+--------------+

select * from Sensors;

+----+----------------------+-------------+--------------+------------+
| Id | Nom                  | Type        | Unite_mesure | Id_Devices |
+----+----------------------+-------------+--------------+------------+
|  1 | Capteur temperature  | Temperature | C            |          1 |
|  2 | Capteur humidite     | Humidite    | %            |          1 |
|  3 | Capteur luminosite   | Luminosite  | Lux          |          2 |
|  4 | Capteur temperature  | Temperature | C            |          3 |
|  5 | Capteur mouvement    | Mouvement   | Detection    |          4 |
|  6 | Capteur pression     | Pression    | hPa          |          5 |
|  7 | Capteur temperature  | Temperature | C            |          5 |
|  8 | Capteur fumee        | Fumee       | ppm          |          6 |
|  9 | Capteur consommation | Energie     | kWh          |          7 |
+----+----------------------+-------------+--------------+------------+

select * from Measurements;

+----+----------------+---------------------+------------+
| Id | Valeur_Mesuree | Date_Mesure         | Id_Sensors |
+----+----------------+---------------------+------------+
|  1 |          25.50 | 2026-12-15 08:00:00 |          1 |
|  2 |          26.20 | 2026-12-15 09:00:00 |          1 |
|  3 |          45.00 | 2026-12-15 08:00:00 |          2 |
|  4 |          48.50 | 2026-12-15 09:00:00 |          2 |
|  5 |         350.00 | 2026-12-15 08:30:00 |          3 |
|  6 |          29.00 | 2026-12-15 09:00:00 |          4 |
|  7 |           1.00 | 2026-12-15 09:15:00 |          5 |
|  8 |        1013.25 | 2026-12-15 08:00:00 |          6 |
|  9 |          22.80 | 2026-12-15 08:00:00 |          7 |
| 10 |          12.00 | 2026-12-15 08:30:00 |          8 |
| 11 |         125.75 | 2026-12-15 09:00:00 |          9 |
+----+----------------+---------------------+------------+

select * from gestions_equipements_iot.Groups;

+----+---------------+----------------------------------------------+
| Id | Nom           | Description                                  |
+----+---------------+----------------------------------------------+
|  1 | Securite      | Equipements de securite et surveillance      |
|  2 | Climatisation | Equipements de controle de temperature       |
|  3 | Energie       | Equipements de gestion energetique           |
|  4 | Environnement | Equipements de surveillance environnementale |
+----+---------------+----------------------------------------------+

select * from DEVICE_GROUP;

+------------+-----------+
| Id_devices | Id_Groups |
+------------+-----------+
|          2 |         1 |
|          4 |         1 |
|          6 |         1 |
|          1 |         2 |
|          3 |         2 |
|          7 |         3 |
|          1 |         4 |
|          5 |         4 |
+------------+-----------+


