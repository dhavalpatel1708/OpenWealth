/*
==============================================================================
Project      : OpenWealth
Database     : OpenWealthDB
Schema       : security
Script Name  : 003_08_Create_UserSession.sql
Author       : Dhaval Patel
Created On   : 2026-07-15
Version      : 1.0.0

Description  :
Stores active user sessions.

Dependencies :
    - 003_01_Create_User.sql
    - 003_07_Create_RefreshToken.sql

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

CREATE TABLE security.user_session
(
    id                          UUID                        NOT NULL,

    user_id                     UUID                        NOT NULL,

    refresh_token_id            UUID                        NOT NULL,

    session_started_on          TIMESTAMPTZ                 NOT NULL DEFAULT CURRENT_TIMESTAMP,

    session_expired_on          TIMESTAMPTZ,

    last_activity_on            TIMESTAMPTZ                 NOT NULL DEFAULT CURRENT_TIMESTAMP,

    ip_address                  VARCHAR(45),

    device_name                 VARCHAR(200),

    browser_name                VARCHAR(100),

    operating_system            VARCHAR(100),

    is_active                   BOOLEAN                     NOT NULL DEFAULT TRUE,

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

ALTER TABLE security.user_session
ADD CONSTRAINT pk_user_session
PRIMARY KEY (id);

ALTER TABLE security.user_session
ADD CONSTRAINT fk_user_session_user
FOREIGN KEY (user_id)
REFERENCES security.user(id);

ALTER TABLE security.user_session
ADD CONSTRAINT fk_user_session_refresh_token
FOREIGN KEY (refresh_token_id)
REFERENCES security.refresh_token(id);

ALTER TABLE security.user_session
ADD CONSTRAINT fk_user_session_created_by_user
FOREIGN KEY (created_by_user_id)
REFERENCES security.user(id);

ALTER TABLE security.user_session
ADD CONSTRAINT fk_user_session_modified_by_user
FOREIGN KEY (modified_by_user_id)
REFERENCES security.user(id);

ALTER TABLE security.user_session
ADD CONSTRAINT fk_user_session_deleted_by_user
FOREIGN KEY (deleted_by_user_id)
REFERENCES security.user(id);

-- ============================================================================
-- Indexes
-- ============================================================================

CREATE INDEX idx_user_session_user_id
ON security.user_session(user_id);

CREATE INDEX idx_user_session_refresh_token_id
ON security.user_session(refresh_token_id);

CREATE INDEX idx_user_session_is_active
ON security.user_session(is_active);

CREATE INDEX idx_user_session_last_activity_on
ON security.user_session(last_activity_on);

CREATE INDEX idx_user_session_created_on
ON security.user_session(created_on);

CREATE INDEX idx_user_session_created_by_user_id
ON security.user_session(created_by_user_id);

CREATE INDEX idx_user_session_modified_by_user_id
ON security.user_session(modified_by_user_id);

CREATE INDEX idx_user_session_deleted_by_user_id
ON security.user_session(deleted_by_user_id);

CREATE INDEX idx_user_session_is_deleted
ON security.user_session(is_deleted);

-- ============================================================================
-- Comments
-- ============================================================================

COMMENT ON TABLE security.user_session
IS 'Stores active user sessions.';

COMMENT ON COLUMN security.user_session.user_id
IS 'Reference to security.user.';

COMMENT ON COLUMN security.user_session.refresh_token_id
IS 'Reference to security.refresh_token.';

COMMENT ON COLUMN security.user_session.session_started_on
IS 'Session start timestamp.';

COMMENT ON COLUMN security.user_session.session_expired_on
IS 'Session expiration timestamp.';

COMMENT ON COLUMN security.user_session.last_activity_on
IS 'Last activity timestamp.';

COMMENT ON COLUMN security.user_session.ip_address
IS 'Client IP address.';

COMMENT ON COLUMN security.user_session.device_name
IS 'Client device name.';

COMMENT ON COLUMN security.user_session.browser_name
IS 'Browser used for the session.';

COMMENT ON COLUMN security.user_session.operating_system
IS 'Operating system used for the session.';

COMMENT ON COLUMN security.user_session.is_active
IS 'Indicates whether the session is currently active.';

COMMENT ON COLUMN security.user_session.created_on
IS 'Record creation timestamp.';

COMMENT ON COLUMN security.user_session.created_by_user_id
IS 'User who created the record.';

COMMENT ON COLUMN security.user_session.modified_on
IS 'Record last modification timestamp.';

COMMENT ON COLUMN security.user_session.modified_by_user_id
IS 'User who last modified the record.';

COMMENT ON COLUMN security.user_session.is_deleted
IS 'Soft delete flag.';

COMMENT ON COLUMN security.user_session.deleted_on
IS 'Record deletion timestamp.';

COMMENT ON COLUMN security.user_session.deleted_by_user_id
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
FROM security.user_session;