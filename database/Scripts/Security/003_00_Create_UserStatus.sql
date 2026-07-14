/*
==============================================================================
Project     : OpenWealth
Database    : OpenWealthDB
Schema      : security
Script      : 003_00_Create_UserStatus.sql
Author      : Dhaval Patel
Created On  : 2026-07-13
Version     : 1.0.0

Description :
Creates the User Status reference table.

Dependencies :
002_Create_Schemas.sql

Executed Before :
003_01_Create_User.sql

==============================================================================
*/

BEGIN;

-- ============================================================================
-- Create Table
-- ============================================================================

CREATE TABLE IF NOT EXISTS security.user_status
(
    id              SMALLINT,
    code            VARCHAR(50),
    name            VARCHAR(100),
    description     VARCHAR(500),
    display_order   SMALLINT DEFAULT 0,
    is_system       BOOLEAN DEFAULT TRUE
);

-- ============================================================================
-- Constraints
-- ============================================================================

ALTER TABLE security.user_status
    ADD CONSTRAINT pk_user_status
        PRIMARY KEY (id);

ALTER TABLE security.user_status
    ADD CONSTRAINT uq_user_status_code
        UNIQUE (code);

ALTER TABLE security.user_status
    ADD CONSTRAINT uq_user_status_name
        UNIQUE (name);

ALTER TABLE security.user_status
    ADD CONSTRAINT ck_user_status_display_order
        CHECK (display_order >= 0);

ALTER TABLE security.user_status
    ADD CONSTRAINT ck_user_status_code
        CHECK (trim(code) <> '');

ALTER TABLE security.user_status
    ADD CONSTRAINT ck_user_status_name
        CHECK (trim(name) <> '');

-- ============================================================================
-- Comments
-- ============================================================================

COMMENT ON TABLE security.user_status
IS 'Stores lifecycle status of application users.';

COMMENT ON COLUMN security.user_status.code
IS 'Unique business code.';

COMMENT ON COLUMN security.user_status.name
IS 'Display name shown to users.';

COMMENT ON COLUMN security.user_status.display_order
IS 'Display sequence in UI.';

COMMENT ON COLUMN security.user_status.is_system
IS 'Indicates whether the record is system defined.';

-- ============================================================================
-- Seed Data
-- ============================================================================

INSERT INTO security.user_status
(id, code, name, description, display_order, is_system)
VALUES
(1,'PENDING_VERIFICATION','Pending Verification','User registered but email verification is pending.',1,TRUE),
(2,'ACTIVE','Active','User can access the application.',2,TRUE),
(3,'LOCKED','Locked','User account is temporarily locked.',3,TRUE),
(4,'SUSPENDED','Suspended','User account suspended by administrator.',4,TRUE),
(5,'INACTIVE','Inactive','User account is inactive.',5,TRUE)
ON CONFLICT (id) DO NOTHING;

COMMIT;

-- ============================================================================
-- Verification
-- ============================================================================

SELECT *
FROM security.user_status
ORDER BY display_order;