// Package router provides routing functionality for the application.
package router

import (
	"github.com/aleodoni/fincontrol/api/internal/config"
	"github.com/aleodoni/fincontrol/api/internal/middleware"
	"github.com/gin-gonic/gin"

	// Swagger

	swaggerFiles "github.com/swaggo/files"
	ginSwagger "github.com/swaggo/gin-swagger"
)

type Handlers struct {
}

func SetupRouter(cfg *config.Config, jwtMiddleware *middleware.JWTMiddleware, h *Handlers) *gin.Engine {
	r := gin.New()

	r.Use(gin.Logger())
	r.Use(gin.Recovery())
	r.Use(middleware.CORSMiddleware(cfg)) // usa o CORS configurado

	r.OPTIONS("/*any", func(c *gin.Context) {
		c.Status(204)
	})

	r.GET("/favicon.ico", func(c *gin.Context) {
		c.Status(204)
	})

	// Swagger UI — sem autenticação
	r.GET("/swagger/*any", ginSwagger.WrapHandler(swaggerFiles.Handler))

	api := r.Group("/api/v1")
	registerHealthRoutes(api)

	return r
}
