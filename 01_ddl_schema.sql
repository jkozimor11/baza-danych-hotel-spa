CREATE TABLE Adres (
    ID_adresu                INTEGER        NOT NULL,
    Ulica                    VARCHAR2(50 CHAR),
    Nr_budynku               VARCHAR2(10 CHAR),
    Nr_lokalu                VARCHAR2(10 CHAR),
    Miejscowosc_kod_pocztowy VARCHAR2(10 CHAR) NOT NULL,
    CONSTRAINT Adres_PK PRIMARY KEY (ID_adresu)
);

CREATE TABLE Danie (
    ID_dania           INTEGER        NOT NULL,
    Nazwa              VARCHAR2(40 CHAR),
    Opis               VARCHAR2(100 CHAR),
    Cena               NUMBER(10,2),
    Status_dostepnosci VARCHAR2(50 CHAR),
    CONSTRAINT Danie_PK PRIMARY KEY (ID_dania)
);

CREATE TABLE Dostawca (
    ID_dostawcy                INTEGER        NOT NULL,
    Nazwa_firmy                VARCHAR2(50 CHAR),
    NIP                        VARCHAR2(20 CHAR),
    Telefon                    VARCHAR2(20 CHAR),
    Email                      VARCHAR2(100 CHAR),
    Imie_osoby_kontaktowej     VARCHAR2(50 CHAR),
    Nazwisko_osoby_kontaktowej VARCHAR2(50 CHAR),
    Kategoria_dostawy          VARCHAR2(50 CHAR),
    Termin_platnosci           DATE,
    Adres_ID_adresu            INTEGER        NOT NULL,
    CONSTRAINT Dostawca_PK PRIMARY KEY (ID_dostawcy)
);

CREATE TABLE Hotel (
    ID_hotelu       INTEGER        NOT NULL,
    Nazwa_hotelu    VARCHAR2(50 CHAR),
    Nr_telefonu     VARCHAR2(20 CHAR),
    Adres_ID_adresu INTEGER        NOT NULL,
    CONSTRAINT Hotel_PK PRIMARY KEY (ID_hotelu)
);

CREATE TABLE Inwentaryzacja (
    ID_inwentaryzacji   INTEGER NOT NULL,
    Data_inwentaryzacji DATE,
    Magazyn_ID_magazynu INTEGER NOT NULL,
    CONSTRAINT Inwentaryzacja_PK PRIMARY KEY (ID_inwentaryzacji)
);

CREATE TABLE Klient (
    ID_klienta      INTEGER        NOT NULL,
    Imie            VARCHAR2(45 CHAR),
    Nazwisko        VARCHAR2(50 CHAR),
    Telefon         VARCHAR2(20 CHAR),
    Email           VARCHAR2(50 CHAR),
    NIP             VARCHAR2(25 CHAR),
    Adres_ID_adresu INTEGER        NOT NULL,
    CONSTRAINT Klient_PK PRIMARY KEY (ID_klienta)
);

CREATE TABLE Magazyn (
    ID_magazynu    INTEGER        NOT NULL,
    Nazwa_magazynu VARCHAR2(25 CHAR),
    Lokalizacja    VARCHAR2(50 CHAR),
    CONSTRAINT Magazyn_PK PRIMARY KEY (ID_magazynu)
);

CREATE TABLE Menu (
    ID_menu   INTEGER        NOT NULL,
    Kategoria VARCHAR2(50 CHAR),
    Oferta    VARCHAR2(50 CHAR),
    CONSTRAINT Menu_PK PRIMARY KEY (ID_menu)
);

CREATE TABLE Menu_dania (
    Danie_ID_dania INTEGER NOT NULL,
    Menu_ID_menu   INTEGER NOT NULL,
    CONSTRAINT Menu_dania_PK PRIMARY KEY (Danie_ID_dania, Menu_ID_menu)
);

CREATE TABLE Miejscowosc (
    Kod_pocztowy VARCHAR2(10 CHAR) NOT NULL,
    Miasto       VARCHAR2(50 CHAR),
    CONSTRAINT Miejscowosc_PK PRIMARY KEY (Kod_pocztowy)
);

