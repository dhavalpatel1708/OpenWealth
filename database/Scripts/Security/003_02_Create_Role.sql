/*
==============================================================================
Project      : OpenWealth
Database     : OpenWealthDB
Schema       : security
Script Name  : 003_02_Create_Role.sql
Author       : Dhaval Patel
Created On   : 2026-07-14
Version      : 1.0.0

Description  :
Creates the role master table.

Dependencies :
    - 002_Create_Schemas.sql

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

CREATE TABLE security.role
(
    id                          UUID                        NOT NULL,

    code                        VARCHAR(50)                 NOT NULL,

    name                        VARCHAR(100)                NOT NULL,

    description                 TEXT,

    is_system                   BOOLEAN                     NOT NULL DEFAULT FALSE,

    display_order               SMALLINT                    NOT NULL DEFAULT 0,

    created_on                  TIMESTAMPTZ                 NOT NULL DEFAULT CURRENT_TIMESTAMP,

    created_by_user_id          UUID,

    modified_on                 TIMESTAMPTZ,

    modified_by_user_id         UUID,

    is_deleted                  BOOLEAN                     NOT NULL DEFAULT FALSE,

    deleted_on                  TIMESTAMPTZ,

    deleted_by_user_id          UUID
);

-- ============================================================================
-- Constraints
-- ============================================================================

ALTER TABLE security.role
ADD CONSTRAINT pk_role
PRIMARY KEY (id);

ALTER TABLE security.role
ADD CONSTRAINT uq_role_code
UNIQUE (code);

ALTER TABLE security.role
ADD CONSTRAINT uq_role_name
UNIQUE (name);

ALTER TABLE security.role
ADD CONSTRAINT ck_role_code
CHECK (trim(code) <> '');

ALTER TABLE security.role
ADD CONSTRAINT ck_role_name
CHECK (trim(name) <> '');

ALTER TABLE security.role
ADD CONSTRAINT ck_role_display_order
CHECK (display_order >= 0);

ALTER TABLE security.role
ADD CONSTRAINT fk_role_created_by_user
FOREIGN KEY (created_by_user_id)
REFERENCES security.user(id);

ALTER TABLE security.role
ADD CONSTRAINT fk_role_modified_by_user
FOREIGN KEY (modified_by_user_id)
REFERENCES security.user(id);

ALTER TABLE security.role
ADD CONSTRAINT fk_role_deleted_by_user
FOREIGN KEY (deleted_by_user_id)
REFERENCES security.user(id);

-- ============================================================================
-- Indexes
-- ============================================================================

CREATE INDEX idx_role_created_on
ON security.role(created_on);

CREATE INDEX idx_role_created_by_user_id
ON security.role(created_by_user_id);

CREATE INDEX idx_role_modified_by_user_id
ON security.role(modified_by_user_id);

CREATE INDEX idx_role_deleted_by_user_id
ON security.role(deleted_by_user_id);

CREATE INDEX idx_role_is_deleted
ON security.role(is_deleted);

CREATE INDEX idx_role_is_system
ON security.role(is_system);

-- ============================================================================
-- Comments
-- ============================================================================

COMMENT ON TABLE security.role
IS 'Stores application roles.';

COMMENT ON COLUMN security.role.code
IS 'Unique business code of the role.';

COMMENT ON COLUMN security.role.name
IS 'Display name of the role.';

COMMENT ON COLUMN security.role.description
IS 'Description of the role.';

COMMENT ON COLUMN security.role.is_system
IS 'Indicates whether the role is system-defined.';

COMMENT ON COLUMN security.role.display_order
IS 'Display order in the user interface.';

COMMENT ON COLUMN security.role.created_on
IS 'Record creation timestamp.';

COMMENT ON COLUMN security.role.created_by_user_id
IS 'User who created the record.';

COMMENT ON COLUMN security.role.modified_on
IS 'Record last modification timestamp.';

COMMENT ON COLUMN security.role.modified_by_user_id
IS 'User who last modified the record.';

COMMENT ON COLUMN security.role.is_deleted
IS 'Soft delete flag.';

COMMENT ON COLUMN security.role.deleted_on
IS 'Record deletion timestamp.';

COMMENT ON COLUMN security.role.deleted_by_user_id
IS 'User who deleted the record.';

-- ============================================================================
-- Seed Data
-- ============================================================================

-- Seed data will be added in a separate script.

COMMIT;

-- ============================================================================
-- Verification
-- ============================================================================

SELECT *
FROM security.role;