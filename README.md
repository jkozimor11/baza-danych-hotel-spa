# Baza danych: Hotel + Restauracja + SPA + Magazyn (3NF)

Projekt implementacyjny relacyjnej bazy danych opracowany na podstawie modelu znormalizowanego do 3NF (`normalizacja_bazy_danych_hotel_v4.xlsx`). Środowisko uruchomieniowe opiera się na kontenerze **Oracle Database XE 21c** w **Dockerze** oraz kliencie **DBeaver**.

## Zawartość repozytorium

- `docker-compose.yml` – konfiguracja kontenera z bazą danych Oracle Database XE 21c
- `01_ddl_schema.sql` – definicja tabel, kluczy (PK/FK), ograniczeń integralności (`NOT NULL`, `UNIQUE`, `CHECK`), indeksów oraz widoków (`VIEW`)
- `02_dml_data.sql` – dane testowe zgodne z arkuszami 3NF
- `03_queries.sql` – zapytania SQL (odpowiadające kwerendom z algebry relacyjnej oraz zapytania agregujące)
- `04_tests_constraints.sql` – scenariusze testowe ograniczeń integralności (przypadki poprawne oraz celowe naruszenia)

## Uruchomienie krok po kroku

1. Sklonuj repozytorium i przejdź do jego katalogu:

```bash
git clone https://github.com/jkozimor11/baza-danych-hotel-spa.git
cd baza-danych-hotel-spa