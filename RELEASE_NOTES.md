# MetaCode Release Notes

## v15.1.0 — 2026-12-06

### Improvements

- **Safer `findAll` pagination** — WebMvc REST controllers no longer use `Pageable.unpaged()`, which risked memory exhaustion on large tables. Now capped at `MAX_SAFE_PAGE_SIZE` (100 rows per page).
- **Generic error responses** — `GlobalExceptionHandler::handleUnhandledException` returns a generic message to the client so implementation details are not leaked to callers.
- **Longer RSQL query support** — the maximum allowed search query length was increased to accommodate complex RSQL expressions.
- **`-v` shorthand restored** — the `-v` short option for printing the version number is available again alongside `--version`.  The `-v` replaces the `-V` in the previous release.

### Library Updates

- ArchUnit to 1.5.1
- Ben Manes Versions plugin to 0.67.0
- DataFaker to 3.0.0
- Flyway to 13.12.0
- H2 to 2.5.252
- Mockito to 5.25.0
- OpenApi to 3.2.1
- Postgres Driver to 42.7.14
- Spring Boot to 4.1.3
- Swagger Annotations to 2.2.56

---

## v15.0.1 — 2026-11-14

### Bug Fixes
- Added `-V` / `--version` flag to the CLI so `metacode --version` now works

---

## v15.0.0 — 2026-11-14

Version 15.0.0 is a complete rewrite of the rendering engine. The templates behind the generated code mostly stayed the same. AI was used to perform architecture reviews of the generated code to find improvements in the generated code. All these small improvements lead toward reliable, maintainable starter code for your projects. 

### New Features
- **Hexagon Architecture support** - the generated code now follows the hexagon architecture as the style for package namespaces. This is the default package structure now.
- **Clean Architecture support** — new `--architecture` flag accepts `hexagonal` (default) or `clean`; changes both package layout and naming conventions for ports, adapters, and gateways across all generated files
- **Feature enum** — features (e.g. `postgres`, `liquibase`, `flyway`) are now strongly typed; untyped strings removed throughout
- **`--schema` option** — CLI accepts a PostgreSQL schema name; defaults to `public` when postgres feature is active
- **Mutual exclusion of Liquibase and Flyway** — specifying both features now fails fast with a clear error
- **Flavor guards on `springboot-base` catalog entries** — base catalog entries now filter correctly by flavor
- **Java App flavor templates** — FTL templates added for `java-app` flavor
- **README template** — generated projects now include a filled-in README
- **Lint rules** — Spotless / Palantir lint rules added to the build

### Bug Fixes
- `ResourceIdentity` archetype added; clean-arch endpoint rendering now produces correct output
- `DotGitIgnore` template restored to full content (IntelliJ, Gradle, Java, Kotlin entries) with `.metacode` replacing `metacode.properties`
- `AbstractIntegrationTest` now emitted in the `integrationTest` source set, not `main`
- Spring Batch integration test no longer incorrectly extends `AbstractIntegrationTest`
- Fixed template merge issue (missing space after copyright year)
- Fixed directory for emitted `AbstractIntegrationTest.java`
- Various Sonar code-smell fixes in generated code
- Added missing test fixture classes

### Configuration File Rename
- `metacode.properties` renamed to `.metacode` (hidden file); generated projects ignore it via `.gitignore`

### Performance
- `CatalogReader` now caches parsed YAML — repeated reads of the same catalog no longer re-parse from disk

### Refactoring
- `TemplateModelConverter` split into `ProjectTemplateModelConverter` and `EndpointTemplateModelConverter`
- `Flavor` typed as enum throughout (was `String`)
- `Scope` typed as enum (was `String`)
- `WhenCondition.flavor` typed as `List<Flavor>` (was `List<String>`)
- `ProjectDescriptor` and `EndpointDescriptor` switched from `@Data` to `@Value` (immutable)
- `EndpointCodeGenerationEngine` managed as a Spring `@Component`
- `CatalogContributor` beans auto-discovered via component scan (no manual registration)
- `FreemarkerTemplateRenderer`, `MustacheExpressionResolver`, `TemplateRendererException` moved from `mc-core` to `mc-application`
- `NoOpContentFileWriter` consolidated into `testFixtures`
- `[Resource]ServiceProvider` renamed to `[Resource]Service`
- `UpdateAwareConverter` renamed to `UpdateAwareMapper`
- POJO and EJB class names corrected (were mixed up)
- Unused `ProjectModel.safeCopy` removed
- Dead code removed

### Dependencies
- Library versions bumped (`ben-manes.versions` plugin coordinates updated)
- Gradle parallel test execution enabled

---

## Earlier History

For changes prior to v15.0.0, see `git log`.
