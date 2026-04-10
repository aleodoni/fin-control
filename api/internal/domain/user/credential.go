package user

import (
	"time"

	"github.com/aleodoni/go-ddd/domain"
)

type Credential struct {
	domain.Entity[string]
	UserID    string
	Active    bool
	IsAdmin   bool
	CreatedAt time.Time
	UpdatedAt time.Time
}

func (c *Credential) IsActive() bool {
	return c.Active
}

func (c *Credential) IsUserAdmin() bool {
	return c.Active && c.IsAdmin
}
