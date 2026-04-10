package user

import (
	"time"

	"github.com/aleodoni/go-ddd/domain"
)

type User struct {
	domain.AggregateRoot[string]

	KeycloakID string
	Username   string
	Email      string
	FullName   string

	Credential *Credential

	CreatedAt time.Time
	UpdatedAt time.Time
}
