package com.universite.config;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cloud.config.server.EnableConfigServer;
import org.springframework.cloud.client.discovery.EnableDiscoveryClient;

@SpringBootApplication
@EnableConfigServer
@EnableDiscoveryClient
public class ConfigServerApplication {
    public static void main(String[] args) {
        Thread.currentThread().setContextClassLoader(ConfigServerApplication.class.getClassLoader());
        SpringApplication.run(ConfigServerApplication.class, args);
    }
}
