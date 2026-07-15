/*
==============================================================================
Project      : OpenWealth
Database     : OpenWealthDB
Schema       : security
Script Name  : 003_09_Create_LoginHistory.sql
Author       : Dhaval Patel
Created On   : 2026-07-15
Version      : 1.0.0

Description  :
Stores login history and authentication audit records.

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

CREATE TABLE security.login_history
(
    id                              UUID                        NOT NULL,

    user_id                         UUID,

    login_on                        TIMESTAMPTZ                 NOT NULL DEFAULT CURRENT_TIMESTAMP,

    login_status                    VARCHAR(20)                 NOT NULL,

    ip_address                      VARCHAR(45),

    device_name                     VARCHAR(200),

    browser_name                    VARCHAR(100),

    operating_system                VARCHAR(100),

    failure_reason                  VARCHAR(500),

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

ALTER TABLE security.login_history
ADD CONSTRAINT pk_login_history
PRIMARY KEY (id);

ALTER TABLE security.login_history
ADD CONSTRAINT ck_login_history_status
CHECK (login_status IN ('SUCCESS','FAILED'));

ALTER TABLE security.login_history
ADD CONSTRAINT fk_login_history_user
FOREIGN KEY (user_id)
REFERENCES security.user(id);

ALTER TABLE security.login_history
ADD CONSTRAINT fk_login_history_created_by_user
FOREIGN KEY (created_by_user_id)
REFERENCES security.user(id);

ALTER TABLE security.login_history
ADD CONSTRAINT fk_login_history_modified_by_user
FOREIGN KEY (modified_by_user_id)
REFERENCES security.user(id);

ALTER TABLE security.login_history
ADD CONSTRAINT fk_login_history_deleted_by_user
FOREIGN KEY (deleted_by_user_id)
REFERENCES security.user(id);

-- ============================================================================
-- Indexes
-- ============================================================================

CREATE INDEX idx_login_history_user_id
ON security.login_history(user_id);

CREATE INDEX idx_login_history_login_on
ON security.login_history(login_on);

CREATE INDEX idx_login_history_login_status
ON security.login_history(login_status);

CREATE INDEX idx_login_history_created_on
ON security.login_history(created_on);

CREATE INDEX idx_login_history_created_by_user_id
ON security.login_history(created_by_user_id);

CREATE INDEX idx_login_history_modified_by_user_id
ON security.login_history(modified_by_user_id);

CREATE INDEX idx_login_history_deleted_by_user_id
ON security.login_history(deleted_by_user_id);

CREATE INDEX idx_login_history_is_deleted
ON security.login_history(is_deleted);

-- ============================================================================
-- Comments
-- ============================================================================

COMMENT ON TABLE security.login_history
IS 'Stores login attempts for auditing and security analysis.';

COMMENT ON COLUMN security.login_history.user_id
IS 'Reference to security.user. NULL when the login attempt is for an unknown user.';

COMMENT ON COLUMN security.login_history.login_on
IS 'Timestamp of the login attempt.';

COMMENT ON COLUMN security.login_history.login_status
IS 'Result of the login attempt (SUCCESS or FAILED).';

COMMENT ON COLUMN security.login_history.ip_address
IS 'Client IP address.';

COMMENT ON COLUMN security.login_history.device_name
IS 'Client device name.';

COMMENT ON COLUMN security.login_history.browser_name
IS 'Browser used during the login attempt.';

COMMENT ON COLUMN security.login_history.operating_system
IS 'Operating system used during the login attempt.';

COMMENT ON COLUMN security.login_history.failure_reason
IS 'Reason for a failed login attempt.';

COMMENT ON COLUMN security.login_history.created_on
IS 'Record creation timestamp.';

COMMENT ON COLUMN security.login_history.created_by_user_id
IS 'User who created the record.';

COMMENT ON COLUMN security.login_history.modified_on
IS 'Record last modification timestamp.';

COMMENT ON COLUMN security.login_history.modified_by_user_id
IS 'User who last modified the record.';

COMMENT ON COLUMN security.login_history.is_deleted
IS 'Soft delete flag.';

COMMENT ON COLUMN security.login_history.deleted_on
IS 'Record deletion timestamp.';

COMMENT ON COLUMN security.login_history.deleted_by_user_id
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
FROM security.login_history;