CREATE TABLE Personel (
    ID_pracownika            INTEGER        NOT NULL,
    Imie                     VARCHAR2(50 CHAR),
    Nazwisko                 VARCHAR2(50 CHAR),
    Nr_telefonu              VARCHAR2(20 CHAR),
    Stanowisko_ID_stanowiska INTEGER        NOT NULL,
    CONSTRAINT Personel_PK PRIMARY KEY (ID_pracownika)
);

CREATE TABLE Platnosc (
    ID_platnosci                INTEGER        NOT NULL,
    Kwota_platnosci             NUMBER(10,2),
    Metoda_platnosci            VARCHAR2(50 CHAR),
    Data_transakcji             DATE,
    Status_transakcji           VARCHAR2(50 CHAR),
    Rachunek_glowny_Nr_rachunku INTEGER        NOT NULL,
    CONSTRAINT Platnosc_PK PRIMARY KEY (ID_platnosci)
);

CREATE TABLE Pobyt (
    ID_pobytu                   INTEGER NOT NULL,
    Faktyczna_data_zameldowania DATE,
    Faktyczna_data_wymeldowania DATE,
    Nr_rezerwacji_hotelowej     INTEGER NOT NULL,
    CONSTRAINT Pobyt_PK PRIMARY KEY (ID_pobytu)
);

CREATE TABLE Pokoj (
    Nr_pokoju          INTEGER        NOT NULL,
    Pietro             INTEGER,
    Status             VARCHAR2(50 CHAR),
    Hotel_ID_hotelu    INTEGER        NOT NULL,
    Typ_pokoju_ID_typu INTEGER        NOT NULL,
    CONSTRAINT Pokoj_PK PRIMARY KEY (Nr_pokoju)
);

CREATE TABLE Pozycja_rachunku (
    ID_pozycji_rachunku         INTEGER        NOT NULL,
    Typ_uslugi                  VARCHAR2(50 CHAR),
    Opis_kosztu                 VARCHAR2(50 CHAR),
    Data_naliczenia             DATE,
    Rachunek_glowny_Nr_rachunku INTEGER        NOT NULL,
    Kwota                       NUMBER(10,2),
    CONSTRAINT Pozycja_rachunku_PK PRIMARY KEY (ID_pozycji_rachunku)
);

CREATE TABLE Pozycja_receptury (
    ID_pozycji_receptury     INTEGER       NOT NULL,
    Wymagana_ilosc_skladnika NUMBER(10,3),
    Receptura_ID_receptury   INTEGER       NOT NULL,
    Towar_ID_towaru          INTEGER       NOT NULL,
    CONSTRAINT Pozycja_receptury_PK PRIMARY KEY (ID_pozycji_receptury)
);

CREATE TABLE Pozycja_zamowienia (
    ID_pozycji_zamowienia    INTEGER       NOT NULL,
    Ilosc                    INTEGER,
    Cena                     NUMBER(10,2),
    Uwagi                    VARCHAR2(50 CHAR),
    Zamowienie_Nr_zamowienia INTEGER       NOT NULL,
    Danie_ID_dania           INTEGER       NOT NULL,
    CONSTRAINT Pozycja_zamowienia_PK PRIMARY KEY (ID_pozycji_zamowienia)
);

CREATE TABLE Pozycja_zamowienia_dostawcy (
    ID_pozycji_zamowienia INTEGER       NOT NULL,
    Zamawiana_ilosc       NUMBER(10,3),
    Cena_jednostkowa      NUMBER(10,2),
    ID_zamowienia_zakupu  INTEGER       NOT NULL,
    Towar_ID_towaru       INTEGER       NOT NULL,
    CONSTRAINT Poz_zam_dost_PK PRIMARY KEY (ID_pozycji_zamowienia)
);

CREATE TABLE Przeplyw_magazynowy (
    Nr_przeplywu             INTEGER        NOT NULL,
    Typ_operacji             VARCHAR2(80 CHAR),
    Data_operacji            DATE,
    Ilosc_towaru_w_ruchu     NUMBER(10,3),
    Opis                     VARCHAR2(80 CHAR),
    Stan_magazynowy_ID_stanu INTEGER        NOT NULL,
    CONSTRAINT Przeplyw_magazynowy_PK PRIMARY KEY (Nr_przeplywu)
);

