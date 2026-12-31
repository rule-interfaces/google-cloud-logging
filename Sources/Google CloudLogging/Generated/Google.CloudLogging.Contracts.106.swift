public import Coder
public import Google_CloudLogging_Contracts_2
public import IETF_RFC_3339

extension Google.CloudLogging.Path.Project {
    public struct Metric: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let projectId: String
        package let metricId: String
    }
}

extension Google.CloudLogging.Path.Project {
    public func metric(_ metricId: String) -> Google.CloudLogging.Path.Project.Metric { .init(contract: contract, projectId: projectId, metricId: metricId) }
}

extension Google.CloudLogging.Path.Project.Metric {
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogMetric {
        try await self.contract.projects.metrics.get(projectId: self.projectId, metricId: self.metricId, GoogleCloudLoggingContracts2.Projects.Metrics.Request.GetQuery(fields: fields))
    }

    public func replace(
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
        version: GoogleCloudLoggingContracts2.Projects.Metrics.Request.Replace.Version? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogMetric {
        try await self.contract.projects.metrics.replace(
            projectId: self.projectId,
            metricId: self.metricId,
            GoogleCloudLoggingContracts2.Projects.Metrics.Request.ReplaceQuery(fields: fields),
            GoogleCloudLoggingContracts2.Projects.Metrics.Request.Replace(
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

    public func delete() async throws(Google.CloudLogging.Failure) { try await self.contract.projects.metrics.delete(projectId: self.projectId, metricId: self.metricId) }
}
