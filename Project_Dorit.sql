IF EXISTS (SELECT * FROM sysdatabases WHERE NAME='IR_ICE_DB')
		DROP DATABASE IR_ICE_DB

CREATE DATABASE IR_ICE_DB
USE IR_ICE_DB

DROP TABLE IF EXISTS Currency 
DROP TABLE IF EXISTS Cutoftime 
DROP TABLE IF EXISTS Tenor 
DROP TABLE IF EXISTS Providers 
DROP TABLE IF EXISTS Swaps

CREATE TABLE Currency 
			(Currencyid  INT CONSTRAINT cur_id_pk PRIMARY KEY NOT NULL, 
			Currencyshort VARCHAR (3) NOT NULL,
			Currencyfull VARCHAR (50),
			Currencystate VARCHAR (25),
			Indexname VARCHAR (100)
			)

CREATE TABLE Cutoftime 
				(Cutoftimeid  INT CONSTRAINT cut_id_pk PRIMARY KEY NOT NULL, 
				Cutoftime TIME NOT NULL,
				Descriprion VARCHAR (100) NOT NULL CONSTRAINT cut_ds_ck CHECK (Descriprion LIKE '%AM%' OR Descriprion LIKE '%PM%') ,
				Shortcut NVARCHAR (100) NOT NULL CONSTRAINT cut_sc_ck CHECK (Shortcut LIKE '%Lon%')
				)

CREATE TABLE Tenor 
				(Tenorid  INT CONSTRAINT tn_id_pk PRIMARY KEY NOT NULL, 
				Tenorshort VARCHAR (7) NOT NULL,
				Tenorfullname VARCHAR (10)
				)

CREATE TABLE Providers 
				(Providerid  INT CONSTRAINT pr_id_pk PRIMARY KEY NOT NULL, 
				Providername VARCHAR (50) NOT NULL,
				Mainprovider INT DEFAULT 0
				)

CREATE TABLE Swaps 
				(tradetade INT NOT NULL, 
				Providerid INT NOT NULL,
				Currencyid INT NOT NULL,
				Tenorid  INT NOT NULL,
				Cutoftimeid INT NOT NULL,
				BID FLOAT,
				ASK FLOAT,
				CONSTRAINT sw_all_pk PRIMARY KEY (Tradetade,Providerid,Currencyid,Tenorid,Cutoftimeid)
				)
	


INSERT INTO Currency
	VALUES (1,'usd','U.S Dollar','United States','LIBOR'),
			(3,'ils','Israeli shekel','Israel','TELBOR'),
			(7,'eur','Euro','European Euro','EURIBOR')

INSERT INTO Cutoftime
	VALUES (18,'22:00:00.000','10:00 PM','London 10PM'),
			(0,'23:45:00.000','11:45 PM','London 11:45 PM'),
			(22,'07:00:00.000','7:00 AM','London 7AM')


INSERT INTO Tenor
	VALUES (22,'2M','2 Months'),
			(23,'3M','3 Months'),
			(41,'1Y','1 Year')

INSERT INTO Providers ( providerid ,providername)
	VALUES (80,'SD-IR'),
			(93,'Reuters_SDDP')
INSERT INTO Providers
	VALUES	(95,'ICAP_SDDP',10)

INSERT INTO Swaps
		VALUES (20200325,80,1,22,0,0.8067,0.8567),
				(20200325,80,1,22,8,0.8058,0.8558),
				(20200325,80,1,22,18,0.8095,0.8595),
				(20200325,95,1,22,0,0.805,0.855),
				(20200325,95,1,22,8,0.804,0.854),
				(20200325,95,1,22,18,0.807,0.857),
				(20200325,80,1,23,0,0.6922,0.7422),
				(20200325,80,1,23,8,0.6981,0.7481),
				(20200325,80,1,23,18,0.6985,0.7485),
				(20200325,80,7,22,0,-0.4767,-0.4267),
				(20200325,80,7,22,8,-0.4791,-0.4291),
				(20200325,80,7,22,18,-0.4767,-0.4267),
				(20200325,95,7,22,0,-0.478,-0.428),
				(20200325,95,7,22,8,-0.479,-0.429),
				(20200325,95,7,22,18,-0.478,-0.428),
				(20200325,80,7,23,0,-0.4763,-0.4263),
				(20200325,80,7,23,8,-0.4783,-0.4283),
				(20200325,80,7,23,18,-0.4763,-0.4263),
				(20200325,80,3,41,0,0.165,0.235),
				(20200325,80,3,41,8,0.165,0.235),
				(20200325,80,3,41,18,0.165,0.235),
				(20200325,93,3,41,0,0.15,0.25),
				(20200325,93,3,41,8,0.15,0.25),
				(20200325,93,3,41,18,0.15,0.25),
				(20200325,95,3,41,0,0.18,0.22),
				(20200325,95,3,41,8,0.18,0.22),
				(20200325,95,3,41,18,0.18,0.22)


USE MASTER










 