CREATE TABLE Rachunek_glowny (
    Nr_rachunku     INTEGER        NOT NULL,
    Status_rachunku VARCHAR2(50 CHAR),
    Data_utworzenia DATE,
    Pobyt_ID_pobytu INTEGER,
    CONSTRAINT Rachunek_glowny_PK PRIMARY KEY (Nr_rachunku)
);

CREATE TABLE Receptura (
    ID_receptury       INTEGER        NOT NULL,
    Nazwa_receptury    VARCHAR2(50 CHAR),
    Opis_przygotowania VARCHAR2(50 CHAR),
    Danie_ID_dania     INTEGER        NOT NULL,
    CONSTRAINT Receptura_PK PRIMARY KEY (ID_receptury)
);

CREATE TABLE Rezerwacja_hotelowa (
    Nr_rezerwacji_hotelowej    INTEGER        NOT NULL,
    Data_utworzenia_rezerwacji DATE,
    Data_zameldowania          DATE,
    Data_wymeldowania          DATE,
    Status_rezerwacji          VARCHAR2(50 CHAR),
    Klient_ID_klienta          INTEGER        NOT NULL,
    Pokoj_Nr_pokoju            INTEGER        NOT NULL,
    CONSTRAINT Rezerwacja_hotelowa_PK PRIMARY KEY (Nr_rezerwacji_hotelowej)
);

CREATE TABLE Rezerwacja_SPA (
    Numer_rezerwacji            INTEGER        NOT NULL,
    Planowana_data              DATE,
    Status_rezerwacji           VARCHAR2(50 CHAR),
    Rachunek_glowny_Nr_rachunku INTEGER        NOT NULL,
    Zabieg_SPA_ID_zabiegu       INTEGER        NOT NULL,
    CONSTRAINT Rezerwacja_SPA_PK PRIMARY KEY (Numer_rezerwacji)
);

CREATE TABLE Stan_magazynowy (
    ID_stanu            INTEGER       NOT NULL,
    Minimalny_stan      NUMBER(10,3),
    Aktualny_stan       NUMBER(10,3),
    Towar_ID_towaru     INTEGER       NOT NULL,
    Magazyn_ID_magazynu INTEGER       NOT NULL,
    CONSTRAINT Stan_magazynowy_PK PRIMARY KEY (ID_stanu)
);

CREATE TABLE Stanowisko (
    ID_stanowiska    INTEGER        NOT NULL,
    Nazwa_stanowiska VARCHAR2(50 CHAR),
    CONSTRAINT Stanowisko_PK PRIMARY KEY (ID_stanowiska)
);

CREATE TABLE Stanowisko_uprawnienie (
    Stanowisko_ID_stanowiska   INTEGER NOT NULL,
    Uprawnienie_ID_uprawnienia INTEGER NOT NULL,
    CONSTRAINT Stanowisko_uprawn_PK PRIMARY KEY (Stanowisko_ID_stanowiska, Uprawnienie_ID_uprawnienia)
);

CREATE TABLE Stolik (
    Nr_stolika    INTEGER        NOT NULL,
    Liczba_miejsc INTEGER,
    Status        VARCHAR2(50 CHAR),
    CONSTRAINT Stolik_PK PRIMARY KEY (Nr_stolika)
);

CREATE TABLE Towar (
    ID_towaru     INTEGER        NOT NULL,
    Kod_skladnika VARCHAR2(20 CHAR),
    Nazwa_towaru  VARCHAR2(50 CHAR),
    Jednostka     VARCHAR2(20 CHAR),
    CONSTRAINT Towar_PK PRIMARY KEY (ID_towaru),
    CONSTRAINT Towar_Kod_UN UNIQUE (Kod_skladnika)
);

CREATE TABLE Typ_pokoju (
    ID_typu                INTEGER        NOT NULL,
    Typ                    VARCHAR2(50 CHAR),
    Opis                   VARCHAR2(70 CHAR),
    Cena                   NUMBER(10,2),
    Maksymalna_liczba_osob INTEGER,
    CONSTRAINT Typ_pokoju_PK PRIMARY KEY (ID_typu)
);

CREATE TABLE Uprawnienie (
    ID_uprawnienia    INTEGER         NOT NULL,
    Nazwa_uprawnienia VARCHAR2(50 CHAR),
    Opis              VARCHAR2(100 CHAR),
    CONSTRAINT Uprawnienie_PK PRIMARY KEY (ID_uprawnienia)
);

