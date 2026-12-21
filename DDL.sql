-- Creer une nouvelle base de donnees

create database gestions_equipements_iot;

show databases;

-- Afficher toutes les bases de donnees disponibles

+--------------------------+
| Database                 |
+--------------------------+
| gestions_equipements_iot |
| information_schema       |
| mysql                    |
| performance_schema       |
| sys                      |
+--------------------------+

-- Selectionner la base de donnees pour travailler dessus

use gestions_equipements_iot;


-- Creer la table LOCATIONS qui stocke les emplacements des equipements

create table Locations (Id integer primary key not null auto_increment,
Nom varchar(255) not null,
Adresse varchar(255) not null,Description varchar(255) );

-- Afficher les tables de la base de donnees

show tables;

+------------------------------------+
| Tables_in_gestions_equipements_iot |
+------------------------------------+
| Locations                          |
+------------------------------------+

-- Afficher la structure de la table Locations

desc Locations;

+-------------+--------------+------+-----+---------+----------------+
| Field       | Type         | Null | Key | Default | Extra          |
+-------------+--------------+------+-----+---------+----------------+
| Id          | int          | NO   | PRI | NULL    | auto_increment |
| Nom         | varchar(255) | NO   |     | NULL    |                |
| Adresse     | varchar(255) | NO   |     | NULL    |                |
| Description | varchar(255) | YES  |     | NULL    |                |
+-------------+--------------+------+-----+---------+----------------+

-- Creer la table DEVICES qui stocke les equipements IoT

create table Devices (Id integer primary key not null auto_increment,Nom varchar(255) not null,
Numero_serie varchar(255) unique not null, Etat varchar(50) not null,Id_Locations integer not null ,
-- Definir une cle etrangere vers la table Locations
constraint fk_locations foreign key (Id_Locations) references Locations (Id));

-- Afficher la structure de la table Devices

desc Devices;

+--------------+--------------+------+-----+---------+----------------+
| Field        | Type         | Null | Key | Default | Extra          |
+--------------+--------------+------+-----+---------+----------------+
| Id           | int          | NO   | PRI | NULL    | auto_increment |
| Nom          | varchar(255) | NO   |     | NULL    |                |
| Numero_serie | varchar(255) | NO   | UNI | NULL    |                |
| Etat         | varchar(50)  | NO   |     | NULL    |                |
| Id_Locations | int          | NO   | MUL | NULL    |                |
+--------------+--------------+------+-----+---------+----------------+

-- Ajouter une contrainte CHECK pour limiter les etats possibles

alter table Devices add constraint chk_etat check (Etat in('En ligne','Hors ligne','En maintenance'));

-- Creer la table Sensors qui stocke les capteurs associes aux equipements

create table Sensors (Id int primary key not null auto_increment ,Nom varchar(255) not null,Type varchar(50) not null,
Unite_mesure varchar(20) not null,Id_Devices int not null,
-- Definir une cle etrangere vers la table Devices
constraint fk_Devices foreign key (Id_Devices) references Devices (Id));

-- Afficher la structure de la table Sensors

desc Sensors;

+--------------+--------------+------+-----+---------+----------------+
| Field        | Type         | Null | Key | Default | Extra          |
+--------------+--------------+------+-----+---------+----------------+
| Id           | int          | NO   | PRI | NULL    | auto_increment |
| Nom          | varchar(255) | NO   |     | NULL    |                |
| Type         | varchar(50)  | NO   |     | NULL    |                |
| Unite_mesure | varchar(20)  | NO   |     | NULL    |                |
| Id_Devices   | int          | NO   | MUL | NULL    |                |
+--------------+--------------+------+-----+---------+----------------+

-- Creer la table MEASUREMENTS qui stocke les mesures effectuees par les capteurs

create table Measurements (Id int primary key not null auto_increment,Valeur_Mesuree decimal not null,
Date_Mesure datetime not null,Id_Sensors int not null,
-- Definir une cle etrangere vers la table Sensors
constraint fk_sensors foreign key (Id_Sensors) references Sensors (Id));

-- Afficher la structure de la table Measurements

desc Measurements;

