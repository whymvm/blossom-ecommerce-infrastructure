-- Creates the first admin with ADMIN_EMAIL and ADMIN_PASSWORD.
-- If a user with this email exists, nothing changes.
\getenv email ADMIN_EMAIL
\getenv password ADMIN_PASSWORD

SELECT :'email' LIKE '%_@_%._%' AND octet_length(:'password') BETWEEN 8 AND 72 AS is_valid \gset
\if :is_valid
\else
  DO $$ BEGIN
    RAISE EXCEPTION 'ADMIN_EMAIL must be an email, and ADMIN_PASSWORD must have 8 to 72 characters. Check the .env file.';
  END $$;
\endif

SET client_min_messages = warning;
CREATE EXTENSION IF NOT EXISTS pgcrypto;

INSERT INTO users (id, version, name, email, password_hash, role, created_at, updated_at)
VALUES (gen_random_uuid(), 0, 'Admin', lower(:'email'),
        '{bcrypt}' || crypt(:'password', gen_salt('bf', 10)), 'ADMIN', now(), now())
ON CONFLICT (email) DO NOTHING;

SELECT email, role FROM users WHERE email = lower(:'email');