CREATE TABLE Usterki (
    ID_usterki             INTEGER        NOT NULL,
    Opis                   VARCHAR2(50 CHAR),
    Lokalizacja            VARCHAR2(50 CHAR),
    Data_zgloszenia        DATE,
    Priorytet              VARCHAR2(30 CHAR),
    Status_naprawy         VARCHAR2(50 CHAR),
    Pokoj_Nr_pokoju        INTEGER,
    Personel_ID_pracownika INTEGER,
    CONSTRAINT Usterki_PK PRIMARY KEY (ID_usterki)
);

CREATE TABLE Wyposazenie (
    ID_wyposazenia   INTEGER        NOT NULL,
    Nazwa            VARCHAR2(50 CHAR),
    Numer_seryjny    INTEGER,
    Data_zakupu      DATE,
    Status_techniczny VARCHAR2(50 CHAR),
    Pokoj_Nr_pokoju  INTEGER,
    CONSTRAINT Wyposazenie_PK PRIMARY KEY (ID_wyposazenia)
);

CREATE TABLE Zabieg_SPA (
    ID_zabiegu    INTEGER        NOT NULL,
    Nazwa_zabiegu VARCHAR2(50 CHAR),
    Opis          VARCHAR2(60 CHAR),
    Czas_trwania  INTEGER,
    Cena          NUMBER(10,2),
    CONSTRAINT Zabieg_SPA_PK PRIMARY KEY (ID_zabiegu)
);

CREATE TABLE Zamowienie (
    Nr_zamowienia               INTEGER        NOT NULL,
    Data_zlozenia_zamowienia    DATE,
    Status_zamowienia           VARCHAR2(50 CHAR),
    Typ_zamowienia              VARCHAR2(50 CHAR),
    Rachunek_glowny_Nr_rachunku INTEGER,
    Stolik_Nr_stolika           INTEGER,
    CONSTRAINT Zamowienie_PK PRIMARY KEY (Nr_zamowienia)
);

CREATE TABLE Zamowienie_zakupu (
    ID_zamowienia_zakupu     INTEGER        NOT NULL,
    Data_zlozenia_zamowienia DATE,
    Planowana_data_dostawy   DATE,
    Status_zamowienia        VARCHAR2(50 CHAR),
    Uwagi                    VARCHAR2(50 CHAR),
    Dostawca_ID_dostawcy     INTEGER        NOT NULL,
    CONSTRAINT Zamowienie_zakupu_PK PRIMARY KEY (ID_zamowienia_zakupu)
);

ALTER TABLE Adres
    ADD CONSTRAINT Adres_Miejscowosc_FK FOREIGN KEY (Miejscowosc_kod_pocztowy)
    REFERENCES Miejscowosc (Kod_pocztowy);

ALTER TABLE Dostawca
    ADD CONSTRAINT Dostawca_Adres_FK FOREIGN KEY (Adres_ID_adresu)
    REFERENCES Adres (ID_adresu);

ALTER TABLE Hotel
    ADD CONSTRAINT Hotel_Adres_FK FOREIGN KEY (Adres_ID_adresu)
    REFERENCES Adres (ID_adresu);

ALTER TABLE Inwentaryzacja
    ADD CONSTRAINT Inwentaryzacja_Magazyn_FK FOREIGN KEY (Magazyn_ID_magazynu)
    REFERENCES Magazyn (ID_magazynu);

ALTER TABLE Klient
    ADD CONSTRAINT Klient_Adres_FK FOREIGN KEY (Adres_ID_adresu)
    REFERENCES Adres (ID_adresu);

ALTER TABLE Menu_dania
    ADD CONSTRAINT Menu_dania_Danie_FK FOREIGN KEY (Danie_ID_dania)
    REFERENCES Danie (ID_dania);

ALTER TABLE Menu_dania
    ADD CONSTRAINT Menu_dania_Menu_FK FOREIGN KEY (Menu_ID_menu)
    REFERENCES Menu (ID_menu);

ALTER TABLE Personel
    ADD CONSTRAINT Personel_Stanowisko_FK FOREIGN KEY (Stanowisko_ID_stanowiska)
    REFERENCES Stanowisko (ID_stanowiska);

