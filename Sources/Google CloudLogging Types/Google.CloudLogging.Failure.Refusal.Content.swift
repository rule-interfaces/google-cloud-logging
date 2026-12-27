import JSON
import JSON_Macros

extension Google.CloudLogging.Failure.Refusal {
    @Coded
    struct Content: JSON.Coded {
        var error: Google.CloudLogging.Failure.Explanation
    }
}
