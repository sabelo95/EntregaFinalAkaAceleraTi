package com.Gateway.config;

import io.swagger.v3.oas.models.OpenAPI;
import io.swagger.v3.oas.models.info.Contact;
import io.swagger.v3.oas.models.info.Info;
import io.swagger.v3.oas.models.info.License;
import io.swagger.v3.oas.models.servers.Server;
import org.springdoc.core.models.GroupedOpenApi;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.cloud.gateway.route.RouteDefinitionLocator;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.util.ArrayList;
import java.util.List;

@Configuration
public class SwaggerConfig {

    @Value("${server.port:8081}")
    private String serverPort;

    @Bean
    public OpenAPI customOpenAPI() {
        return new OpenAPI()
                .info(new Info()
                        .title("API Gateway - Sistema Arka")
                        .version("1.0.0")
                        .description("API Gateway para el sistema Arka. Rutea las peticiones a los diferentes microservicios.")
                        .contact(new Contact()
                                .name("Equipo Arka")
                                .email("santiagoberriolopez@gmail.com"))
                        .license(new License()
                                .name("Apache 2.0")
                                .url("https://www.apache.org/licenses/LICENSE-2.0.html")))
                .servers(List.of(
                        new Server()
                                .url("http://localhost:" + serverPort)
                                .description("Servidor local"),
                        new Server()
                                .url("http://arka-load-balancer-598161603.us-east-2.elb.amazonaws.com:" + serverPort)
                                .description("Servidor AWS"),
                        new Server()
                                .url("http://api-gateway:" + serverPort)
                                .description("Servidor Docker")));
    }

    @Bean
    public GroupedOpenApi gatewayApi() {
        return GroupedOpenApi.builder()
                .group("0-gateway")
                .pathsToMatch("/actuator/**")
                .build();
    }

    @Bean
    public GroupedOpenApi authApi() {
        return GroupedOpenApi.builder()
                .group("1-auth-service")
                .pathsToMatch("/auth/**")
                .build();
    }

    @Bean
    public GroupedOpenApi productosApi() {
        return GroupedOpenApi.builder()
                .group("2-productos-service")
                .pathsToMatch("/api/productos/**", "/api/categorias/**", "/api/marcas/**", "/api/reporte/**")
                .build();
    }

    @Bean
    public GroupedOpenApi ordenesApi() {
        return GroupedOpenApi.builder()
                .group("3-ordenes-service")
                .pathsToMatch("/api/carritos/**", "/api/clientes/**", "/api/pedidos/**", "/api/reportes/**")
                .build();
    }

    @Bean
    public GroupedOpenApi notificacionesApi() {
        return GroupedOpenApi.builder()
                .group("4-notificaciones-service")
                .pathsToMatch("/api/notificaciones/**")
                .build();
    }
}