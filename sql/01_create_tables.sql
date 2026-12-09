-- Run in the dubai_real_estate database before importing the CSV files.
-- An existing table causes the transaction to stop without changing it.
BEGIN;

CREATE SCHEMA IF NOT EXISTS dld;

-- lands-2026-11-22.csv
CREATE TABLE dld.lands (
    land_type_en text,
    prop_sub_type_en text,
    actual_area numeric,
    is_offplan_en text,
    pre_registration_number text,
    is_free_hold_en text,
    dm_zip_code text,
    master_project_en text,
    project_number text,
    project_en text,
    area_en text,
    zone_en text
);

-- projects-2026-11-22.csv
CREATE TABLE dld.projects (
    project_number text,
    project_en text,
    developer_number text,
    developer_en text,
    start_date timestamp without time zone,
    end_date timestamp without time zone,
    adoption_date timestamp without time zone,
    prj_type_en text,
    project_value numeric,
    escrow_account_number text,
    project_status text,
    percent_completed numeric,
    inspection_date timestamp without time zone,
    completion_date timestamp without time zone,
    description_en text,
    area_en text,
    zone_en text,
    cnt_land integer,
    cnt_building integer,
    cnt_villa integer,
    cnt_unit integer,
    master_project_en text
);

-- rents-2026-01-03.csv
CREATE TABLE dld.rents_q1 (
    registration_date timestamp without time zone,
    start_date timestamp without time zone,
    end_date timestamp without time zone,
    version_en text,
    area_en text,
    contract_amount numeric,
    annual_amount numeric,
    is_free_hold_en text,
    actual_area numeric,
    prop_type_en text,
    prop_sub_type_en text,
    rooms text,
    usage_en text,
    nearest_metro_en text,
    nearest_mall_en text,
    nearest_landmark_en text,
    parking text,
    total_properties integer,
    master_project_en text,
    project_en text
);

-- rents-2026-04-06.csv
CREATE TABLE dld.rents_q2 (LIKE dld.rents_q1);

-- rents-2026-07-09.csv
CREATE TABLE dld.rents_q3 (LIKE dld.rents_q1);

-- transactions-2026-11-22.csv
CREATE TABLE dld.transactions (
    transaction_number text,
    instance_date timestamp without time zone,
    group_en text,
    procedure_en text,
    is_offplan_en text,
    is_free_hold_en text,
    usage_en text,
    area_en text,
    prop_type_en text,
    prop_sb_type_en text,
    trans_value numeric,
    procedure_area numeric,
    actual_area numeric,
    rooms_en text,
    parking text,
    nearest_metro_en text,
    nearest_mall_en text,
    nearest_landmark_en text,
    total_buyer integer,
    total_seller integer,
    master_project_en text,
    project_en text
);

-- valuations-2026-11-22.csv
CREATE TABLE dld.valuations (
    property_total_value numeric,
    area_en text,
    actual_area numeric,
    procedure_year integer,
    procedure_number text,
    instance_date timestamp without time zone,
    actual_worth numeric,
    procedure_area numeric,
    property_type_en text,
    prop_sub_type_en text
);

COMMIT;