+----------------+---------------+------+-----+---------+----------------+
| Field          | Type          | Null | Key | Default | Extra          |
+----------------+---------------+------+-----+---------+----------------+
| Id             | int           | NO   | PRI | NULL    | auto_increment |
| Valeur_Mesuree | decimal(10,0) | NO   |     | NULL    |                |
| Date_Mesure    | datetime      | NO   |     | NULL    |                |
| Id_Sensors     | int           | NO   | MUL | NULL    |                |
+----------------+---------------+------+-----+---------+----------------+

-- Creer la table qui stocke les groupes d'equipements

create table gestions_equipements_iot.Groups( Id INT PRIMARY KEY AUTO_INCREMENT, Nom VARCHAR(255));

-- Afficher la structure de la table Groups
-- Le nom "GROUPS" est un mot reserve en SQL.
-- Pour l'utiliser comme nom de table, il faut l'entourer de backticks (`).

describe Groups; --

describe gestions_equipements_iot.Groups;
+-------------+--------------+------+-----+---------+----------------+
| Field       | Type         | Null | Key | Default | Extra          |
+-------------+--------------+------+-----+---------+----------------+
| Id          | int          | NO   | PRI | NULL    | auto_increment |
| Nom         | varchar(255) | YES  |     | NULL    |                |
| Description | varchar(255) | YES  |     | NULL    |                |
+-------------+--------------+------+-----+---------+----------------+

-- Modifier la colonne Nom pour interdire les valeurs NULL

alter table  gestions_equipements_iot.Groups modify column Nom varchar(255) not null;

-- Verifier la modification de la colonne Nom

describe gestions_equipements_iot.Groups;

+-------------+--------------+------+-----+---------+----------------+
| Field       | Type         | Null | Key | Default | Extra          |
+-------------+--------------+------+-----+---------+----------------+
| Id          | int          | NO   | PRI | NULL    | auto_increment |
| Nom         | varchar(255) | NO   |     | NULL    |                |
| Description | varchar(255) | YES  |     | NULL    |                |
+-------------+--------------+------+-----+---------+----------------+

-- Creer une table d'association entre Devices et Groups
-- Cette table permet de gerer une relation Many-to-Many (N,N)

create table DEVICE_GROUP (Id_devices int not null,Id_Groups int not null ,
-- Definir une cle etrangere vers Devices
constraint fk_Devices_groups foreign key (Id_devices) references Devices (Id),
-- Definir une cle etrangere vers Groups
constraint fk_Groups_device foreign key (Id_Groups) references gestions_equipements_iot.Groups (Id),
-- Definir une cle primaire composee des deux identifiants
-- Elle empeche les associations en double
constraint pk_device_group primary key (Id_devices,Id_Groups));

-- Afficher la structure de la table DEVICE_GROUP

describe DEVICE_GROUP;

+------------+------+------+-----+---------+-------+
| Field      | Type | Null | Key | Default | Extra |
+------------+------+------+-----+---------+-------+
| Id_devices | int  | NO   | PRI | NULL    |       |
| Id_Groups  | int  | NO   | PRI | NULL    |       |
+------------+------+------+-----+---------+-------+

-- Modifier le type de Valeur_Mesuree pour accepter deux chiffres apres la virgule

alter table Measurements modify column Valeur_Mesuree decimal(10,2) not null;

-- Verifier la structure de la table Measurements

describe Measurements;

+----------------+---------------+------+-----+---------+----------------+
| Field          | Type          | Null | Key | Default | Extra          |
+----------------+---------------+------+-----+---------+----------------+
| Id             | int           | NO   | PRI | NULL    | auto_increment |
| Valeur_Mesuree | decimal(10,2) | NO   |     | NULL    |                |
| Date_Mesure    | datetime      | NO   |     | NULL    |                |
| Id_Sensors     | int           | NO   | MUL | NULL    |                |
+----------------+---------------+------+-----+---------+----------------+

-- modifier le nom de tableau Groups

alter table gestions_equipements_iot.Groups rename AllGroup;

-- Verifier le nom de la table Groups as AllGroup

show tables;

+------------------------------------+
| Tables_in_gestions_equipements_iot |
+------------------------------------+
| AllGroup                           |
| DEVICE_GROUP                       |
| Devices                            |
| Locations                          |
| Measurements                       |
| Sensors                            |
+------------------------------------+

