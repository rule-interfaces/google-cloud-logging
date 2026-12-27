import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BigQueryDataset: Hashable, Sendable, JSON.Coded {
        @Named("datasetId")
        public var datasetId: String?

        public init(datasetId: String? = nil) {
            self.datasetId = datasetId
        }
    }
}
