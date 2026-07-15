/*
==============================================================================
Project      : OpenWealth
Database     : OpenWealthDB
Schema       : security
Script Name  : 003_03_Create_Permission.sql
Author       : Dhaval Patel
Created On   : 2026-07-15
Version      : 1.0.0

Description  :
Creates the permission master table.

Dependencies :
    - 002_Create_Schemas.sql
    - 003_01_Create_User.sql

Revision History
------------------------------------------------------------------------------
Version     Date         Author          Description
------------------------------------------------------------------------------
1.0.0       2026-07-15   Dhaval Patel    Initial Version
==============================================================================
*/

BEGIN;

-- ============================================================================
-- Create Table
-- ============================================================================

CREATE TABLE security.permission
(
    id                          UUID                        NOT NULL,

    code                        VARCHAR(100)                NOT NULL,

    name                        VARCHAR(200)                NOT NULL,

    description                 TEXT,

    module_name                 VARCHAR(100)                NOT NULL,

    display_order               SMALLINT                    NOT NULL DEFAULT 0,

    is_system                   BOOLEAN                     NOT NULL DEFAULT TRUE,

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

ALTER TABLE security.permission
ADD CONSTRAINT pk_permission
PRIMARY KEY (id);

ALTER TABLE security.permission
ADD CONSTRAINT uq_permission_code
UNIQUE (code);

ALTER TABLE security.permission
ADD CONSTRAINT ck_permission_code
CHECK (trim(code) <> '');

ALTER TABLE security.permission
ADD CONSTRAINT ck_permission_name
CHECK (trim(name) <> '');

ALTER TABLE security.permission
ADD CONSTRAINT ck_permission_module_name
CHECK (trim(module_name) <> '');

ALTER TABLE security.permission
ADD CONSTRAINT ck_permission_display_order
CHECK (display_order >= 0);

ALTER TABLE security.permission
ADD CONSTRAINT fk_permission_created_by_user
FOREIGN KEY (created_by_user_id)
REFERENCES security.user(id);

ALTER TABLE security.permission
ADD CONSTRAINT fk_permission_modified_by_user
FOREIGN KEY (modified_by_user_id)
REFERENCES security.user(id);

ALTER TABLE security.permission
ADD CONSTRAINT fk_permission_deleted_by_user
FOREIGN KEY (deleted_by_user_id)
REFERENCES security.user(id);

-- ============================================================================
-- Indexes
-- ============================================================================

CREATE INDEX idx_permission_module_name
ON security.permission(module_name);

CREATE INDEX idx_permission_created_on
ON security.permission(created_on);

CREATE INDEX idx_permission_created_by_user_id
ON security.permission(created_by_user_id);

CREATE INDEX idx_permission_modified_by_user_id
ON security.permission(modified_by_user_id);

CREATE INDEX idx_permission_deleted_by_user_id
ON security.permission(deleted_by_user_id);

CREATE INDEX idx_permission_is_deleted
ON security.permission(is_deleted);

CREATE INDEX idx_permission_display_order
ON security.permission(display_order);

-- ============================================================================
-- Comments
-- ============================================================================

COMMENT ON TABLE security.permission
IS 'Stores application permissions.';

COMMENT ON COLUMN security.permission.code
IS 'Unique permission code. Example: USER.CREATE';

COMMENT ON COLUMN security.permission.name
IS 'Display name of the permission.';

COMMENT ON COLUMN security.permission.description
IS 'Permission description.';

COMMENT ON COLUMN security.permission.module_name
IS 'Application module to which the permission belongs.';

COMMENT ON COLUMN security.permission.display_order
IS 'Display order in the user interface.';

COMMENT ON COLUMN security.permission.is_system
IS 'Indicates whether the permission is system-defined.';

COMMENT ON COLUMN security.permission.created_on
IS 'Record creation timestamp.';

COMMENT ON COLUMN security.permission.created_by_user_id
IS 'User who created the record.';

COMMENT ON COLUMN security.permission.modified_on
IS 'Record last modification timestamp.';

COMMENT ON COLUMN security.permission.modified_by_user_id
IS 'User who last modified the record.';

COMMENT ON COLUMN security.permission.is_deleted
IS 'Soft delete flag.';

COMMENT ON COLUMN security.permission.deleted_on
IS 'Record deletion timestamp.';

COMMENT ON COLUMN security.permission.deleted_by_user_id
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
FROM security.permission;