ALTER TABLE Platnosc
    ADD CONSTRAINT Platnosc_Rachunek_FK FOREIGN KEY (Rachunek_glowny_Nr_rachunku)
    REFERENCES Rachunek_glowny (Nr_rachunku);

ALTER TABLE Pobyt
    ADD CONSTRAINT Pobyt_Rezerwacja_FK FOREIGN KEY (Nr_rezerwacji_hotelowej)
    REFERENCES Rezerwacja_hotelowa (Nr_rezerwacji_hotelowej);

ALTER TABLE Pokoj
    ADD CONSTRAINT Pokoj_Hotel_FK FOREIGN KEY (Hotel_ID_hotelu)
    REFERENCES Hotel (ID_hotelu);

ALTER TABLE Pokoj
    ADD CONSTRAINT Pokoj_Typ_pokoju_FK FOREIGN KEY (Typ_pokoju_ID_typu)
    REFERENCES Typ_pokoju (ID_typu);

ALTER TABLE Pozycja_rachunku
    ADD CONSTRAINT Poz_rach_Rachunek_FK FOREIGN KEY (Rachunek_glowny_Nr_rachunku)
    REFERENCES Rachunek_glowny (Nr_rachunku);

ALTER TABLE Pozycja_receptury
    ADD CONSTRAINT Poz_rec_Receptura_FK FOREIGN KEY (Receptura_ID_receptury)
    REFERENCES Receptura (ID_receptury);

ALTER TABLE Pozycja_receptury
    ADD CONSTRAINT Poz_rec_Towar_FK FOREIGN KEY (Towar_ID_towaru)
    REFERENCES Towar (ID_towaru);

ALTER TABLE Pozycja_zamowienia
    ADD CONSTRAINT Poz_zam_Danie_FK FOREIGN KEY (Danie_ID_dania)
    REFERENCES Danie (ID_dania);

ALTER TABLE Pozycja_zamowienia
    ADD CONSTRAINT Poz_zam_Zamowienie_FK FOREIGN KEY (Zamowienie_Nr_zamowienia)
    REFERENCES Zamowienie (Nr_zamowienia);

ALTER TABLE Pozycja_zamowienia_dostawcy
    ADD CONSTRAINT Poz_zam_dost_Towar_FK FOREIGN KEY (Towar_ID_towaru)
    REFERENCES Towar (ID_towaru);

ALTER TABLE Pozycja_zamowienia_dostawcy
    ADD CONSTRAINT Poz_zam_dost_Zam_FK FOREIGN KEY (ID_zamowienia_zakupu)
    REFERENCES Zamowienie_zakupu (ID_zamowienia_zakupu);

ALTER TABLE Przeplyw_magazynowy
    ADD CONSTRAINT Przeplyw_Stan_mag_FK FOREIGN KEY (Stan_magazynowy_ID_stanu)
    REFERENCES Stan_magazynowy (ID_stanu);

ALTER TABLE Rachunek_glowny
    ADD CONSTRAINT Rachunek_Pobyt_FK FOREIGN KEY (Pobyt_ID_pobytu)
    REFERENCES Pobyt (ID_pobytu);

ALTER TABLE Receptura
    ADD CONSTRAINT Receptura_Danie_FK FOREIGN KEY (Danie_ID_dania)
    REFERENCES Danie (ID_dania);

ALTER TABLE Rezerwacja_hotelowa
    ADD CONSTRAINT Rez_hotel_Klient_FK FOREIGN KEY (Klient_ID_klienta)
    REFERENCES Klient (ID_klienta);

ALTER TABLE Rezerwacja_hotelowa
    ADD CONSTRAINT Rez_hotel_Pokoj_FK FOREIGN KEY (Pokoj_Nr_pokoju)
    REFERENCES Pokoj (Nr_pokoju);

ALTER TABLE Rezerwacja_SPA
    ADD CONSTRAINT Rez_SPA_Rachunek_FK FOREIGN KEY (Rachunek_glowny_Nr_rachunku)
    REFERENCES Rachunek_glowny (Nr_rachunku);

ALTER TABLE Rezerwacja_SPA
    ADD CONSTRAINT Rez_SPA_Zabieg_FK FOREIGN KEY (Zabieg_SPA_ID_zabiegu)
    REFERENCES Zabieg_SPA (ID_zabiegu);

