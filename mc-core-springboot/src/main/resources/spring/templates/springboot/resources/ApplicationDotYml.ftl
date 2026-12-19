
server:
  port: 8080
  shutdown: graceful
<#if !project.isWebFlux()>
  servlet:
<#if (project.basePath)??>
    context-path: ${project.basePath}
<#else>
    context-path: /
</#if>
</#if>

<#if (project.isWithOpenApi())>
springdoc:
  api-docs:
    enabled: true
  swagger-ui:
    enabled: true
</#if>

management:
  endpoints:
    web:
      exposure:
        include: health,info
  endpoint:
    health:
      probes:
        enabled: true
  health:
    livenessState:
      enabled: true
    readinessState:
      enabled: true

spring:
  application:
<#if (project.applicationName)??>
    name: ${project.applicationName}
<#else>
    name: example-service
</#if>
<#if project.isWithSchema()>
    schema-name: ${project.schema}
<#elseif project.isWithPostgres()>
    schema-name: "public"
</#if>

<#if project.isWebFlux()>
  webflux:
<#if (project.basePath)??>
    base-path: ${project.basePath}
<#else>
    base-path: /
</#if>
<#if !project.isWithPostgres()>
  r2dbc:
    <#noparse>
    username: ${DB_USERNAME:root}
    password: ${DB_PASSWORD:secret}
    </#noparse>
    url: r2dbc:h2:mem:///testdb;DATABASE_TO_UPPER=false;DB_CLOSE_DELAY=-1
</#if>
</#if>

<#if (project.isWithPostgres())>
  jpa:
    show-sql: true
    properties:
      hibernate:
        dialect: org.hibernate.dialect.PostgreSQLDialect
        id:
          new_generator_mappings: false
        default_schema: <#noparse>"${spring.application.schema-name}"</#noparse>

  datasource:
    driver-class-name: org.postgresql.Driver
    <#noparse>
    username: ${DB_USERNAME:root}
    password: ${DB_PASSWORD:secret}
    </#noparse>
    url: jdbc:postgresql://<#noparse>${DB_HOST:localhost}:${DB_PORT:5432}/${DB_NAME:</#noparse>${project.applicationName}<#noparse>}</#noparse>
    hikari:
      connection-timeout: 20000
      maximum-pool-size: 20
      minimum-idle: 5
      pool-name: "springboot-hikari-cp"
      max-lifetime: 600000    # 10min; keep below any DB/proxy idle timeout
      keepalive-time: 120000  # ping idle connections every 2 min
      idle-timeout: 600000
      data-source-properties:
        # Identifies which service the connection is for.
        # See: https://jdbc.postgresql.org/documentation/publicapi/org/postgresql/PGProperty.html#APPLICATION_NAME
        ApplicationName: <#noparse>"${spring.application.name}"</#noparse>
        currentSchema: <#noparse>"${spring.application.schema-name}"</#noparse>

</#if>

<#if (project.isWithFlyway())>
  flyway:
    baseline-on-migrate: true
</#if>

<#if (project.isWithKafka())>
  # -------------------------------------------------------------------------------------------
  # Kafka
  # -------------------------------------------------------------------------------------------
  kafka:
    bootstrap-servers: localhost:9092
    consumer:
      auto-commit-interval: 1s
      bootstrap-servers: <#noparse>${spring.kafka.bootstrap-servers}</#noparse>
      client-id: <#noparse>${spring.application.name}-${HOSTNAME:localhost}</#noparse>
      enable-auto-commit: true
      group-id: <#noparse>${spring.application.name}</#noparse>
      key-deserializer: org.apache.kafka.common.serialization.StringDeserializer
      value-deserializer: org.apache.kafka.common.serialization.StringDeserializer
    producer:
      bootstrap-servers: <#noparse>${spring.kafka.bootstrap-servers}</#noparse>
      key-serializer: org.apache.kafka.common.serialization.StringSerializer
      value-serializer: org.apache.kafka.common.serialization.StringSerializer
      properties:
        acks: all
        retries: 10
        retry:
          backoff:
            ms: 1000
    listener:
      ack-count: 3
      client-id: <#noparse>${spring.application.name}</#noparse>
      concurrency: 2
      missing-topics-fatal: false
    #
    # Kafka Streams. Remove this stanza if it doesn't apply to your project.
    #
    streams:
      application-id: <#noparse>"${spring.application.name}"</#noparse>
      # This is optional if `spring.kafka.bootstrap-servers` is configured.
      bootstrap-servers: <#noparse>${spring.kafka.bootstrap-servers}</#noparse>
      properties:
        default:
          key:
            serde: 'org.apache.kafka.common.serialization.Serdes$StringSerde'
          value:
            serde: 'org.apache.kafka.common.serialization.Serdes$StringSerde'
          deserialization:
            exception:
              handler: 'org.apache.kafka.streams.errors.LogAndContinueExceptionHandler'
          serialization:
            exception:
              handler: 'org.apache.kafka.streams.errors.LogAndContinueExceptionHandler'
</#if>

  # -------------------------------------------------------------------------
  # Threading
  # -------------------------------------------------------------------------
  threads:
    virtual:
      enabled: true
