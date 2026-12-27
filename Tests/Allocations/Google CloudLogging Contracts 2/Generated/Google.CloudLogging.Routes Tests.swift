#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_CloudLogging_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GoogleCloudLoggingContracts2.Logs.Delete.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts2.Logs.Delete.route) }
            Self.record("GoogleCloudLoggingContracts2.Logs.List.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts2.Logs.List.route) }
            Self.record("GoogleCloudLoggingContracts2.MonitoredResourceDescriptors.List.route", expected: 3) {
                Benchmark.consume(GoogleCloudLoggingContracts2.MonitoredResourceDescriptors.List.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.CmekSettings.Get.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.CmekSettings.Get.route) }
            Self.record("GoogleCloudLoggingContracts2.Organizations.CmekSettings.Update.route", expected: 3) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.CmekSettings.Update.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Settings.Get.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Settings.Get.route) }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Settings.Update.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Settings.Update.route) }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Exclusions.List.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Exclusions.List.route) }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Exclusions.Create.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Exclusions.Create.route) }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Exclusions.Get.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Exclusions.Get.route) }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Exclusions.Update.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Exclusions.Update.route) }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Exclusions.Delete.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Exclusions.Delete.route) }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Links.List.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Links.List.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Links.Create.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Links.Create.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Links.Get.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Links.Get.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Links.Delete.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Links.Delete.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Logs.List.route", expected: 6) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Logs.List.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.List.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.List.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Create.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Create.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Get.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Get.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Update.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Update.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Delete.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Delete.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.GetIamPolicy.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.GetIamPolicy.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.SetIamPolicy.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.SetIamPolicy.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.TestIamPermissions.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.TestIamPermissions.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.List.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.List.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Create.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Create.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.CreateAsync.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.CreateAsync.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Get.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Get.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Update.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Update.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Delete.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Delete.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Undelete.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Undelete.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.UpdateAsync.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.UpdateAsync.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes.List.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes.List.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes.Create.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes.Create.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes.Get.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes.Get.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes.Update.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes.Update.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes.Delete.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes.Delete.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.Operations.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.Operations.Cancel.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.Operations.Get.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.Operations.Get.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.Operations.List.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.Operations.List.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.RecentQueries.List.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.RecentQueries.List.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.List.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.List.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Create.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Create.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Get.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Get.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Update.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Update.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Delete.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Delete.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.Get.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.Get.route) }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Locations.List.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Locations.List.route) }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Logs.Delete.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Logs.Delete.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("GoogleCloudLoggingContracts2.Organizations.Logs.List.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Logs.List.route) }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Sinks.List.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Sinks.List.route) }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Sinks.Create.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Sinks.Create.route) }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Sinks.Get.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Sinks.Get.route) }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Sinks.Replace.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Sinks.Replace.route) }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Sinks.Update.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Sinks.Update.route) }
            Self.record("GoogleCloudLoggingContracts2.Organizations.Sinks.Delete.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Organizations.Sinks.Delete.route) }
            Self.record("GoogleCloudLoggingContracts2.Projects.CmekSettings.Get.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Projects.CmekSettings.Get.route) }
            Self.record("GoogleCloudLoggingContracts2.Projects.Settings.Get.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Settings.Get.route) }
            Self.record("GoogleCloudLoggingContracts2.Projects.Exclusions.List.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Exclusions.List.route) }
            Self.record("GoogleCloudLoggingContracts2.Projects.Exclusions.Create.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Exclusions.Create.route) }
            Self.record("GoogleCloudLoggingContracts2.Projects.Exclusions.Get.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Exclusions.Get.route) }
            Self.record("GoogleCloudLoggingContracts2.Projects.Exclusions.Update.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Exclusions.Update.route) }
            Self.record("GoogleCloudLoggingContracts2.Projects.Exclusions.Delete.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Exclusions.Delete.route) }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Links.List.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Links.List.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Links.Create.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Links.Create.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Links.Get.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Links.Get.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Links.Delete.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Links.Delete.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Logs.List.route", expected: 6) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Logs.List.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.List.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.List.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Create.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Create.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Get.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Get.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Update.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Update.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Delete.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Delete.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.GetIamPolicy.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.GetIamPolicy.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.SetIamPolicy.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.SetIamPolicy.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.TestIamPermissions.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.TestIamPermissions.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.Buckets.List.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.Buckets.List.route) }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Create.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Create.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.Buckets.CreateAsync.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.Buckets.CreateAsync.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Get.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Get.route) }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Update.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Update.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Delete.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Delete.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Undelete.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Undelete.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.Buckets.UpdateAsync.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.Buckets.UpdateAsync.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.LogScopes.List.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.LogScopes.List.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.LogScopes.Create.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.LogScopes.Create.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.LogScopes.Get.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.LogScopes.Get.route) }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.LogScopes.Update.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.LogScopes.Update.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.LogScopes.Delete.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.LogScopes.Delete.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.Operations.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.Operations.Cancel.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.Operations.Get.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.Operations.Get.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.Operations.List.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.Operations.List.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.RecentQueries.List.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.RecentQueries.List.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.List.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.List.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Create.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Create.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Get.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Get.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Update.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Update.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Delete.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Delete.route)
            }
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.Get.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.Get.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("GoogleCloudLoggingContracts2.Projects.Locations.List.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Locations.List.route) }
            Self.record("GoogleCloudLoggingContracts2.Projects.Logs.Delete.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Logs.Delete.route) }
            Self.record("GoogleCloudLoggingContracts2.Projects.Logs.List.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Logs.List.route) }
            Self.record("GoogleCloudLoggingContracts2.Projects.Metrics.List.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Metrics.List.route) }
            Self.record("GoogleCloudLoggingContracts2.Projects.Metrics.Create.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Metrics.Create.route) }
            Self.record("GoogleCloudLoggingContracts2.Projects.Metrics.Get.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Metrics.Get.route) }
            Self.record("GoogleCloudLoggingContracts2.Projects.Metrics.Replace.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Metrics.Replace.route) }
            Self.record("GoogleCloudLoggingContracts2.Projects.Metrics.Delete.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Metrics.Delete.route) }
            Self.record("GoogleCloudLoggingContracts2.Projects.Sinks.List.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Sinks.List.route) }
            Self.record("GoogleCloudLoggingContracts2.Projects.Sinks.Create.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Sinks.Create.route) }
            Self.record("GoogleCloudLoggingContracts2.Projects.Sinks.Get.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Sinks.Get.route) }
            Self.record("GoogleCloudLoggingContracts2.Projects.Sinks.Replace.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Sinks.Replace.route) }
            Self.record("GoogleCloudLoggingContracts2.Projects.Sinks.Update.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Sinks.Update.route) }
            Self.record("GoogleCloudLoggingContracts2.Projects.Sinks.Delete.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts2.Projects.Sinks.Delete.route) }
            Self.record("GoogleCloudLoggingContracts2.Sinks.List.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts2.Sinks.List.route) }
            Self.record("GoogleCloudLoggingContracts2.Sinks.Create.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts2.Sinks.Create.route) }
            Self.record("GoogleCloudLoggingContracts2.Sinks.Get.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts2.Sinks.Get.route) }
            Self.record("GoogleCloudLoggingContracts2.Sinks.Replace.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts2.Sinks.Replace.route) }
            Self.record("GoogleCloudLoggingContracts2.Sinks.Delete.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts2.Sinks.Delete.route) }
            Self.record("GoogleCloudLoggingContracts2.CmekSettings.Get.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts2.CmekSettings.Get.route) }
            Self.record("GoogleCloudLoggingContracts2.CmekSettings.Update.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts2.CmekSettings.Update.route) }
            Self.record("GoogleCloudLoggingContracts2.Settings.Get.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts2.Settings.Get.route) }
            Self.record("GoogleCloudLoggingContracts2.Settings.Update.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts2.Settings.Update.route) }
        }
    }
#endif
