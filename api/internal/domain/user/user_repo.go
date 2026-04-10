package user

import "context"

type UserRepository interface {
	FindByKeycloakID(ctx context.Context, keycloakID string) (*User, error)
	FindByUsername(ctx context.Context, username string) (*User, error)
	FindByID(ctx context.Context, id string) (*User, error)
	Create(ctx context.Context, user *User) error
	ListUsers(
		ctx context.Context,
		fullName string,
		email string,
		page, limit int,
	) ([]*User, int64, error)
}
