-- name: FindByKeycloakID :one
SELECT
    u.id,
    u.keycloak_id,
    u.username,
    u.email,
    u.full_name,
    c.active,
    c.is_admin
FROM users u
JOIN credentials c ON c.user_id = u.id
WHERE u.keycloak_id = sqlc.arg(keycloak_id);

-- name: FindByID :one
SELECT
    u.id,
    u.keycloak_id,
    u.username,
    u.email,
    u.full_name,
    c.active,
    c.is_admin
FROM users u
JOIN credentials c ON c.user_id = u.id
WHERE u.id = sqlc.arg(id);

-- name: FindByEmail :one
SELECT
    u.id,
    u.keycloak_id,
    u.username,
    u.email,
    u.full_name,
    c.active,
    c.is_admin
FROM users u
JOIN credentials c ON c.user_id = u.id
WHERE u.email = sqlc.arg(email);

-- name: FindByUsername :one
SELECT
    u.id,
    u.keycloak_id,
    u.username,
    u.email,
    u.full_name,
    c.active,
    c.is_admin
FROM users u
JOIN credentials c ON c.user_id = u.id
WHERE u.username = sqlc.arg(username);

-- name: CreateUsuario :exec
INSERT INTO users (
    id,
    keycloak_id,
    username,
    email,
    full_name
)
VALUES (
    sqlc.arg(id),
    sqlc.arg(keycloak_id),
    sqlc.arg(username),
    sqlc.arg(email),
    sqlc.arg(full_name)
);

-- name: CreateCredencial :exec
INSERT INTO credentials (
    id,
    user_id,
    active,
    is_admin
)
VALUES (
    sqlc.arg(id),
    sqlc.arg(user_id),
    sqlc.arg(active),
    sqlc.arg(is_admin)
);

-- name: ListUsers :many
SELECT
    u.id,
    u.keycloak_id,
    u.username,
    u.email,
    u.full_name,
    c.active,
    c.is_admin,
    COUNT(*) OVER() AS total_count
FROM users u
JOIN credentials c ON c.user_id = u.id
WHERE
    (
        sqlc.arg(full_name) = ''
        OR u.full_name ILIKE '%' || sqlc.arg(full_name) || '%'
    )
AND (
        sqlc.arg(email) = ''
        OR u.email ILIKE '%' || sqlc.arg(email) || '%'
    )
ORDER BY u.full_name
LIMIT sqlc.arg(limit_rows)
OFFSET sqlc.arg(offset_rows);

