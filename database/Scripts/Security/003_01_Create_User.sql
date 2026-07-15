/*
==============================================================================
Project      : OpenWealth
Database     : OpenWealthDB
Schema       : security
Script Name  : 003_01_Create_User.sql
Author       : Dhaval Patel
Created On   : 2026-07-14
Version      : 1.0.0

Description  :
Creates the application user table.

Dependencies :
    - 002_Create_Schemas.sql
    - 003_00_Create_UserStatus.sql

Revision History
------------------------------------------------------------------------------
Version     Date         Author          Description
------------------------------------------------------------------------------
1.0.0       2026-07-14   Dhaval Patel    Initial Version
==============================================================================
*/

BEGIN;

-- ============================================================================
-- Create Table
-- ============================================================================

CREATE TABLE security.user
(
    id                              UUID                        NOT NULL,

    user_status_id                  SMALLINT                    NOT NULL,

    first_name                      VARCHAR(100)                NOT NULL,

    last_name                       VARCHAR(100)                NOT NULL,

    display_name                    VARCHAR(200)                NOT NULL,

    email                           VARCHAR(320)                NOT NULL,

    mobile_number                   VARCHAR(20),

    mobile_number_normalized        VARCHAR(20),

    password_hash                   TEXT                        NOT NULL,

    is_email_verified               BOOLEAN                     NOT NULL DEFAULT FALSE,

    email_verified_on               TIMESTAMPTZ,

    password_changed_on             TIMESTAMPTZ,

    last_login_on                   TIMESTAMPTZ,

    created_on                      TIMESTAMPTZ                 NOT NULL DEFAULT CURRENT_TIMESTAMP,

    created_by_user_id              UUID,

    modified_on                     TIMESTAMPTZ,

    modified_by_user_id             UUID,

    is_deleted                      BOOLEAN                     NOT NULL DEFAULT FALSE,

    deleted_on                      TIMESTAMPTZ,

    deleted_by_user_id              UUID
);

-- ============================================================================
-- Constraints
-- ============================================================================

ALTER TABLE security.user
ADD CONSTRAINT pk_user
PRIMARY KEY (id);

ALTER TABLE security.user
ADD CONSTRAINT fk_user_user_status
FOREIGN KEY (user_status_id)
REFERENCES security.user_status(id);

ALTER TABLE security.user
ADD CONSTRAINT fk_user_created_by_user
FOREIGN KEY (created_by_user_id)
REFERENCES security.user(id);

ALTER TABLE security.user
ADD CONSTRAINT fk_user_modified_by_user
FOREIGN KEY (modified_by_user_id)
REFERENCES security.user(id);

ALTER TABLE security.user
ADD CONSTRAINT fk_user_deleted_by_user
FOREIGN KEY (deleted_by_user_id)
REFERENCES security.user(id);

ALTER TABLE security.user
ADD CONSTRAINT uq_user_email
UNIQUE (email);

ALTER TABLE security.user
ADD CONSTRAINT ck_user_first_name
CHECK (trim(first_name) <> '');

ALTER TABLE security.user
ADD CONSTRAINT ck_user_last_name
CHECK (trim(last_name) <> '');

ALTER TABLE security.user
ADD CONSTRAINT ck_user_email
CHECK (trim(email) <> '');

ALTER TABLE security.user
ADD CONSTRAINT ck_user_display_name
CHECK (trim(display_name) <> '');