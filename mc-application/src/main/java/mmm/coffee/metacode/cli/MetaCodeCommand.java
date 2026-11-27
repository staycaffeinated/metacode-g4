package mmm.coffee.metacode.cli;

import org.springframework.stereotype.Component;
import picocli.CommandLine;

@Component
@CommandLine.Command(
        name = "metacode",
        subcommands = {CreateCommand.class, CommandLine.HelpCommand.class},
        versionProvider = VersionProvider.class,
        description = "MetaCode - Spring project code generator")
@SuppressWarnings({"java:S106" // We want output to go to System.out
})
public class MetaCodeCommand implements Runnable {

    @CommandLine.Option(
            names = {"-v", "--version"},
            versionHelp = true,
            description = "Print version info and exit")
    boolean versionRequested;

    @CommandLine.Option(
            names = {"-h", "--help"},
            usageHelp = true,
            description = "Show this help message and exit")
    boolean helpRequested;

    @Override
    public void run() {
        CommandLine.usage(this, System.out);
    }
}
