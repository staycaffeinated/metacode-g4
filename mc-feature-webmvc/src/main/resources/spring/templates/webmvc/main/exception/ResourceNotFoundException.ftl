<#include "/common/Copyright.ftl">
package ${Exception.packageName()};

import java.io.Serial;

/**
 * An ResourceNotFoundException indicates the desired resource was not found.
 */
public class ResourceNotFoundException extends RuntimeException {

    @Serial
    private static final long serialVersionUID = 2377850524866118555L;

    /**
     * Default Constructor
     */
    public ResourceNotFoundException() {
        super();
    }

    /**
     * Constructor with a reason to add to the exception
     * message as explanation.
     *
     * @param reason the associated reason (optional)
     */
    public ResourceNotFoundException(String reason) {
        super(reason);
    }

    /**
    * Constructor with a reason to add to the exception
    * message as explanation, as well as a nested exception.
    *
    * @param reason the associated reason (optional)
    * @param cause  a nested exception (optional)
    */
    public ResourceNotFoundException(String reason, Throwable cause) {
        super(reason, cause);
    }
}