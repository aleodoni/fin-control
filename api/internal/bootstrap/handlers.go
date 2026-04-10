package bootstrap

import (
	"github.com/aleodoni/fincontrol/api/internal/middleware"
	"github.com/aleodoni/fincontrol/api/internal/router"
)

func buildHandlers(repos *repositories, jwtMiddleware *middleware.JWTMiddleware) *router.Handlers {
	return &router.Handlers{}
}