ALTER TABLE Stan_magazynowy
    ADD CONSTRAINT Stan_mag_Magazyn_FK FOREIGN KEY (Magazyn_ID_magazynu)
    REFERENCES Magazyn (ID_magazynu);

ALTER TABLE Stan_magazynowy
    ADD CONSTRAINT Stan_mag_Towar_FK FOREIGN KEY (Towar_ID_towaru)
    REFERENCES Towar (ID_towaru);

ALTER TABLE Stanowisko_uprawnienie
    ADD CONSTRAINT Stan_uprawn_Stan_FK FOREIGN KEY (Stanowisko_ID_stanowiska)
    REFERENCES Stanowisko (ID_stanowiska);

ALTER TABLE Stanowisko_uprawnienie
    ADD CONSTRAINT Stan_uprawn_Uprawn_FK FOREIGN KEY (Uprawnienie_ID_uprawnienia)
    REFERENCES Uprawnienie (ID_uprawnienia);

ALTER TABLE Usterki
    ADD CONSTRAINT Usterki_Personel_FK FOREIGN KEY (Personel_ID_pracownika)
    REFERENCES Personel (ID_pracownika);

ALTER TABLE Usterki
    ADD CONSTRAINT Usterki_Pokoj_FK FOREIGN KEY (Pokoj_Nr_pokoju)
    REFERENCES Pokoj (Nr_pokoju);

ALTER TABLE Wyposazenie
    ADD CONSTRAINT Wyposazenie_Pokoj_FK FOREIGN KEY (Pokoj_Nr_pokoju)
    REFERENCES Pokoj (Nr_pokoju);

ALTER TABLE Zamowienie
    ADD CONSTRAINT Zamowienie_Rachunek_FK FOREIGN KEY (Rachunek_glowny_Nr_rachunku)
    REFERENCES Rachunek_glowny (Nr_rachunku);

ALTER TABLE Zamowienie
    ADD CONSTRAINT Zamowienie_Stolik_FK FOREIGN KEY (Stolik_Nr_stolika)
    REFERENCES Stolik (Nr_stolika);

ALTER TABLE Zamowienie_zakupu
    ADD CONSTRAINT Zam_zakupu_Dostawca_FK FOREIGN KEY (Dostawca_ID_dostawcy)
    REFERENCES Dostawca (ID_dostawcy);







ALTER TABLE Danie
	ADD CONSTRAINT Danie_Cena_CK CHECK (Cena >= 0);

ALTER TABLE Typ_pokoju
	ADD CONSTRAINT Typ_pokoju_Cena_CK CHECK (Cena >= 0);

ALTER TABLE Zabieg_SPA
	ADD CONSTRAINT Zabieg_SPA_Cena_CK CHECK (Cena >= 0);

ALTER TABLE Platnosc
	ADD CONSTRAINT Platnosc_Kwota_CK CHECK (Kwota_platnosci > 0);

ALTER TABLE Pozycja_rachunku
	ADD CONSTRAINT Poz_rach_Kwota_CK CHECK (Kwota >= 0);

ALTER TABLE Pozycja_zamowienia
	ADD CONSTRAINT Poz_zam_Cena_CK CHECK (Cena >= 0);
	
ALTER TABLE Pozycja_zamowienia_dostawcy
	ADD CONSTRAINT Poz_zam_dost_Cena_CK CHECK (Cena_jednostkowa >= 0);


ALTER TABLE Pozycja_zamowienia 
	ADD CONSTRAINT Poz_zam_Ilosc_CK CHECK (Ilosc > 0);

ALTER TABLE Pozycja_zamowienia_dostawcy
	ADD CONSTRAINT Poz_zam_dost_Ilosc_CK CHECK (Zamawiana_ilosc > 0);

ALTER TABLE Pozycja_receptury
	ADD CONSTRAINT Poz_rec_Ilosc_CK CHECK (Wymagana_ilosc_skladnika > 0);
	
ALTER TABLE	Przeplyw_magazynowy
	ADD CONSTRAINT Przeplyw_Ilosc_CK CHECK (Ilosc_towaru_w_ruchu > 0);

ALTER TABLE Stan_magazynowy
	ADD CONSTRAINT Stan_mag_Min_CK CHECK (Minimalny_stan >= 0);
	
