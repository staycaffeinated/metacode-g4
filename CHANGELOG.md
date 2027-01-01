## 15.2.0

### Improvements and Changes

* OpenAPI 3 annotations added to generated REST controllers. `@Parameter` is now emitted on `@PathVariable` arguments, and `@io.swagger.v3.oas.annotations.parameters.RequestBody` is emitted on POST and PUT request bodies, when the `openapi` feature is active.

* `RootControllerIT` was written to the wrong directory when generating a project with the `clean` architecture flavor. The destination path is now derived from the active package layout so the file lands in the correct package folder for both `hexagonal` and `clean` architectures.

* Integration test templates updated from `MockMvc` to `MockMvcTester`, matching the Spring Boot 4.x API.

* User-provided data is now sanitized (newlines stripped) before being included in log messages, preventing log injection.

* Generated exception classes include `@Serial` on `serialVersionUID` fields.

* The `GlobalExceptionHandler` logs the underlying throwable message alongside the exception, making stack traces easier to correlate.

* A `nextUUID()` convenience method was added to the generated `ResourceIdGenerator`.

* Generated `application.yml` now includes HikariCP connection-pool properties and the schema DDL-auto setting, which were inadvertently dropped in a prior release.

* Problem detail responses use the standard RFC 9457 message rather than a custom string.

* SLF4J placeholder syntax used consistently in SQL exception log messages.

### Library Maintenance

* H2 to 2.6.260
* OpenAPI Starter (springdoc) to 3.3.1
* RSQL to 7.0.3
* Spring Boot to 4.2.1
* Spring Cloud to 5.1.1
* Swagger Annotations to 3.0.0

## 15.1.0

### Improvements and Changes

* The REST controllers in WebMvc provided a `findAll` method that used `Pageable.unpaged()`. For a table with many rows, this risks memory exhaustion. Now, a `Pageable.of(MAX_SAFE_PAGE_SIZE)` is used, where `MAX_SAFE_PAGE_SIZE` is 100.

* The `GlobalExceptionHandler::handleUnhandledException` method returns a generic error message to the client to avoid leaking implementation details to the caller. 

* The allowed length of a search query was increased. This increase accommodates longer RSQL queries.

* In the CLI, the `-v` option was re-added to get the version number. The `--version` option is still available.


### Library Maintenance
* ArchUnit to 1.5.1
* Ben Manes Versions plugin to 0.67.0
* DataFaker to 3.0.0
* Flyway to 13.12.0
* H2 to 2.5.252
* Mockito to 5.25.0
* OpenApi to 3.2.1
* Postgres Driver to 42.7.14
* Spring Boot to 4.1.3
* Swagger Annotations to 2.2.56
