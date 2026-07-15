/*
==============================================================================
Project      : OpenWealth
Database     : OpenWealthDB
Schema       : security
Script Name  : 003_06_Create_UserSecurity.sql
Author       : Dhaval Patel
Created On   : 2026-07-15
Version      : 1.0.0

Description  :
Stores user authentication and security information.

Dependencies :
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

CREATE TABLE security.user_security
(
    id                              UUID                        NOT NULL,

    user_id                         UUID                        NOT NULL,

    failed_login_count              SMALLINT                    NOT NULL DEFAULT 0,

    is_account_locked               BOOLEAN                     NOT NULL DEFAULT FALSE,

    account_locked_on               TIMESTAMPTZ,

    account_locked_until            TIMESTAMPTZ,

    last_successful_login_on        TIMESTAMPTZ,

    last_failed_login_on            TIMESTAMPTZ,

    last_login_ip                   VARCHAR(45),

    last_login_device_name          VARCHAR(200),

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

ALTER TABLE security.user_security
ADD CONSTRAINT pk_user_security
PRIMARY KEY (id);

ALTER TABLE security.user_security
ADD CONSTRAINT uq_user_security_user
UNIQUE (user_id);

ALTER TABLE security.user_security
ADD CONSTRAINT ck_user_security_failed_login_count
CHECK (failed_login_count >= 0);

ALTER TABLE security.user_security
ADD CONSTRAINT fk_user_security_user
FOREIGN KEY (user_id)
REFERENCES security.user(id);

ALTER TABLE security.user_security
ADD CONSTRAINT fk_user_security_created_by_user
FOREIGN KEY (created_by_user_id)
REFERENCES security.user(id);

ALTER TABLE security.user_security
ADD CONSTRAINT fk_user_security_modified_by_user
FOREIGN KEY (modified_by_user_id)
REFERENCES security.user(id);

ALTER TABLE security.user_security
ADD CONSTRAINT fk_user_security_deleted_by_user
FOREIGN KEY (deleted_by_user_id)
REFERENCES security.user(id);

-- ============================================================================
-- Indexes
-- ============================================================================

CREATE INDEX idx_user_security_user_id
ON security.user_security(user_id);

CREATE INDEX idx_user_security_created_on
ON security.user_security(created_on);

CREATE INDEX idx_user_security_created_by_user_id
ON security.user_security(created_by_user_id);

CREATE INDEX idx_user_security_modified_by_user_id
ON security.user_security(modified_by_user_id);

CREATE INDEX idx_user_security_deleted_by_user_id
ON security.user_security(deleted_by_user_id);

CREATE INDEX idx_user_security_is_deleted
ON security.user_security(is_deleted);

CREATE INDEX idx_user_security_is_account_locked
ON security.user_security(is_account_locked);

-- ============================================================================
-- Comments
-- ============================================================================

COMMENT ON TABLE security.user_security
IS 'Stores the current security state for a user.';

COMMENT ON COLUMN security.user_security.user_id
IS 'Reference to security.user.';

COMMENT ON COLUMN security.user_security.failed_login_count
IS 'Number of consecutive failed login attempts.';

COMMENT ON COLUMN security.user_security.is_account_locked
IS 'Indicates whether the account is currently locked.';

COMMENT ON COLUMN security.user_security.account_locked_on
IS 'Timestamp when the account was locked.';

COMMENT ON COLUMN security.user_security.account_locked_until
IS 'Timestamp until which the account remains locked.';

COMMENT ON COLUMN security.user_security.last_successful_login_on
IS 'Timestamp of the last successful login.';

COMMENT ON COLUMN security.user_security.last_failed_login_on
IS 'Timestamp of the last failed login attempt.';

COMMENT ON COLUMN security.user_security.last_login_ip
IS 'IP address used for the last successful login.';

COMMENT ON COLUMN security.user_security.last_login_device_name
IS 'Device used for the last successful login.';

COMMENT ON COLUMN security.user_security.created_on
IS 'Record creation timestamp.';

COMMENT ON COLUMN security.user_security.created_by_user_id
IS 'User who created the record.';

COMMENT ON COLUMN security.user_security.modified_on
IS 'Record last modification timestamp.';

COMMENT ON COLUMN security.user_security.modified_by_user_id
IS 'User who last modified the record.';

COMMENT ON COLUMN security.user_security.is_deleted
IS 'Soft delete flag.';

COMMENT ON COLUMN security.user_security.deleted_on
IS 'Record deletion timestamp.';

COMMENT ON COLUMN security.user_security.deleted_by_user_id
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
FROM security.user_security;