-- Afficher tous les équipements installés dans un lieu donné.

select Devices.Nom from Devices  inner join Locations on Locations.Id = Id_Locations;

+----------------------+
| Nom                  |
+----------------------+
| Passerelle IoT       |
| Alarme connectee     |
| Camera intelligente  |
| Compteur intelligent |
| Controleur thermique |
| Systeme surveillance |
| Station meteo        |
+----------------------+

select * from Devices  inner join Locations on Locations.Id = Id_Locations;

+----+----------------------+--------------+----------------+--------------+----+-----------------------+------------------+------------------------------+
| Id | Nom                  | Numero_serie | Etat           | Id_Locations | Id | Nom                   | Adresse          | Description                  |
+----+----------------------+--------------+----------------+--------------+----+-----------------------+------------------+------------------------------+
|  1 | Passerelle IoT       | IOT-001      | En ligne       |            1 |  1 | Salle Serveur         | Agadir, Maroc    | Salle contenant les serveurs |
|  6 | Alarme connectee     | IOT-006      | En ligne       |            1 |  1 | Salle Serveur         | Agadir, Maroc    | Salle contenant les serveurs |
|  2 | Camera intelligente  | IOT-002      | En ligne       |            2 |  2 | Bureau Administration | Agadir, Maroc    | Espace administratif         |
|  7 | Compteur intelligent | IOT-007      | Hors ligne     |            2 |  2 | Bureau Administration | Agadir, Maroc    | Espace administratif         |
|  3 | Controleur thermique | IOT-003      | Hors ligne     |            3 |  3 | Salle de reunion      | Agadir, Maroc    | Salle de reunion             |
|  4 | Systeme surveillance | IOT-004      | En maintenance |            4 |  4 | Entrepot              | Inezgane, Maroc  | Zone de stockage             |
|  5 | Station meteo        | IOT-005      | En ligne       |            5 |  5 | Laboratoire           | Taroudant, Maroc | Laboratoire de tests         |
+----+----------------------+--------------+----------------+--------------+----+-----------------------+------------------+------------------------------+

select Devices.Nom from Devices  inner join Locations on Locations.Id = Id_Locations where Locations.Id = 1;

+------------------+
| Nom              |
+------------------+
| Passerelle IoT   |
| Alarme connectee |
+------------------+
-- Afficher tous les capteurs associés à un équipement spécifique.

SELECT Sensors.Nom from Sensors inner join Devices on Id_Devices = Devices.Id where Devices.Id = 1 ;

+---------------------+
| Nom                 |
+---------------------+
| Capteur temperature |
| Capteur humidite    |
+---------------------+

SELECT Sensors.Nom from Sensors inner join Devices on Id_Devices = Devices.Id;

+----------------------+
| Nom                  |
+----------------------+
| Capteur temperature  |
| Capteur humidite     |
| Capteur luminosite   |
| Capteur temperature  |
| Capteur mouvement    |
| Capteur pression     |
| Capteur temperature  |
| Capteur fumee        |
| Capteur consommation |
+----------------------+

SELECT Sensors.Nom from Sensors inner join Devices on Id_Devices = Devices.Id where Devices.Id = 5;

+---------------------+
| Nom                 |
+---------------------+
| Capteur pression    |
| Capteur temperature |
+---------------------+

-- Afficher tous les équipements appartenant à un groupe donné.

select d.Nom from Devices d inner join DEVICE_GROUP on d.Id = Id_devices inner join gestions_equipements_iot.Groups G on G.Id = Id_Groups ;

+----------------------+
| Nom                  |
+----------------------+
| Camera intelligente  |
| Systeme surveillance |
| Alarme connectee     |
| Passerelle IoT       |
| Controleur thermique |
| Compteur intelligent |
| Passerelle IoT       |
| Station meteo        |
+----------------------+

-- Identifier les équipements appartenant à plusieurs groupes.
select d.Nom ,count(dg.Id_Groups) as nmbGroup
    -> from Devices d
    -> inner join DEVICE_GROUP dg
    -> on d.Id = dg.Id_devices
    -> group by Id_devices
    -> having nmbGroup > 1;
+----------------+----------+
| Nom            | nmbGroup |
+----------------+----------+
| Passerelle IoT |        2 |
+----------------+----------+

-- Calculer la moyenne des mesures enregistrées pour chaque capteur.
SELECT MS.Id_Sensors,AVG(MS.Valeur_Mesuree) as Moyenne
from Measurements MS  
INNER JOIN Sensors 
ON Sensors.Id = MS.Id_Sensors 
group by MS.Id_Sensors;

+------------+-------------+
| Id_Sensors | Moyenne     |
+------------+-------------+
|          1 |   25.850000 |
|          2 |   46.750000 |
|          3 |  350.000000 |
|          4 |   29.000000 |
|          5 |    1.000000 |
|          6 | 1013.250000 |
|          7 |   22.800000 |
|          8 |   12.000000 |
|          9 |  125.750000 |
+------------+-------------+

-- Identifier le capteur ayant enregistré la valeur de mesure la plus élevée.
