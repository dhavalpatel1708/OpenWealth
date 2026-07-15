/*
==============================================================================
Project      : OpenWealth
Database     : OpenWealthDB
Schema       : security
Script Name  : 003_04_Create_RolePermission.sql
Author       : Dhaval Patel
Created On   : 2026-07-15
Version      : 1.0.0

Description  :
Creates the role-permission mapping table.

Dependencies :
    - 003_02_Create_Role.sql
    - 003_03_Create_Permission.sql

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

CREATE TABLE security.role_permission
(
    id                          UUID                        NOT NULL,

    role_id                     UUID                        NOT NULL,

    permission_id               UUID                        NOT NULL,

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

ALTER TABLE security.role_permission
ADD CONSTRAINT pk_role_permission
PRIMARY KEY (id);

ALTER TABLE security.role_permission
ADD CONSTRAINT uq_role_permission
UNIQUE (role_id, permission_id);

ALTER TABLE security.role_permission
ADD CONSTRAINT fk_role_permission_role
FOREIGN KEY (role_id)
REFERENCES security.role(id);

ALTER TABLE security.role_permission
ADD CONSTRAINT fk_role_permission_permission
FOREIGN KEY (permission_id)
REFERENCES security.permission(id);

ALTER TABLE security.role_permission
ADD CONSTRAINT fk_role_permission_created_by_user
FOREIGN KEY (created_by_user_id)
REFERENCES security.user(id);

ALTER TABLE security.role_permission
ADD CONSTRAINT fk_role_permission_modified_by_user
FOREIGN KEY (modified_by_user_id)
REFERENCES security.user(id);

ALTER TABLE security.role_permission
ADD CONSTRAINT fk_role_permission_deleted_by_user
FOREIGN KEY (deleted_by_user_id)
REFERENCES security.user(id);

-- ============================================================================
-- Indexes
-- ============================================================================

CREATE INDEX idx_role_permission_role_id
ON security.role_permission(role_id);

CREATE INDEX idx_role_permission_permission_id
ON security.role_permission(permission_id);

CREATE INDEX idx_role_permission_created_on
ON security.role_permission(created_on);

CREATE INDEX idx_role_permission_created_by_user_id
ON security.role_permission(created_by_user_id);

CREATE INDEX idx_role_permission_modified_by_user_id
ON security.role_permission(modified_by_user_id);

CREATE INDEX idx_role_permission_deleted_by_user_id
ON security.role_permission(deleted_by_user_id);

CREATE INDEX idx_role_permission_is_deleted
ON security.role_permission(is_deleted);

-- ============================================================================
-- Comments
-- ============================================================================

COMMENT ON TABLE security.role_permission
IS 'Maps roles to permissions.';

COMMENT ON COLUMN security.role_permission.role_id
IS 'Reference to security.role.';

COMMENT ON COLUMN security.role_permission.permission_id
IS 'Reference to security.permission.';

COMMENT ON COLUMN security.role_permission.created_on
IS 'Record creation timestamp.';

COMMENT ON COLUMN security.role_permission.created_by_user_id
IS 'User who created the record.';

COMMENT ON COLUMN security.role_permission.modified_on
IS 'Record last modification timestamp.';

COMMENT ON COLUMN security.role_permission.modified_by_user_id
IS 'User who last modified the record.';

COMMENT ON COLUMN security.role_permission.is_deleted
IS 'Soft delete flag.';

COMMENT ON COLUMN security.role_permission.deleted_on
IS 'Record deletion timestamp.';

COMMENT ON COLUMN security.role_permission.deleted_by_user_id
IS 'User who deleted the record.';

-- ============================================================================
-- Seed Data
-- ============================================================================

-- No Seed Data

COMMIT;

-- ============================================================================
-- Verification
-- ============================================================================

SELECT *
FROM security.role_permission;