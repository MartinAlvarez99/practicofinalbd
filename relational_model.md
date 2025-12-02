# Modelo Relacional - Tablas Principales

Información general de los países

## COUNTRY
| Columna | Tipo | Restricciones |
|--------|------|----------------|
| Code | VARCHAR(4) | PRIMARY KEY |
| Name | VARCHAR(50) | NOT NULL, UNIQUE |
| Capital | VARCHAR(50) | |
| Province | VARCHAR(50) | |
| Area | DECIMAL | CHECK (Area ≥ 0) |
| Population | DECIMAL | CHECK (Population ≥ 0) |

Divisiones administrativas de los países

## PROVINCE
| Columna | Tipo | Restricciones |
|--------|------|----------------|
| Name | VARCHAR(50) | Parte de PK |
| Country | VARCHAR(4) | Parte de PK, FK → COUNTRY(Code) |
| Population | DECIMAL | CHECK (Population ≥ 0) |
| Area | DECIMAL | CHECK (Area ≥ 0) |
| Capital | VARCHAR(50) | |
| CapProv | VARCHAR(50) | |

**PK:** (Name, Country)

Información de ciudades y su localización

## CITY
| Columna | Tipo | Restricciones |
|--------|------|----------------|
| Name | VARCHAR(50) | Parte de PK |
| Country | VARCHAR(4) | Parte de PK, FK → COUNTRY(Code) |
| Province | VARCHAR(50) | Parte de PK, FK → PROVINCE(Name) |
| Population | DECIMAL | CHECK (Population ≥ 0) |
| Latitude | DECIMAL | CHECK (-90 ≤ Latitude ≤ 90) |
| Longitude | DECIMAL | CHECK (-180 ≤ Longitude ≤ 180) |
| Elevation | DECIMAL | |

**PK:** (Name, Country, Province)

Datos generales de continentes

## CONTINENT
| Columna | Tipo | Restricciones |
|--------|------|----------------|
| Name | VARCHAR(20) | PRIMARY KEY |
| Area | DECIMAL | |

Organizaciones internacionales

## ORGANIZATION
| Columna | Tipo | Restricciones |
|--------|------|----------------|
| Abbreviation | VARCHAR(12) | PRIMARY KEY |
| Name | VARCHAR(100) | NOT NULL, UNIQUE |
| City | VARCHAR(50) | |
| Country | VARCHAR(4) | FK → COUNTRY(Code) |
| Province | VARCHAR(50) | |
| Established | DATE | |

Información de aeropuertos

## AIRPORT
| Columna | Tipo | Restricciones |
|--------|------|----------------|
| IATACode | VARCHAR(3) | PRIMARY KEY |
| Name | VARCHAR(100) | |
| Country | VARCHAR(4) | FK → COUNTRY(Code) |
| City | VARCHAR(50) | |
| Province | VARCHAR(50) | |
| Island | VARCHAR(50) | |
| Latitude | DECIMAL | CHECK (-90 ≤ Latitude ≤ 90) |
| Longitude | DECIMAL | CHECK (-180 ≤ Longitude ≤ 180) |
| Elevation | DECIMAL | |
| gmtOffset | DECIMAL | |

Idiomas hablados por país

## LANGUAGE
| Columna | Tipo | Restricciones |
|--------|------|----------------|
| Country | VARCHAR(4) | Parte de PK, FK → COUNTRY(Code) |
| Name | VARCHAR(50) | Parte de PK |
| Percentage | DECIMAL | CHECK (0 < Percentage ≤ 100) |

**PK:** (Country, Name)

Composición étnica por país

## ETHNIC_GROUP
| Columna | Tipo | Restricciones |
|--------|------|----------------|
| Country | VARCHAR(4) | Parte de PK, FK → COUNTRY(Code) |
| Name | VARCHAR(50) | Parte de PK |
| Percentage | DECIMAL | CHECK (0 < Percentage ≤ 100) |

**PK:** (Country, Name)

Religiones practicadas por país

## RELIGION
| Columna | Tipo | Restricciones |
|--------|------|----------------|
| Country | VARCHAR(4) | Parte de PK, FK → COUNTRY(Code) |
| Name | VARCHAR(50) | Parte de PK |
| Percentage | DECIMAL | CHECK (0 < Percentage ≤ 100) |

**PK:** (Country, Name)
