CREATE TABLE IF NOT EXISTS users (
  id varchar PRIMARY KEY NOT NULL,
  keycloak_id varchar NOT NULL,
  email varchar NOT NULL,
  full_name varchar NOT NULL,
  username varchar NOT NULL,
  created_at timestamp DEFAULT now() NOT NULL,
  updated_at timestamp DEFAULT now() NOT NULL,
  CONSTRAINT users_keycloak_id_unique UNIQUE(keycloak_id),
  CONSTRAINT users_email_unique UNIQUE(email),
  CONSTRAINT users_username_unique UNIQUE(username)
);