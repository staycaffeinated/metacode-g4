package mmm.coffee.metacode.engine;

import java.time.Year;
import java.time.ZoneId;
import java.util.HashMap;
import java.util.Map;
import mmm.coffee.metacode.core.archetype.PackageLayout;
import mmm.coffee.metacode.core.descriptor.ProjectDescriptor;
import org.springframework.stereotype.Component;

@Component
@SuppressWarnings({"java:S1192" // allow duplicate string constants
})
public class ProjectTemplateModelConverter {

    public Map<String, Object> toFtlModel(ProjectDescriptor d) {
        var model = new HashMap<String, Object>();
        model.put("applicationName", d.getApplicationName());
        model.put("basePackage", d.getBasePackage());
        model.put("basePackagePath", d.getBasePackage().replace('.', '/'));
        model.put("appModule", d.getAppModule());
        model.put("flavor", d.getFlavor() != null ? d.getFlavor().id() : "");
        model.put(
                "architecture",
                d.getArchitecture() != null ? d.getArchitecture().id() : "hexagonal");
        model.put("features", d.getFeatures());
        model.put("javaVersion", d.getJavaVersion());
        model.put("YEAR", Year.now(ZoneId.systemDefault()).getValue());
        model.put("project", new ProjectModel(d));

        PackageLayout layout = PackageLayout.load(d.getArchitecture().layoutResource());
        model.putAll(layout.buildArchetypeModels(d.getBasePackage()));

        return model;
    }

    public Map<String, String> toMustacheTokens(ProjectDescriptor d) {
        var tokens = new HashMap<String, String>();
        String packagePath = d.getBasePackage().replace('.', '/');
        String appModule = d.getAppModule();
        tokens.put("applicationName", d.getApplicationName());
        tokens.put("basePackage", d.getBasePackage());
        tokens.put("appModule", appModule);
        tokens.put("basePackagePath", appModule + "/src/main/java/" + packagePath);
        tokens.put("testBasePackagePath", appModule + "/src/test/java/" + packagePath);
        tokens.put("integrationTestBasePackagePath", appModule + "/src/integrationTest/java/" + packagePath);
        tokens.put("testFixturesBasePackagePath", appModule + "/src/testFixtures/java/" + packagePath);
        addArchetypeSubPathTokens(tokens, d);
        return tokens;
    }

    /**
     * Adds {archetypeName}SubPath tokens so catalog destinations can reference
     * layout-specific sub-packages without hardcoding them.
     * For example, RootControllerSubPath resolves to "adapter/inbound/web/home"
     * in HEXAGONAL and "interfaces/rest" in CLEAN architecture.
     */
    private void addArchetypeSubPathTokens(Map<String, String> tokens, ProjectDescriptor d) {
        PackageLayout layout = PackageLayout.load(d.getArchitecture().layoutResource());
        String basePackagePrefix = d.getBasePackage() + ".";
        layout.buildArchetypeModels(d.getBasePackage()).forEach((name, model) -> {
            String fullPkg = model.packageName();
            String subPath;
            if (fullPkg.startsWith(basePackagePrefix)) {
                subPath = fullPkg.substring(basePackagePrefix.length()).replace('.', '/');
            } else if (fullPkg.equals(d.getBasePackage())) {
                subPath = "";
            } else {
                subPath = fullPkg.replace('.', '/');
            }
            tokens.put(name + "SubPath", subPath);
        });
    }
}