ALTER TABLE Stan_magazynowy
	ADD CONSTRAINT Stan_mag_Akt_CK CHECK (Aktualny_stan >= 0);
	
ALTER TABLE Typ_pokoju
	ADD CONSTRAINT Typ_pokoju_Os_CK CHECK (Maksymalna_liczba_osob > 0 );
	
ALTER TABLE Stolik
	ADD CONSTRAINT Stolik_Miejsce_CK CHECK (Liczba_miejsc > 0);
	
ALTER TABLE Zabieg_SPA
	ADD CONSTRAINT Zabieg_SPA_Czas_CK CHECK (Czas_trwania > 0 ); 
	

ALTER TABLE Rezerwacja_hotelowa
	ADD CONSTRAINT Rez_hotel_Daty_CK CHECK (Data_wymeldowania >= Data_zameldowania);

ALTER TABLE Pobyt
    ADD CONSTRAINT Pobyt_Daty_CK CHECK (
        Faktyczna_data_wymeldowania IS NULL OR Faktyczna_data_wymeldowania >= Faktyczna_data_zameldowania
    );

ALTER TABLE Zamowienie_zakupu
	ADD CONSTRAINT Zam_zakupu_Daty_CK CHECK (Planowana_data_dostawy >= Data_zlozenia_zamowienia);


CREATE INDEX Adres_Miejsc_IX         ON Adres (Miejscowosc_kod_pocztowy);
CREATE INDEX Klient_Nazwisko_IX      ON Klient (Nazwisko);
CREATE INDEX Klient_Adres_IX         ON Klient (Adres_ID_adresu);
CREATE INDEX Dostawca_Adres_IX       ON Dostawca (Adres_ID_adresu);
CREATE INDEX Pokoj_Hotel_IX          ON Pokoj (Hotel_ID_hotelu);
CREATE INDEX Pokoj_Typ_IX            ON Pokoj (Typ_pokoju_ID_typu);
CREATE INDEX Rez_hotel_Klient_IX     ON Rezerwacja_hotelowa (Klient_ID_klienta);
CREATE INDEX Rez_hotel_Pokoj_IX      ON Rezerwacja_hotelowa (Pokoj_Nr_pokoju);
CREATE INDEX Rez_hotel_Daty_IX       ON Rezerwacja_hotelowa (Data_zameldowania, Data_wymeldowania);
CREATE INDEX Pobyt_Rez_IX            ON Pobyt (Nr_rezerwacji_hotelowej);
CREATE INDEX Rachunek_Pobyt_IX       ON Rachunek_glowny (Pobyt_ID_pobytu);
CREATE INDEX Platnosc_Rachunek_IX    ON Platnosc (Rachunek_glowny_Nr_rachunku);
CREATE INDEX Poz_rach_Rachunek_IX    ON Pozycja_rachunku (Rachunek_glowny_Nr_rachunku);
CREATE INDEX Rez_SPA_Rachunek_IX     ON Rezerwacja_SPA (Rachunek_glowny_Nr_rachunku);
CREATE INDEX Rez_SPA_Zabieg_IX       ON Rezerwacja_SPA (Zabieg_SPA_ID_zabiegu);
CREATE INDEX Zamowienie_Rach_IX      ON Zamowienie (Rachunek_glowny_Nr_rachunku);
CREATE INDEX Zamowienie_Stolik_IX    ON Zamowienie (Stolik_Nr_stolika);
CREATE INDEX Poz_zam_Zam_IX          ON Pozycja_zamowienia (Zamowienie_Nr_zamowienia);
CREATE INDEX Poz_zam_Danie_IX        ON Pozycja_zamowienia (Danie_ID_dania);
CREATE INDEX Stan_mag_Towar_IX       ON Stan_magazynowy (Towar_ID_towaru);
CREATE INDEX Stan_mag_Mag_IX         ON Stan_magazynowy (Magazyn_ID_magazynu);
CREATE INDEX Przeplyw_Stan_IX        ON Przeplyw_magazynowy (Stan_magazynowy_ID_stanu);
CREATE INDEX Zam_zakupu_Dost_IX      ON Zamowienie_zakupu (Dostawca_ID_dostawcy);




	
	
	
	
	
	
	
	
	
	
	









