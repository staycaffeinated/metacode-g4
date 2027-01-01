## Uncommitted

* Bumped:
    * H2 to 2.6.260
    * OpenApi Starter to 3.3.1
    * RSQL to 7.0.3
    * Spring Boot to 4.2.1
    * Spring Cloud to 5.1.1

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
