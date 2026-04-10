CREATE TABLE users (
  id varchar PRIMARY KEY NOT NULL,
  keycloak_id varchar NOT NULL,
  email varchar NOT NULL,
  full_name varchar NOT NULL,
  username varchar NOT NULL,
  created_at timestamp DEFAULT now() NOT NULL,
  updated_at timestamp DEFAULT now() NOT NULL,
  CONSTRAINT user_keycloak_id_unique UNIQUE(keycloak_id),
  CONSTRAINT user_email_unique UNIQUE(email),
  CONSTRAINT user_username_unique UNIQUE(username)
);

CREATE TABLE credentials (
  id varchar PRIMARY KEY NOT NULL,
  active boolean DEFAULT false NOT NULL,
  is_admin boolean DEFAULT false NOT NULL,
  created_at timestamp DEFAULT now() NOT NULL,
  updated_at timestamp DEFAULT now() NOT NULL,
  user_id varchar NOT NULL UNIQUE,
  CONSTRAINT credential_user_id_fk FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);