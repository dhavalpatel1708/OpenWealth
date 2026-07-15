/*
==============================================================================
Project      : OpenWealth
Database     : OpenWealthDB
Schema       : security
Script Name  : 003_07_Create_RefreshToken.sql
Author       : Dhaval Patel
Created On   : 2026-07-15
Version      : 1.0.0

Description  :
Stores JWT refresh tokens.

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

CREATE TABLE security.refresh_token
(
    id                          UUID                        NOT NULL,

    user_id                     UUID                        NOT NULL,

    token_hash                  TEXT                        NOT NULL,

    expires_on                  TIMESTAMPTZ                 NOT NULL,

    revoked_on                  TIMESTAMPTZ,

    replaced_by_token_id        UUID,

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

ALTER TABLE security.refresh_token
ADD CONSTRAINT pk_refresh_token
PRIMARY KEY (id);

ALTER TABLE security.refresh_token
ADD CONSTRAINT fk_refresh_token_user
FOREIGN KEY (user_id)
REFERENCES security.user(id);

ALTER TABLE security.refresh_token
ADD CONSTRAINT fk_refresh_token_replaced_by
FOREIGN KEY (replaced_by_token_id)
REFERENCES security.refresh_token(id);

ALTER TABLE security.refresh_token
ADD CONSTRAINT fk_refresh_token_created_by_user
FOREIGN KEY (created_by_user_id)
REFERENCES security.user(id);

ALTER TABLE security.refresh_token
ADD CONSTRAINT fk_refresh_token_modified_by_user
FOREIGN KEY (modified_by_user_id)
REFERENCES security.user(id);

ALTER TABLE security.refresh_token
ADD CONSTRAINT fk_refresh_token_deleted_by_user
FOREIGN KEY (deleted_by_user_id)
REFERENCES security.user(id);

-- ============================================================================
-- Indexes
-- ============================================================================

CREATE INDEX idx_refresh_token_user_id
ON security.refresh_token(user_id);

CREATE INDEX idx_refresh_token_token_hash
ON security.refresh_token(token_hash);

CREATE INDEX idx_refresh_token_expires_on
ON security.refresh_token(expires_on);

CREATE INDEX idx_refresh_token_revoked_on
ON security.refresh_token(revoked_on);

CREATE INDEX idx_refresh_token_created_on
ON security.refresh_token(created_on);

CREATE INDEX idx_refresh_token_created_by_user_id
ON security.refresh_token(created_by_user_id);

CREATE INDEX idx_refresh_token_modified_by_user_id
ON security.refresh_token(modified_by_user_id);

CREATE INDEX idx_refresh_token_deleted_by_user_id
ON security.refresh_token(deleted_by_user_id);

CREATE INDEX idx_refresh_token_is_deleted
ON security.refresh_token(is_deleted);

-- ============================================================================
-- Comments
-- ============================================================================

COMMENT ON TABLE security.refresh_token
IS 'Stores hashed JWT refresh tokens.';

COMMENT ON COLUMN security.refresh_token.user_id
IS 'Reference to security.user.';

COMMENT ON COLUMN security.refresh_token.token_hash
IS 'SHA-256 hash of the refresh token.';

COMMENT ON COLUMN security.refresh_token.expires_on
IS 'Refresh token expiration timestamp.';

COMMENT ON COLUMN security.refresh_token.revoked_on
IS 'Timestamp when the refresh token was revoked.';

COMMENT ON COLUMN security.refresh_token.replaced_by_token_id
IS 'Reference to the replacement refresh token.';

COMMENT ON COLUMN security.refresh_token.created_on
IS 'Record creation timestamp.';

COMMENT ON COLUMN security.refresh_token.created_by_user_id
IS 'User who created the record.';

COMMENT ON COLUMN security.refresh_token.modified_on
IS 'Record last modification timestamp.';

COMMENT ON COLUMN security.refresh_token.modified_by_user_id
IS 'User who last modified the record.';

COMMENT ON COLUMN security.refresh_token.is_deleted
IS 'Soft delete flag.';

COMMENT ON COLUMN security.refresh_token.deleted_on
IS 'Record deletion timestamp.';

COMMENT ON COLUMN security.refresh_token.deleted_by_user_id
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
FROM security.refresh_token;