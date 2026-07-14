/*
==============================================================================
Project     : OpenWealth
Database    : OpenWealthDB
Schema      : security
Script      : 003_00_UserStatus.sql
Table       : UserStatus
Author      : Dhaval Patel
Created On  : 2026-07-13
Version     : 1.0.0

Description :
Creates the security.UserStatus reference table.

Business Purpose:
Represents the lifecycle status of an application user.

Dependencies:
- security schema

Executed Before:
- 003_01_User.sql

==============================================================================
*/

CREATE TABLE IF NOT EXISTS security."UserStatus"
(
    "Id" SMALLINT NOT NULL,
    "Code" VARCHAR(50) NOT NULL,
    "Name" VARCHAR(100) NOT NULL,
    "Description" VARCHAR(500),
    "DisplayOrder" SMALLINT NOT NULL DEFAULT 0,
    "IsSystem" BOOLEAN NOT NULL DEFAULT TRUE,

    CONSTRAINT "PK_UserStatus"
        PRIMARY KEY ("Id"),

    CONSTRAINT "UQ_UserStatus_Code"
        UNIQUE ("Code"),

    CONSTRAINT "UQ_UserStatus_Name"
        UNIQUE ("Name")
);


COMMENT ON TABLE security."UserStatus"
IS 'Stores lifecycle statuses for application users.';

COMMENT ON COLUMN security."UserStatus"."Code"
IS 'Unique business code used by the application.';

COMMENT ON COLUMN security."UserStatus"."Name"
IS 'Display name shown in the user interface.';