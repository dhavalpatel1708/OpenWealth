/*
==============================================================================
Project      : OpenWealth
Database     : OpenWealthDB
Schema       : security
Script Name  : 003_05_Create_UserRole.sql
Author       : Dhaval Patel
Created On   : 2026-07-15
Version      : 1.0.0

Description  :
Creates the user-role mapping table.

Dependencies :
    - 003_01_Create_User.sql
    - 003_02_Create_Role.sql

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

CREATE TABLE security.user_role
(
    id                          UUID                        NOT NULL,

    user_id                     UUID                        NOT NULL,

    role_id                     UUID                        NOT NULL,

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

ALTER TABLE security.user_role
ADD CONSTRAINT pk_user_role
PRIMARY KEY (id);

ALTER TABLE security.user_role
ADD CONSTRAINT uq_user_role
UNIQUE (user_id, role_id);

ALTER TABLE security.user_role
ADD CONSTRAINT fk_user_role_user
FOREIGN KEY (user_id)
REFERENCES security.user(id);

ALTER TABLE security.user_role
ADD CONSTRAINT fk_user_role_role
FOREIGN KEY (role_id)
REFERENCES security.role(id);

ALTER TABLE security.user_role
ADD CONSTRAINT fk_user_role_created_by_user
FOREIGN KEY (created_by_user_id)
REFERENCES security.user(id);

ALTER TABLE security.user_role
ADD CONSTRAINT fk_user_role_modified_by_user
FOREIGN KEY (modified_by_user_id)
REFERENCES security.user(id);

ALTER TABLE security.user_role
ADD CONSTRAINT fk_user_role_deleted_by_user
FOREIGN KEY (deleted_by_user_id)
REFERENCES security.user(id);

-- ============================================================================
-- Indexes
-- ============================================================================

CREATE INDEX idx_user_role_user_id
ON security.user_role(user_id);

CREATE INDEX idx_user_role_role_id
ON security.user_role(role_id);

CREATE INDEX idx_user_role_created_on
ON security.user_role(created_on);

CREATE INDEX idx_user_role_created_by_user_id
ON security.user_role(created_by_user_id);

CREATE INDEX idx_user_role_modified_by_user_id
ON security.user_role(modified_by_user_id);

CREATE INDEX idx_user_role_deleted_by_user_id
ON security.user_role(deleted_by_user_id);

CREATE INDEX idx_user_role_is_deleted
ON security.user_role(is_deleted);

-- ============================================================================
-- Comments
-- ============================================================================

COMMENT ON TABLE security.user_role
IS 'Maps users to roles.';

COMMENT ON COLUMN security.user_role.user_id
IS 'Reference to security.user.';

COMMENT ON COLUMN security.user_role.role_id
IS 'Reference to security.role.';

COMMENT ON COLUMN security.user_role.created_on
IS 'Record creation timestamp.';

COMMENT ON COLUMN security.user_role.created_by_user_id
IS 'User who created the record.';

COMMENT ON COLUMN security.user_role.modified_on
IS 'Record last modification timestamp.';

COMMENT ON COLUMN security.user_role.modified_by_user_id
IS 'User who last modified the record.';

COMMENT ON COLUMN security.user_role.is_deleted
IS 'Soft delete flag.';

COMMENT ON COLUMN security.user_role.deleted_on
IS 'Record deletion timestamp.';

COMMENT ON COLUMN security.user_role.deleted_by_user_id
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
FROM security.user_role;