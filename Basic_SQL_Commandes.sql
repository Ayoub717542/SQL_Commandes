CREATE DATABASE aerienne;
USE aerienne;
CREATE TABLE Avion 
(
  Avion_id INT  primary KEY ,
  Avion_Nom VARCHAR (255),
  Avion_Capacite int ,
  Avion_Localite VARCHAR(255)
);
CREATE TABLE Pilote
(
Pilote_ID INT PRIMARY KEY,
Pilote_Nom VARCHAR (255),
Pilote_Adresse VARCHAR (255)
);

CREATE TABLE Vol
(
Vol_ID int PRIMARY KEY ,
Pilote_ID INT ,
Avion_ID INT ,
Ville_Depart VARCHAR (255),
Ville_Arrive VARCHAR (255),
Heur_Depart VARCHAR (255),
Heur_Arrive VARCHAR (255),
FOREIGN KEY (Pilote_ID) REFERENCES Pilote(Pilote_ID),
FOREIGN KEY (Avion_ID) REFERENCES Avion(Avion_ID)
);

INSERT INTO Avion values 
(100,"A350",300,"RABAT"),
(101,"B737",250,"CASA"),
(102,"B757",150,"RABAT"),
(103,"A380",150,"MARRAKECH");
INSERT INTO Pilote values 
(1,"Amine","RABAT"),
(2,"Hamza","CASA"),
(3,"Karima","Beni mellal"),
(4,"Hossame","MARRAKECH");
INSERT INTO vol values 
(1,1,102,"MARRAKECH","CASA","08:30 pm","9:00 pm"),
(2,1,100,"Beni mellal","Tanger","08:30 pm","10:00 pm"),
(3,3,101,"MARRAKECH","FES","10:30 am","12:00 pm"),
(4,4,103,"FES","CASA","08:30 pm","10:00 pm");


SELECT * FROM Avion;
SELECT Avion_Nom FROM Avion 
order by Avion_Nom ASC;
SELECT DISTINCT  Avion_Nom , Avion_Capacite
FROM Avion 
;
SELECT DISTINCT Avion_Localite FROM 
Avion;

SELECT * FROM 
Avion
WHERE Avion_Localite =  "CASA" OR "RABAT";

UPDATE Avion 
SET Avion_Capacite = 220
WHERE Avion_id = 101;

DELETE  FROM Avion
WHERE Avion_Capacite <=220;

SELECT
max(Avion_Capacite),
min(Avion_Capacite),
avg(Avion_Capacite)
FROM Avion;

select Avion_id , Avion_Nom , Avion_Capacite
From Avion
where Avion_Capacite = (SELECT min(Avion_Capacite) FROM Avion);

select Avion_id , Avion_Nom , Avion_Capacite
From Avion
where Avion_Capacite > (SELECT avg(Avion_Capacite) FROM Avion);

SELECT Pilote_Nom , Pilote_Adresse 
FROM Pilote
inner join vol 
ON Pilote.Pilote_id = vol.Pilote_ID
WHERE vol.Avion_id in (101 , 103);

SELECT Pilote.Pilote_Nom
FROM Pilote
left JOIN vol
ON Pilote.Pilote_id = vol.Pilote_ID
WHERE vol.Pilote_id is null;

SELECT Pilote.Pilote_Nom
from Pilote
inner join vol
on Pilote.Pilote_id = vol.Pilote_id
inner join Avion
on Avion.Avion_id = vol.Avion_id
where Avion.Avion_Nom = "A380";





