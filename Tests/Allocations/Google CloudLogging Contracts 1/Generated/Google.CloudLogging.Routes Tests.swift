#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_CloudLogging_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.CmekSettings.Get.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.CmekSettings.Get.route) }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Settings.Get.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Settings.Get.route) }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Exclusions.List.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Exclusions.List.route) }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Exclusions.Create.route", expected: 3) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Exclusions.Create.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Exclusions.Get.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Exclusions.Get.route) }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Exclusions.Update.route", expected: 3) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Exclusions.Update.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Exclusions.Delete.route", expected: 3) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Exclusions.Delete.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Links.List.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Links.List.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Links.Create.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Links.Create.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Links.Get.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Links.Get.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Links.Delete.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Links.Delete.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Logs.List.route", expected: 6) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Logs.List.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.List.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.List.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Create.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Create.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Get.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Get.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Update.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Update.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Delete.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Delete.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.List.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.List.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Create.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Create.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.CreateAsync.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.CreateAsync.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Get.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Get.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Update.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Update.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Delete.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Delete.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Undelete.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Undelete.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.UpdateAsync.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.UpdateAsync.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.Operations.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.Operations.Cancel.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.Operations.Get.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.Operations.Get.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.Operations.List.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.Operations.List.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.RecentQueries.List.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.RecentQueries.List.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.List.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.List.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.Create.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.Create.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.Get.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.Get.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.Update.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.Update.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.Delete.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.Delete.route)
            }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.Get.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.Get.route) }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Locations.List.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Locations.List.route) }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Logs.Delete.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Logs.Delete.route) }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Logs.List.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Logs.List.route) }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Sinks.List.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Sinks.List.route) }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Create.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Create.route) }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Get.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Get.route) }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Replace.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Replace.route) }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Update.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Update.route) }
            Self.record("GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Delete.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Delete.route) }
            Self.record("GoogleCloudLoggingContracts1.Entries.Copy.route", expected: 2) { Benchmark.consume(GoogleCloudLoggingContracts1.Entries.Copy.route) }
            Self.record("GoogleCloudLoggingContracts1.Entries.List.route", expected: 2) { Benchmark.consume(GoogleCloudLoggingContracts1.Entries.List.route) }
            Self.record("GoogleCloudLoggingContracts1.Entries.Tail.route", expected: 2) { Benchmark.consume(GoogleCloudLoggingContracts1.Entries.Tail.route) }
            Self.record("GoogleCloudLoggingContracts1.Entries.Write.route", expected: 2) { Benchmark.consume(GoogleCloudLoggingContracts1.Entries.Write.route) }
            Self.record("GoogleCloudLoggingContracts1.Exclusions.List.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts1.Exclusions.List.route) }
            Self.record("GoogleCloudLoggingContracts1.Exclusions.Create.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts1.Exclusions.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("GoogleCloudLoggingContracts1.Exclusions.Get.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts1.Exclusions.Get.route) }
            Self.record("GoogleCloudLoggingContracts1.Exclusions.Update.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts1.Exclusions.Update.route) }
            Self.record("GoogleCloudLoggingContracts1.Exclusions.Delete.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts1.Exclusions.Delete.route) }
            Self.record("GoogleCloudLoggingContracts1.Folders.CmekSettings.Get.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.Folders.CmekSettings.Get.route) }
            Self.record("GoogleCloudLoggingContracts1.Folders.Settings.Get.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Settings.Get.route) }
            Self.record("GoogleCloudLoggingContracts1.Folders.Settings.Update.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Settings.Update.route) }
            Self.record("GoogleCloudLoggingContracts1.Folders.Exclusions.List.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Exclusions.List.route) }
            Self.record("GoogleCloudLoggingContracts1.Folders.Exclusions.Create.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Exclusions.Create.route) }
            Self.record("GoogleCloudLoggingContracts1.Folders.Exclusions.Get.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Exclusions.Get.route) }
            Self.record("GoogleCloudLoggingContracts1.Folders.Exclusions.Update.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Exclusions.Update.route) }
            Self.record("GoogleCloudLoggingContracts1.Folders.Exclusions.Delete.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Exclusions.Delete.route) }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Links.List.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Links.List.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Links.Create.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Links.Create.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Links.Get.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Links.Get.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Links.Delete.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Links.Delete.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Logs.List.route", expected: 6) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Logs.List.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.List.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.List.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Create.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Create.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Get.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Get.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Update.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Update.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Delete.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Delete.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.GetIamPolicy.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.GetIamPolicy.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.SetIamPolicy.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.SetIamPolicy.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.TestIamPermissions.route", expected: 5) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.TestIamPermissions.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.Buckets.List.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.Buckets.List.route) }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Create.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Create.route) }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.Buckets.CreateAsync.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.Buckets.CreateAsync.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Get.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Get.route) }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Update.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Update.route) }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Delete.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Delete.route) }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Undelete.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Undelete.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.Buckets.UpdateAsync.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.Buckets.UpdateAsync.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.List.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.List.route) }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Create.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Create.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Get.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Get.route) }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Update.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Update.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Delete.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Delete.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.Operations.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.Operations.Cancel.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.Operations.Get.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.Operations.Get.route) }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.Operations.List.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.Operations.List.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.RecentQueries.List.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.RecentQueries.List.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.SavedQueries.List.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.SavedQueries.List.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.SavedQueries.Create.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.SavedQueries.Create.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.SavedQueries.Get.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.SavedQueries.Get.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.SavedQueries.Update.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.SavedQueries.Update.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.SavedQueries.Delete.route", expected: 4) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.SavedQueries.Delete.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.Get.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.Get.route) }
            Self.record("GoogleCloudLoggingContracts1.Folders.Locations.List.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Locations.List.route) }
            Self.record("GoogleCloudLoggingContracts1.Folders.Logs.Delete.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Logs.Delete.route) }
            Self.record("GoogleCloudLoggingContracts1.Folders.Logs.List.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Logs.List.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("GoogleCloudLoggingContracts1.Folders.Sinks.List.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Sinks.List.route) }
            Self.record("GoogleCloudLoggingContracts1.Folders.Sinks.Create.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Sinks.Create.route) }
            Self.record("GoogleCloudLoggingContracts1.Folders.Sinks.Get.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Sinks.Get.route) }
            Self.record("GoogleCloudLoggingContracts1.Folders.Sinks.Replace.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Sinks.Replace.route) }
            Self.record("GoogleCloudLoggingContracts1.Folders.Sinks.Update.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Sinks.Update.route) }
            Self.record("GoogleCloudLoggingContracts1.Folders.Sinks.Delete.route", expected: 3) { Benchmark.consume(GoogleCloudLoggingContracts1.Folders.Sinks.Delete.route) }
            Self.record("GoogleCloudLoggingContracts1.Locations.Buckets.Links.List.route", expected: 6) { Benchmark.consume(GoogleCloudLoggingContracts1.Locations.Buckets.Links.List.route) }
            Self.record("GoogleCloudLoggingContracts1.Locations.Buckets.Links.Create.route", expected: 6) { Benchmark.consume(GoogleCloudLoggingContracts1.Locations.Buckets.Links.Create.route) }
            Self.record("GoogleCloudLoggingContracts1.Locations.Buckets.Links.Get.route", expected: 6) { Benchmark.consume(GoogleCloudLoggingContracts1.Locations.Buckets.Links.Get.route) }
            Self.record("GoogleCloudLoggingContracts1.Locations.Buckets.Links.Delete.route", expected: 6) { Benchmark.consume(GoogleCloudLoggingContracts1.Locations.Buckets.Links.Delete.route) }
            Self.record("GoogleCloudLoggingContracts1.Locations.Buckets.Views.List.route", expected: 6) { Benchmark.consume(GoogleCloudLoggingContracts1.Locations.Buckets.Views.List.route) }
            Self.record("GoogleCloudLoggingContracts1.Locations.Buckets.Views.Create.route", expected: 6) { Benchmark.consume(GoogleCloudLoggingContracts1.Locations.Buckets.Views.Create.route) }
            Self.record("GoogleCloudLoggingContracts1.Locations.Buckets.Views.Get.route", expected: 6) { Benchmark.consume(GoogleCloudLoggingContracts1.Locations.Buckets.Views.Get.route) }
            Self.record("GoogleCloudLoggingContracts1.Locations.Buckets.Views.Update.route", expected: 6) { Benchmark.consume(GoogleCloudLoggingContracts1.Locations.Buckets.Views.Update.route) }
            Self.record("GoogleCloudLoggingContracts1.Locations.Buckets.Views.Delete.route", expected: 6) { Benchmark.consume(GoogleCloudLoggingContracts1.Locations.Buckets.Views.Delete.route) }
            Self.record("GoogleCloudLoggingContracts1.Locations.Buckets.Views.GetIamPolicy.route", expected: 6) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Locations.Buckets.Views.GetIamPolicy.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Locations.Buckets.Views.SetIamPolicy.route", expected: 6) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Locations.Buckets.Views.SetIamPolicy.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Locations.Buckets.Views.TestIamPermissions.route", expected: 6) {
                Benchmark.consume(GoogleCloudLoggingContracts1.Locations.Buckets.Views.TestIamPermissions.route)
            }
            Self.record("GoogleCloudLoggingContracts1.Locations.Buckets.List.route", expected: 5) { Benchmark.consume(GoogleCloudLoggingContracts1.Locations.Buckets.List.route) }
            Self.record("GoogleCloudLoggingContracts1.Locations.Buckets.Create.route", expected: 5) { Benchmark.consume(GoogleCloudLoggingContracts1.Locations.Buckets.Create.route) }
            Self.record("GoogleCloudLoggingContracts1.Locations.Buckets.CreateAsync.route", expected: 5) { Benchmark.consume(GoogleCloudLoggingContracts1.Locations.Buckets.CreateAsync.route) }
            Self.record("GoogleCloudLoggingContracts1.Locations.Buckets.Get.route", expected: 5) { Benchmark.consume(GoogleCloudLoggingContracts1.Locations.Buckets.Get.route) }
            Self.record("GoogleCloudLoggingContracts1.Locations.Buckets.Update.route", expected: 5) { Benchmark.consume(GoogleCloudLoggingContracts1.Locations.Buckets.Update.route) }
            Self.record("GoogleCloudLoggingContracts1.Locations.Buckets.Delete.route", expected: 5) { Benchmark.consume(GoogleCloudLoggingContracts1.Locations.Buckets.Delete.route) }
            Self.record("GoogleCloudLoggingContracts1.Locations.Buckets.Undelete.route", expected: 5) { Benchmark.consume(GoogleCloudLoggingContracts1.Locations.Buckets.Undelete.route) }
            Self.record("GoogleCloudLoggingContracts1.Locations.Buckets.UpdateAsync.route", expected: 5) { Benchmark.consume(GoogleCloudLoggingContracts1.Locations.Buckets.UpdateAsync.route) }
            Self.record("GoogleCloudLoggingContracts1.Locations.Operations.Cancel.route", expected: 5) { Benchmark.consume(GoogleCloudLoggingContracts1.Locations.Operations.Cancel.route) }
            Self.record("GoogleCloudLoggingContracts1.Locations.Operations.Get.route", expected: 5) { Benchmark.consume(GoogleCloudLoggingContracts1.Locations.Operations.Get.route) }
            Self.record("GoogleCloudLoggingContracts1.Locations.Operations.List.route", expected: 5) { Benchmark.consume(GoogleCloudLoggingContracts1.Locations.Operations.List.route) }
            Self.record("GoogleCloudLoggingContracts1.Locations.Get.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts1.Locations.Get.route) }
            Self.record("GoogleCloudLoggingContracts1.Locations.List.route", expected: 4) { Benchmark.consume(GoogleCloudLoggingContracts1.Locations.List.route) }
        }
    }
#endif
