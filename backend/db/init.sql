CREATE EXTENSION IF NOT EXISTS postgis;

CREATE TABLE providers(
    id serial PRIMARY KEY ,
    name text NOT NULL ,
    phone text NOT NULL ,
    services text ,
    available boolean NOT NULL DEFAULT true ,
    location geography(Point, 4326) NOT NULL
);

CREATE INDEX providers_location_idx ON providers USING GIST(location);


INSERT INTO providers (name, phone, services, available, location)
VALUES
    (
        'Garage Analakely',
        '+261340000001',
        'remorquage,batterie',
        true,
        ST_SetSRID(ST_MakePoint(47.5250, -18.9100), 4326)::geography
    ),
    (
        'Depannage Antsirabe',
        '+261340000002',
        'mecanique,pneu',
        true,
        ST_SetSRID(ST_MakePoint(47.0333, -19.8667), 4326)::geography
    ),
    (
        'Garage Toamasina',
        '+261340000003',
        'remorquage,mecanique',
        true,
        ST_SetSRID(ST_MakePoint(49.4100, -18.1550), 4326)::geography
    ),
    (
        'Depannage Mahajanga',
        '+261340000004',
        'batterie,pneu',
        true,
        ST_SetSRID(ST_MakePoint(46.3167, -15.7167), 4326)::geography
    ),
    (
        'Garage Fianarantsoa',
        '+261340000005',
        'mecanique,remorquage',
        true,
        ST_SetSRID(ST_MakePoint(47.0858, -21.4536), 4326)::geography
    ),
    (
        'Garage Toliara',
        '+261340000006',
        'pneu,batterie',
        true,
        ST_SetSRID(ST_MakePoint(43.6667, -23.3500), 4326)::geography
    ),
    (
        'Depannage Antsiranana',
        '+261340000007',
        'remorquage,mecanique',
        true,
        ST_SetSRID(ST_MakePoint(49.2833, -12.3000), 4326)::geography
    ),
    (
        'Garage Morondava',
        '+261340000008',
        'batterie,remorquage',
        false,
        ST_SetSRID(ST_MakePoint(44.2833, -20.2833), 4326)::geography
    ),
    (
        'Depannage Sambava',
        '+261340000009',
        'mecanique,pneu',
        true,
        ST_SetSRID(ST_MakePoint(50.1667, -14.2667), 4326)::geography
    ),
    (
        'Garage Moramanga',
        '+261340000010',
        'batterie,mecanique',
        true,
        ST_SetSRID(ST_MakePoint(48.2000, -18.9333), 4326)::geography
    );

