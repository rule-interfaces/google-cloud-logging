public import Coder
public import Google_CloudLogging_Contracts_2
public import IETF_RFC_3339

extension Google.CloudLogging.Path.Project {
    public struct Metrics: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let projectId: String
    }
}

extension Google.CloudLogging.Path.Project {
    public var metrics: Google.CloudLogging.Path.Project.Metrics { .init(contract: contract, projectId: projectId) }
}

extension Google.CloudLogging.Path.Project.Metrics {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLogMetricsResponse {
        try await self.contract.projects.metrics.list(
            projectId: self.projectId,
            GoogleCloudLoggingContracts2.Projects.Metrics.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        fields: String? = nil,
        bucketName: String? = nil,
        bucketOptions: Google.CloudLogging.BucketOptions? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        disabled: Bool? = nil,
        filter: String? = nil,
        labelExtractors: [String: String]? = nil,
        metricDescriptor: Google.CloudLogging.MetricDescriptor? = nil,
        name: String? = nil,
        resourceName: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        valueExtractor: String? = nil,
        version: GoogleCloudLoggingContracts2.Projects.Metrics.Request.Create.Version? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogMetric {
        try await self.contract.projects.metrics.create(
            projectId: self.projectId,
            GoogleCloudLoggingContracts2.Projects.Metrics.Request.CreateQuery(fields: fields),
            GoogleCloudLoggingContracts2.Projects.Metrics.Request.Create(
                bucketName: bucketName,
                bucketOptions: bucketOptions,
                createTime: createTime,
                description: description,
                disabled: disabled,
                filter: filter,
                labelExtractors: labelExtractors,
                metricDescriptor: metricDescriptor,
                name: name,
                resourceName: resourceName,
                updateTime: updateTime,
                valueExtractor: valueExtractor,
                version: version
            )
        )
    }
}
