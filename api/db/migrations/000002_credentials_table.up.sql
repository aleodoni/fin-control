CREATE TABLE IF NOT EXISTS credentials (
  id varchar PRIMARY KEY NOT NULL,
  active boolean DEFAULT false NOT NULL,
  is_admin boolean DEFAULT false NOT NULL,
  created_at timestamp DEFAULT now() NOT NULL,
  updated_at timestamp DEFAULT now() NOT NULL,
  user_id varchar NOT NULL UNIQUE,
  CONSTRAINT credential_user_id_fk FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);