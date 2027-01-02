# google-cloud-logging

An unofficial interface for the Google API. Not affiliated with or endorsed by Google.

Google's Cloud Logging API as one typed Swift interface.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/google-cloud-logging", branch: "main")`
- `.product(name: "Google CloudLogging", package: "google-cloud-logging")`
- `.product(name: "Google CloudLogging HTTP Client", package: "google-cloud-logging")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Google CloudLogging Test Support", package: "google-cloud-logging")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Start

The client takes an access token. A server signs in with the key file of a service account, through the product `Google Identity Service` (trait `Service`); `http` is an `HTTP.Client`, and the session asks for a new token before the old one ends, so ask it for `access()` before each use:

```swift
let account = try Google.Identity.Service.Account(file: file)
let session = Google.Identity.Service.Session(
    account,
    scope: "https://www.googleapis.com/auth/logging.write",
    over: Google.Identity.Tokens(over: Google.Identity.client(over: http)),
    clock: Clock.Wall { Time.Instant.realtime() }
)
let logging = Google.CloudLogging.API(over: try Google.CloudLogging.client(access: try await session.access(), over: http))
```

A program that runs at Google needs no key: `Google.Identity.Service.Session(over: Google.Identity.Metadata(over: Google.Identity.client(over: http)), clock: clock)`.

`swift run --traits Generator "Google CloudLogging Generator" generate` writes the files again, and `coverage` in its place lists what is missing.

## Products

- `Google CloudLogging` (library)
- `Google CloudLogging HTTP Client` (library)
- `Google CloudLogging Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Google_CloudLogging

- `Google.CloudLogging.API` (typealias)
- `Google.CloudLogging.Path` (struct)
- `Google.CloudLogging.Path.BillingAccount` (struct)
- `Google.CloudLogging.Path.BillingAccount.CmekSettings` (struct)
- `Google.CloudLogging.Path.BillingAccount.Exclusion` (struct)
- `Google.CloudLogging.Path.BillingAccount.Exclusions` (struct)
- `Google.CloudLogging.Path.BillingAccount.Location` (struct)
- `Google.CloudLogging.Path.BillingAccount.Location.Bucket` (struct)
- `Google.CloudLogging.Path.BillingAccount.Location.Bucket.Link` (struct)
- `Google.CloudLogging.Path.BillingAccount.Location.Bucket.Links` (struct)
- `Google.CloudLogging.Path.BillingAccount.Location.Bucket.View` (struct)
- `Google.CloudLogging.Path.BillingAccount.Location.Bucket.View.Logs` (struct)
- `Google.CloudLogging.Path.BillingAccount.Location.Bucket.Views` (struct)
- `Google.CloudLogging.Path.BillingAccount.Location.Buckets` (struct)
- `Google.CloudLogging.Path.BillingAccount.Location.Operation` (struct)
- `Google.CloudLogging.Path.BillingAccount.Location.Operations` (struct)
- `Google.CloudLogging.Path.BillingAccount.Location.RecentQueries` (struct)
- `Google.CloudLogging.Path.BillingAccount.Location.SavedQueries` (struct)
- `Google.CloudLogging.Path.BillingAccount.Location.SavedQuery` (struct)
- `Google.CloudLogging.Path.BillingAccount.Locations` (struct)
- `Google.CloudLogging.Path.BillingAccount.Log` (struct)
- `Google.CloudLogging.Path.BillingAccount.Logs` (struct)
- `Google.CloudLogging.Path.BillingAccount.Settings` (struct)
- `Google.CloudLogging.Path.BillingAccount.Sink` (struct)
- `Google.CloudLogging.Path.BillingAccount.Sinks` (struct)
- `Google.CloudLogging.Path.BillingAccounts` (struct)
- `Google.CloudLogging.Path.Entries` (struct)
- `Google.CloudLogging.Path.Folder` (struct)
- `Google.CloudLogging.Path.Folder.CmekSettings` (struct)
- `Google.CloudLogging.Path.Folder.Exclusion` (struct)
- `Google.CloudLogging.Path.Folder.Exclusions` (struct)
- `Google.CloudLogging.Path.Folder.Location` (struct)
- `Google.CloudLogging.Path.Folder.Location.Bucket` (struct)
- `Google.CloudLogging.Path.Folder.Location.Bucket.Link` (struct)
- `Google.CloudLogging.Path.Folder.Location.Bucket.Links` (struct)
- `Google.CloudLogging.Path.Folder.Location.Bucket.View` (struct)
- `Google.CloudLogging.Path.Folder.Location.Bucket.View.Logs` (struct)
- `Google.CloudLogging.Path.Folder.Location.Bucket.Views` (struct)
- `Google.CloudLogging.Path.Folder.Location.Buckets` (struct)
- `Google.CloudLogging.Path.Folder.Location.LogScope` (struct)
- `Google.CloudLogging.Path.Folder.Location.LogScopes` (struct)
- `Google.CloudLogging.Path.Folder.Location.Operation` (struct)
- `Google.CloudLogging.Path.Folder.Location.Operations` (struct)
- `Google.CloudLogging.Path.Folder.Location.RecentQueries` (struct)
- `Google.CloudLogging.Path.Folder.Location.SavedQueries` (struct)
- `Google.CloudLogging.Path.Folder.Location.SavedQuery` (struct)
- `Google.CloudLogging.Path.Folder.Locations` (struct)
- `Google.CloudLogging.Path.Folder.Log` (struct)
- `Google.CloudLogging.Path.Folder.Logs` (struct)
- `Google.CloudLogging.Path.Folder.Settings` (struct)
- `Google.CloudLogging.Path.Folder.Sink` (struct)
- `Google.CloudLogging.Path.Folder.Sinks` (struct)
- `Google.CloudLogging.Path.Folders` (struct)
- `Google.CloudLogging.Path.MonitoredResourceDescriptors` (struct)
- `Google.CloudLogging.Path.Organization` (struct)
- `Google.CloudLogging.Path.Organization.CmekSettings` (struct)
- `Google.CloudLogging.Path.Organization.Exclusion` (struct)
- `Google.CloudLogging.Path.Organization.Exclusions` (struct)
- `Google.CloudLogging.Path.Organization.Location` (struct)
- `Google.CloudLogging.Path.Organization.Location.Bucket` (struct)
- `Google.CloudLogging.Path.Organization.Location.Bucket.Link` (struct)
- `Google.CloudLogging.Path.Organization.Location.Bucket.Links` (struct)
- `Google.CloudLogging.Path.Organization.Location.Bucket.View` (struct)
- `Google.CloudLogging.Path.Organization.Location.Bucket.View.Logs` (struct)
- `Google.CloudLogging.Path.Organization.Location.Bucket.Views` (struct)
- `Google.CloudLogging.Path.Organization.Location.Buckets` (struct)
- `Google.CloudLogging.Path.Organization.Location.LogScope` (struct)
- `Google.CloudLogging.Path.Organization.Location.LogScopes` (struct)
- `Google.CloudLogging.Path.Organization.Location.Operation` (struct)
- `Google.CloudLogging.Path.Organization.Location.Operations` (struct)
- `Google.CloudLogging.Path.Organization.Location.RecentQueries` (struct)
- `Google.CloudLogging.Path.Organization.Location.SavedQueries` (struct)
- `Google.CloudLogging.Path.Organization.Location.SavedQuery` (struct)
- `Google.CloudLogging.Path.Organization.Locations` (struct)
- `Google.CloudLogging.Path.Organization.Log` (struct)
- `Google.CloudLogging.Path.Organization.Logs` (struct)
- `Google.CloudLogging.Path.Organization.Settings` (struct)
- `Google.CloudLogging.Path.Organization.Sink` (struct)
- `Google.CloudLogging.Path.Organization.Sinks` (struct)
- `Google.CloudLogging.Path.Organizations` (struct)
- `Google.CloudLogging.Path.Parent` (struct)
- `Google.CloudLogging.Path.Parent.CmekSettings` (struct)
- `Google.CloudLogging.Path.Parent.Exclusion` (struct)
- `Google.CloudLogging.Path.Parent.Exclusions` (struct)
- `Google.CloudLogging.Path.Parent.Location` (struct)
- `Google.CloudLogging.Path.Parent.Location.Bucket` (struct)
- `Google.CloudLogging.Path.Parent.Location.Bucket.Link` (struct)
- `Google.CloudLogging.Path.Parent.Location.Bucket.Links` (struct)
- `Google.CloudLogging.Path.Parent.Location.Bucket.View` (struct)
- `Google.CloudLogging.Path.Parent.Location.Bucket.Views` (struct)
- `Google.CloudLogging.Path.Parent.Location.Buckets` (struct)
- `Google.CloudLogging.Path.Parent.Location.Operation` (struct)
- `Google.CloudLogging.Path.Parent.Location.Operations` (struct)
- `Google.CloudLogging.Path.Parent.Locations` (struct)
- `Google.CloudLogging.Path.Parent.Log` (struct)
- `Google.CloudLogging.Path.Parent.Logs` (struct)
- `Google.CloudLogging.Path.Parent.Settings` (struct)
- `Google.CloudLogging.Path.Parent.Sink` (struct)
- `Google.CloudLogging.Path.Parent.Sinks` (struct)
- `Google.CloudLogging.Path.Project` (struct)
- `Google.CloudLogging.Path.Project.CmekSettings` (struct)
- `Google.CloudLogging.Path.Project.Exclusion` (struct)
- `Google.CloudLogging.Path.Project.Exclusions` (struct)
- `Google.CloudLogging.Path.Project.Location` (struct)
- `Google.CloudLogging.Path.Project.Location.Bucket` (struct)
- `Google.CloudLogging.Path.Project.Location.Bucket.Link` (struct)
- `Google.CloudLogging.Path.Project.Location.Bucket.Links` (struct)
- `Google.CloudLogging.Path.Project.Location.Bucket.View` (struct)
- `Google.CloudLogging.Path.Project.Location.Bucket.View.Logs` (struct)
- `Google.CloudLogging.Path.Project.Location.Bucket.Views` (struct)
- `Google.CloudLogging.Path.Project.Location.Buckets` (struct)
- `Google.CloudLogging.Path.Project.Location.LogScope` (struct)
- `Google.CloudLogging.Path.Project.Location.LogScopes` (struct)
- `Google.CloudLogging.Path.Project.Location.Operation` (struct)
- `Google.CloudLogging.Path.Project.Location.Operations` (struct)
- `Google.CloudLogging.Path.Project.Location.RecentQueries` (struct)
- `Google.CloudLogging.Path.Project.Location.SavedQueries` (struct)
- `Google.CloudLogging.Path.Project.Location.SavedQuery` (struct)
- `Google.CloudLogging.Path.Project.Locations` (struct)
- `Google.CloudLogging.Path.Project.Log` (struct)
- `Google.CloudLogging.Path.Project.Logs` (struct)
- `Google.CloudLogging.Path.Project.Metric` (struct)
- `Google.CloudLogging.Path.Project.Metrics` (struct)
- `Google.CloudLogging.Path.Project.Settings` (struct)
- `Google.CloudLogging.Path.Project.Sink` (struct)
- `Google.CloudLogging.Path.Project.Sinks` (struct)
- `Google.CloudLogging.Path.Projects` (struct)
- `GoogleCloudLoggingContracts` (enum)
- `GoogleCloudLoggingContracts.API` (struct)
- `GoogleCloudLoggingContracts.API.BillingAccounts` (typealias)
- `GoogleCloudLoggingContracts.API.CmekSettings` (typealias)
- `GoogleCloudLoggingContracts.API.Entries` (typealias)
- `GoogleCloudLoggingContracts.API.Exclusions` (typealias)
- `GoogleCloudLoggingContracts.API.Folders` (typealias)
- `GoogleCloudLoggingContracts.API.Interface` (protocol)
- `GoogleCloudLoggingContracts.API.Locations` (typealias)
- `GoogleCloudLoggingContracts.API.Logs` (typealias)
- `GoogleCloudLoggingContracts.API.MonitoredResourceDescriptors` (typealias)
- `GoogleCloudLoggingContracts.API.Organizations` (typealias)
- `GoogleCloudLoggingContracts.API.Projects` (typealias)
- `GoogleCloudLoggingContracts.API.Settings` (typealias)
- `GoogleCloudLoggingContracts.API.Sinks` (typealias)

### Google_CloudLogging_Contracts_1

- `GoogleCloudLoggingContracts1` (enum)
- `GoogleCloudLoggingContracts1.BillingAccounts` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.CmekSettings` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.CmekSettings.Interface` (protocol)
- `GoogleCloudLoggingContracts1.BillingAccounts.Exclusions` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Exclusions.Interface` (protocol)
- `GoogleCloudLoggingContracts1.BillingAccounts.Exclusions.Request` (enum)
- `GoogleCloudLoggingContracts1.BillingAccounts.Exclusions.Request.Create` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Exclusions.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Exclusions.Request.Update` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Exclusions.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Interface` (protocol)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Interface` (protocol)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Links` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Links.Interface` (protocol)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Links.Request` (enum)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Links.Request.Create` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Links.Request.Create.LifecycleState` (enum)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Links.Request.CreateQuery` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Links.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Request` (enum)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Request.Create` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Request.Create.LifecycleState` (enum)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Request.CreateAsync` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Request.CreateAsync.LifecycleState` (enum)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Request.CreateAsyncQuery` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Request.CreateQuery` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Request.Update` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Request.Update.LifecycleState` (enum)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Request.UpdateAsync` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Request.UpdateAsync.LifecycleState` (enum)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Request.UpdateAsyncQuery` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Interface` (protocol)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Logs` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Logs.Interface` (protocol)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Logs.Request` (enum)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Logs.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Request` (enum)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Request.Create` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Request.CreateQuery` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Request.Update` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Interface` (protocol)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Operations` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Operations.Interface` (protocol)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Operations.Request` (enum)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Operations.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.RecentQueries` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.RecentQueries.Interface` (protocol)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.RecentQueries.Request` (enum)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.RecentQueries.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Request` (enum)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.Interface` (protocol)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.Request` (enum)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.Request.Create` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.Request.Create.Visibility` (enum)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.Request.CreateQuery` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.Request.Update` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.Request.Update.Visibility` (enum)
- `GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Logs` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Logs.Interface` (protocol)
- `GoogleCloudLoggingContracts1.BillingAccounts.Logs.Request` (enum)
- `GoogleCloudLoggingContracts1.BillingAccounts.Logs.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Settings` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Settings.Interface` (protocol)
- `GoogleCloudLoggingContracts1.BillingAccounts.Sinks` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Interface` (protocol)
- `GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request` (enum)
- `GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Create` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Create.OutputVersionFormat` (enum)
- `GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.CreateQuery` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Replace` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Replace.OutputVersionFormat` (enum)
- `GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.ReplaceQuery` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Update` (struct)
- `GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Update.OutputVersionFormat` (enum)
- `GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts1.Entries` (struct)
- `GoogleCloudLoggingContracts1.Entries.Interface` (protocol)
- `GoogleCloudLoggingContracts1.Entries.Request` (enum)
- `GoogleCloudLoggingContracts1.Entries.Request.Copy` (struct)
- `GoogleCloudLoggingContracts1.Entries.Request.List` (struct)
- `GoogleCloudLoggingContracts1.Entries.Request.Tail` (struct)
- `GoogleCloudLoggingContracts1.Entries.Request.Write` (struct)
- `GoogleCloudLoggingContracts1.Exclusions` (struct)
- `GoogleCloudLoggingContracts1.Exclusions.Interface` (protocol)
- `GoogleCloudLoggingContracts1.Exclusions.Request` (enum)
- `GoogleCloudLoggingContracts1.Exclusions.Request.Create` (struct)
- `GoogleCloudLoggingContracts1.Exclusions.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.Exclusions.Request.Update` (struct)
- `GoogleCloudLoggingContracts1.Exclusions.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders` (struct)
- `GoogleCloudLoggingContracts1.Folders.CmekSettings` (struct)
- `GoogleCloudLoggingContracts1.Folders.CmekSettings.Interface` (protocol)
- `GoogleCloudLoggingContracts1.Folders.Exclusions` (struct)
- `GoogleCloudLoggingContracts1.Folders.Exclusions.Interface` (protocol)
- `GoogleCloudLoggingContracts1.Folders.Exclusions.Request` (enum)
- `GoogleCloudLoggingContracts1.Folders.Exclusions.Request.Create` (struct)
- `GoogleCloudLoggingContracts1.Folders.Exclusions.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders.Exclusions.Request.Update` (struct)
- `GoogleCloudLoggingContracts1.Folders.Exclusions.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders.Interface` (protocol)
- `GoogleCloudLoggingContracts1.Folders.Locations` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Interface` (protocol)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Links` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Links.Interface` (protocol)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Links.Request` (enum)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Links.Request.Create` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Links.Request.Create.LifecycleState` (enum)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Links.Request.CreateQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Links.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Request` (enum)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Request.Create` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Request.Create.LifecycleState` (enum)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Request.CreateAsync` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Request.CreateAsync.LifecycleState` (enum)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Request.CreateAsyncQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Request.CreateQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Request.Update` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Request.Update.LifecycleState` (enum)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Request.UpdateAsync` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Request.UpdateAsync.LifecycleState` (enum)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Request.UpdateAsyncQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Interface` (protocol)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Logs` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Logs.Interface` (protocol)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Logs.Request` (enum)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Logs.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Request` (enum)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Request.Create` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Request.CreateQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Request.GetIamPolicy` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Request.SetIamPolicy` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Request.TestIamPermissions` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Request.Update` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Interface` (protocol)
- `GoogleCloudLoggingContracts1.Folders.Locations.LogScopes` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Interface` (protocol)
- `GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request` (enum)
- `GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request.Create` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request.CreateQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request.Update` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Operations` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Operations.Interface` (protocol)
- `GoogleCloudLoggingContracts1.Folders.Locations.Operations.Request` (enum)
- `GoogleCloudLoggingContracts1.Folders.Locations.Operations.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.RecentQueries` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.RecentQueries.Interface` (protocol)
- `GoogleCloudLoggingContracts1.Folders.Locations.RecentQueries.Request` (enum)
- `GoogleCloudLoggingContracts1.Folders.Locations.RecentQueries.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.Request` (enum)
- `GoogleCloudLoggingContracts1.Folders.Locations.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.SavedQueries` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.SavedQueries.Interface` (protocol)
- `GoogleCloudLoggingContracts1.Folders.Locations.SavedQueries.Request` (enum)
- `GoogleCloudLoggingContracts1.Folders.Locations.SavedQueries.Request.Create` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.SavedQueries.Request.Create.Visibility` (enum)
- `GoogleCloudLoggingContracts1.Folders.Locations.SavedQueries.Request.CreateQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.SavedQueries.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.SavedQueries.Request.Update` (struct)
- `GoogleCloudLoggingContracts1.Folders.Locations.SavedQueries.Request.Update.Visibility` (enum)
- `GoogleCloudLoggingContracts1.Folders.Locations.SavedQueries.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders.Logs` (struct)
- `GoogleCloudLoggingContracts1.Folders.Logs.Interface` (protocol)
- `GoogleCloudLoggingContracts1.Folders.Logs.Request` (enum)
- `GoogleCloudLoggingContracts1.Folders.Logs.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders.Settings` (struct)
- `GoogleCloudLoggingContracts1.Folders.Settings.Interface` (protocol)
- `GoogleCloudLoggingContracts1.Folders.Settings.Request` (enum)
- `GoogleCloudLoggingContracts1.Folders.Settings.Request.Update` (struct)
- `GoogleCloudLoggingContracts1.Folders.Settings.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders.Sinks` (struct)
- `GoogleCloudLoggingContracts1.Folders.Sinks.Interface` (protocol)
- `GoogleCloudLoggingContracts1.Folders.Sinks.Request` (enum)
- `GoogleCloudLoggingContracts1.Folders.Sinks.Request.Create` (struct)
- `GoogleCloudLoggingContracts1.Folders.Sinks.Request.Create.OutputVersionFormat` (enum)
- `GoogleCloudLoggingContracts1.Folders.Sinks.Request.CreateQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders.Sinks.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders.Sinks.Request.Replace` (struct)
- `GoogleCloudLoggingContracts1.Folders.Sinks.Request.Replace.OutputVersionFormat` (enum)
- `GoogleCloudLoggingContracts1.Folders.Sinks.Request.ReplaceQuery` (struct)
- `GoogleCloudLoggingContracts1.Folders.Sinks.Request.Update` (struct)
- `GoogleCloudLoggingContracts1.Folders.Sinks.Request.Update.OutputVersionFormat` (enum)
- `GoogleCloudLoggingContracts1.Folders.Sinks.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts1.Locations` (struct)
- `GoogleCloudLoggingContracts1.Locations.Buckets` (struct)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Interface` (protocol)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Links` (struct)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Links.Interface` (protocol)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request` (enum)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request.Create` (struct)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request.Create.LifecycleState` (enum)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request.CreateQuery` (struct)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Request` (enum)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Request.Create` (struct)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Request.Create.LifecycleState` (enum)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Request.CreateAsync` (struct)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Request.CreateAsync.LifecycleState` (enum)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Request.CreateAsyncQuery` (struct)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Request.CreateQuery` (struct)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Request.Update` (struct)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Request.Update.LifecycleState` (enum)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Request.UpdateAsync` (struct)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Request.UpdateAsync.LifecycleState` (enum)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Request.UpdateAsyncQuery` (struct)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Views` (struct)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Views.Interface` (protocol)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Views.Request` (enum)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Views.Request.Create` (struct)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Views.Request.CreateQuery` (struct)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Views.Request.GetIamPolicy` (struct)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Views.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Views.Request.SetIamPolicy` (struct)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Views.Request.TestIamPermissions` (struct)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Views.Request.Update` (struct)
- `GoogleCloudLoggingContracts1.Locations.Buckets.Views.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts1.Locations.Interface` (protocol)
- `GoogleCloudLoggingContracts1.Locations.Operations` (struct)
- `GoogleCloudLoggingContracts1.Locations.Operations.Interface` (protocol)
- `GoogleCloudLoggingContracts1.Locations.Operations.Request` (enum)
- `GoogleCloudLoggingContracts1.Locations.Operations.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts1.Locations.Request` (enum)
- `GoogleCloudLoggingContracts1.Locations.Request.ListQuery` (struct)

### Google_CloudLogging_Contracts_2

- `GoogleCloudLoggingContracts2` (enum)
- `GoogleCloudLoggingContracts2.CmekSettings` (struct)
- `GoogleCloudLoggingContracts2.CmekSettings.Interface` (protocol)
- `GoogleCloudLoggingContracts2.CmekSettings.Request` (enum)
- `GoogleCloudLoggingContracts2.CmekSettings.Request.Update` (struct)
- `GoogleCloudLoggingContracts2.CmekSettings.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts2.Logs` (struct)
- `GoogleCloudLoggingContracts2.Logs.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Logs.Request` (enum)
- `GoogleCloudLoggingContracts2.Logs.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.MonitoredResourceDescriptors` (struct)
- `GoogleCloudLoggingContracts2.MonitoredResourceDescriptors.Interface` (protocol)
- `GoogleCloudLoggingContracts2.MonitoredResourceDescriptors.Request` (enum)
- `GoogleCloudLoggingContracts2.MonitoredResourceDescriptors.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations` (struct)
- `GoogleCloudLoggingContracts2.Organizations.CmekSettings` (struct)
- `GoogleCloudLoggingContracts2.Organizations.CmekSettings.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Organizations.CmekSettings.Request` (enum)
- `GoogleCloudLoggingContracts2.Organizations.CmekSettings.Request.Update` (struct)
- `GoogleCloudLoggingContracts2.Organizations.CmekSettings.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Exclusions` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Exclusions.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Organizations.Exclusions.Request` (enum)
- `GoogleCloudLoggingContracts2.Organizations.Exclusions.Request.Create` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Exclusions.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Exclusions.Request.Update` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Exclusions.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Organizations.Locations` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Links` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Links.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Links.Request` (enum)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Links.Request.Create` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Links.Request.Create.LifecycleState` (enum)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Links.Request.CreateQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Links.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request` (enum)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.Create` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.Create.LifecycleState` (enum)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.CreateAsync` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.CreateAsync.LifecycleState` (enum)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.CreateAsyncQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.CreateQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.Update` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.Update.LifecycleState` (enum)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.UpdateAsync` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.UpdateAsync.LifecycleState` (enum)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.UpdateAsyncQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Logs` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Logs.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Logs.Request` (enum)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Logs.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request` (enum)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.Create` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.CreateQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.GetIamPolicy` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.SetIamPolicy` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.TestIamPermissions` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.Update` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes.Request` (enum)
- `GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes.Request.Create` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes.Request.CreateQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes.Request.Update` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Operations` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Operations.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Operations.Request` (enum)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Operations.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.RecentQueries` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.RecentQueries.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Organizations.Locations.RecentQueries.Request` (enum)
- `GoogleCloudLoggingContracts2.Organizations.Locations.RecentQueries.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Request` (enum)
- `GoogleCloudLoggingContracts2.Organizations.Locations.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request` (enum)
- `GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.Create` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.Create.Visibility` (enum)
- `GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.CreateQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.Update` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.Update.Visibility` (enum)
- `GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Logs` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Logs.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Organizations.Logs.Request` (enum)
- `GoogleCloudLoggingContracts2.Organizations.Logs.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Settings` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Settings.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Organizations.Settings.Request` (enum)
- `GoogleCloudLoggingContracts2.Organizations.Settings.Request.Update` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Settings.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Sinks` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Sinks.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Organizations.Sinks.Request` (enum)
- `GoogleCloudLoggingContracts2.Organizations.Sinks.Request.Create` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Sinks.Request.Create.OutputVersionFormat` (enum)
- `GoogleCloudLoggingContracts2.Organizations.Sinks.Request.CreateQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Sinks.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Sinks.Request.Replace` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Sinks.Request.Replace.OutputVersionFormat` (enum)
- `GoogleCloudLoggingContracts2.Organizations.Sinks.Request.ReplaceQuery` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Sinks.Request.Update` (struct)
- `GoogleCloudLoggingContracts2.Organizations.Sinks.Request.Update.OutputVersionFormat` (enum)
- `GoogleCloudLoggingContracts2.Organizations.Sinks.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects` (struct)
- `GoogleCloudLoggingContracts2.Projects.CmekSettings` (struct)
- `GoogleCloudLoggingContracts2.Projects.CmekSettings.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Projects.Exclusions` (struct)
- `GoogleCloudLoggingContracts2.Projects.Exclusions.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Projects.Exclusions.Request` (enum)
- `GoogleCloudLoggingContracts2.Projects.Exclusions.Request.Create` (struct)
- `GoogleCloudLoggingContracts2.Projects.Exclusions.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects.Exclusions.Request.Update` (struct)
- `GoogleCloudLoggingContracts2.Projects.Exclusions.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Projects.Locations` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Links` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Links.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Links.Request` (enum)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Links.Request.Create` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Links.Request.Create.LifecycleState` (enum)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Links.Request.CreateQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Links.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Request` (enum)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Request.Create` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Request.Create.LifecycleState` (enum)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Request.CreateAsync` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Request.CreateAsync.LifecycleState` (enum)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Request.CreateAsyncQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Request.CreateQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Request.Update` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Request.Update.LifecycleState` (enum)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Request.UpdateAsync` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Request.UpdateAsync.LifecycleState` (enum)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Request.UpdateAsyncQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Logs` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Logs.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Logs.Request` (enum)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Logs.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Request` (enum)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Request.Create` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Request.CreateQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Request.GetIamPolicy` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Request.SetIamPolicy` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Request.TestIamPermissions` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Request.Update` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Projects.Locations.LogScopes` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.LogScopes.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Projects.Locations.LogScopes.Request` (enum)
- `GoogleCloudLoggingContracts2.Projects.Locations.LogScopes.Request.Create` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.LogScopes.Request.CreateQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.LogScopes.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.LogScopes.Request.Update` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.LogScopes.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Operations` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Operations.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Projects.Locations.Operations.Request` (enum)
- `GoogleCloudLoggingContracts2.Projects.Locations.Operations.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.RecentQueries` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.RecentQueries.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Projects.Locations.RecentQueries.Request` (enum)
- `GoogleCloudLoggingContracts2.Projects.Locations.RecentQueries.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.Request` (enum)
- `GoogleCloudLoggingContracts2.Projects.Locations.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Request` (enum)
- `GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Request.Create` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Request.Create.Visibility` (enum)
- `GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Request.CreateQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Request.Update` (struct)
- `GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Request.Update.Visibility` (enum)
- `GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects.Logs` (struct)
- `GoogleCloudLoggingContracts2.Projects.Logs.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Projects.Logs.Request` (enum)
- `GoogleCloudLoggingContracts2.Projects.Logs.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects.Metrics` (struct)
- `GoogleCloudLoggingContracts2.Projects.Metrics.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Projects.Metrics.Request` (enum)
- `GoogleCloudLoggingContracts2.Projects.Metrics.Request.Create` (struct)
- `GoogleCloudLoggingContracts2.Projects.Metrics.Request.Create.Version` (enum)
- `GoogleCloudLoggingContracts2.Projects.Metrics.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects.Metrics.Request.Replace` (struct)
- `GoogleCloudLoggingContracts2.Projects.Metrics.Request.Replace.Version` (enum)
- `GoogleCloudLoggingContracts2.Projects.Settings` (struct)
- `GoogleCloudLoggingContracts2.Projects.Settings.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Projects.Sinks` (struct)
- `GoogleCloudLoggingContracts2.Projects.Sinks.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Projects.Sinks.Request` (enum)
- `GoogleCloudLoggingContracts2.Projects.Sinks.Request.Create` (struct)
- `GoogleCloudLoggingContracts2.Projects.Sinks.Request.Create.OutputVersionFormat` (enum)
- `GoogleCloudLoggingContracts2.Projects.Sinks.Request.CreateQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects.Sinks.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects.Sinks.Request.Replace` (struct)
- `GoogleCloudLoggingContracts2.Projects.Sinks.Request.Replace.OutputVersionFormat` (enum)
- `GoogleCloudLoggingContracts2.Projects.Sinks.Request.ReplaceQuery` (struct)
- `GoogleCloudLoggingContracts2.Projects.Sinks.Request.Update` (struct)
- `GoogleCloudLoggingContracts2.Projects.Sinks.Request.Update.OutputVersionFormat` (enum)
- `GoogleCloudLoggingContracts2.Projects.Sinks.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts2.Settings` (struct)
- `GoogleCloudLoggingContracts2.Settings.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Settings.Request` (enum)
- `GoogleCloudLoggingContracts2.Settings.Request.Update` (struct)
- `GoogleCloudLoggingContracts2.Settings.Request.UpdateQuery` (struct)
- `GoogleCloudLoggingContracts2.Sinks` (struct)
- `GoogleCloudLoggingContracts2.Sinks.Interface` (protocol)
- `GoogleCloudLoggingContracts2.Sinks.Request` (enum)
- `GoogleCloudLoggingContracts2.Sinks.Request.Create` (struct)
- `GoogleCloudLoggingContracts2.Sinks.Request.Create.OutputVersionFormat` (enum)
- `GoogleCloudLoggingContracts2.Sinks.Request.CreateQuery` (struct)
- `GoogleCloudLoggingContracts2.Sinks.Request.ListQuery` (struct)
- `GoogleCloudLoggingContracts2.Sinks.Request.Replace` (struct)
- `GoogleCloudLoggingContracts2.Sinks.Request.Replace.OutputVersionFormat` (enum)
- `GoogleCloudLoggingContracts2.Sinks.Request.ReplaceQuery` (struct)

### Google_CloudLogging_Test_Support

- `GoogleCloudLoggingContracts.API.Laws` (enum)

### Google_CloudLogging_Types

- `Google.CloudLogging` (enum)
- `Google.CloudLogging.AppHub` (struct)
- `Google.CloudLogging.AppHubApplication` (struct)
- `Google.CloudLogging.AppHubService` (struct)
- `Google.CloudLogging.AppHubWorkload` (struct)
- `Google.CloudLogging.BigQueryDataset` (struct)
- `Google.CloudLogging.BigQueryOptions` (struct)
- `Google.CloudLogging.Binding` (struct)
- `Google.CloudLogging.BucketOptions` (struct)
- `Google.CloudLogging.CmekSettings` (struct)
- `Google.CloudLogging.DefaultSinkConfig` (struct)
- `Google.CloudLogging.DefaultSinkConfig.Mode` (enum)
- `Google.CloudLogging.ExplicitBuckets` (struct)
- `Google.CloudLogging.ExponentialBuckets` (struct)
- `Google.CloudLogging.Expr` (struct)
- `Google.CloudLogging.Failure` (enum)
- `Google.CloudLogging.Failure.Explanation` (struct)
- `Google.CloudLogging.Failure.Refusal` (struct)
- `Google.CloudLogging.Failure.Refusal.Body` (typealias)
- `Google.CloudLogging.Failure.Refusal.Buffer` (typealias)
- `Google.CloudLogging.Failure.Refusal.Failure` (typealias)
- `Google.CloudLogging.Failure.Refusal.Input` (typealias)
- `Google.CloudLogging.Failure.Refusal.Output` (typealias)
- `Google.CloudLogging.FieldSource` (struct)
- `Google.CloudLogging.FilterExpression` (struct)
- `Google.CloudLogging.FilterExpression.Comparator` (enum)
- `Google.CloudLogging.FilterPredicate` (struct)
- `Google.CloudLogging.FilterPredicate.OperatorType` (enum)
- `Google.CloudLogging.FunctionApplication` (struct)
- `Google.CloudLogging.GetPolicyOptions` (struct)
- `Google.CloudLogging.HttpRequest` (struct)
- `Google.CloudLogging.IndexConfig` (struct)
- `Google.CloudLogging.IndexConfig.TypeValue` (enum)
- `Google.CloudLogging.LabelDescriptor` (struct)
- `Google.CloudLogging.LabelDescriptor.ValueType` (enum)
- `Google.CloudLogging.LinearBuckets` (struct)
- `Google.CloudLogging.Link` (struct)
- `Google.CloudLogging.Link.LifecycleState` (enum)
- `Google.CloudLogging.ListBucketsResponse` (struct)
- `Google.CloudLogging.ListExclusionsResponse` (struct)
- `Google.CloudLogging.ListLinksResponse` (struct)
- `Google.CloudLogging.ListLocationsResponse` (struct)
- `Google.CloudLogging.ListLogEntriesResponse` (struct)
- `Google.CloudLogging.ListLogMetricsResponse` (struct)
- `Google.CloudLogging.ListLogScopesResponse` (struct)
- `Google.CloudLogging.ListLogsResponse` (struct)
- `Google.CloudLogging.ListMonitoredResourceDescriptorsResponse` (struct)
- `Google.CloudLogging.ListOperationsResponse` (struct)
- `Google.CloudLogging.ListRecentQueriesResponse` (struct)
- `Google.CloudLogging.ListSavedQueriesResponse` (struct)
- `Google.CloudLogging.ListSinksResponse` (struct)
- `Google.CloudLogging.ListViewsResponse` (struct)
- `Google.CloudLogging.Location` (struct)
- `Google.CloudLogging.LogBucket` (struct)
- `Google.CloudLogging.LogBucket.LifecycleState` (enum)
- `Google.CloudLogging.LogEntry` (struct)
- `Google.CloudLogging.LogEntry.Severity` (enum)
- `Google.CloudLogging.LogEntryOperation` (struct)
- `Google.CloudLogging.LogEntrySourceLocation` (struct)
- `Google.CloudLogging.LogErrorGroup` (struct)
- `Google.CloudLogging.LogExclusion` (struct)
- `Google.CloudLogging.LogMetric` (struct)
- `Google.CloudLogging.LogMetric.Version` (enum)
- `Google.CloudLogging.LogScope` (struct)
- `Google.CloudLogging.LogSink` (struct)
- `Google.CloudLogging.LogSink.OutputVersionFormat` (enum)
- `Google.CloudLogging.LogSplit` (struct)
- `Google.CloudLogging.LogView` (struct)
- `Google.CloudLogging.LoggingQuery` (struct)
- `Google.CloudLogging.MetricDescriptor` (struct)
- `Google.CloudLogging.MetricDescriptor.LaunchStage` (enum)
- `Google.CloudLogging.MetricDescriptor.MetricKind` (enum)
- `Google.CloudLogging.MetricDescriptor.ValueType` (enum)
- `Google.CloudLogging.MetricDescriptorMetadata` (struct)
- `Google.CloudLogging.MetricDescriptorMetadata.LaunchStage` (enum)
- `Google.CloudLogging.MetricDescriptorMetadata.TimeSeriesResourceHierarchyLevel` (enum)
- `Google.CloudLogging.MonitoredResource` (struct)
- `Google.CloudLogging.MonitoredResourceDescriptor` (struct)
- `Google.CloudLogging.MonitoredResourceDescriptor.LaunchStage` (enum)
- `Google.CloudLogging.MonitoredResourceMetadata` (struct)
- `Google.CloudLogging.Operation` (struct)
- `Google.CloudLogging.OpsAnalyticsQuery` (struct)
- `Google.CloudLogging.Policy` (struct)
- `Google.CloudLogging.ProjectedField` (struct)
- `Google.CloudLogging.ProjectedField.Operation` (enum)
- `Google.CloudLogging.QueryBuilderConfig` (struct)
- `Google.CloudLogging.RecentQuery` (struct)
- `Google.CloudLogging.SavedQuery` (struct)
- `Google.CloudLogging.SavedQuery.Visibility` (enum)
- `Google.CloudLogging.Settings` (struct)
- `Google.CloudLogging.SortOrderParameter` (struct)
- `Google.CloudLogging.SortOrderParameter.SortOrderDirection` (enum)
- `Google.CloudLogging.Status` (struct)
- `Google.CloudLogging.SummaryField` (struct)
- `Google.CloudLogging.SuppressionInfo` (struct)
- `Google.CloudLogging.SuppressionInfo.Reason` (enum)
- `Google.CloudLogging.TailLogEntriesResponse` (struct)
- `Google.CloudLogging.TestIamPermissionsResponse` (struct)
- `Google.CloudLogging.VirtualField` (struct)
- `Google.CloudLogging.VirtualField.VirtualFieldType` (enum)

## Operations

### `GoogleCloudLoggingContracts1.BillingAccounts.CmekSettings`

- `get(billingAccountId:)`: `GET /v2/billingAccounts/{billingAccountId}/cmekSettings`

### `GoogleCloudLoggingContracts1.BillingAccounts.Exclusions`

- `list(billingAccountId:_:)`: `GET /v2/billingAccounts/{billingAccountId}/exclusions`
- `create(billingAccountId:_:)`: `POST /v2/billingAccounts/{billingAccountId}/exclusions`
- `get(billingAccountId:exclusionId:)`: `GET /v2/billingAccounts/{billingAccountId}/exclusions/{exclusionId}`
- `update(billingAccountId:exclusionId:_:_:)`: `PATCH /v2/billingAccounts/{billingAccountId}/exclusions/{exclusionId}`
- `delete(billingAccountId:exclusionId:)`: `DELETE /v2/billingAccounts/{billingAccountId}/exclusions/{exclusionId}`

### `GoogleCloudLoggingContracts1.BillingAccounts.Locations`

- `get(billingAccountId:locationId:)`: `GET /v2/billingAccounts/{billingAccountId}/locations/{locationId}`
- `list(billingAccountId:_:)`: `GET /v2/billingAccounts/{billingAccountId}/locations`

### `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets`

- `undelete(billingAccountId:locationId:bucketId:_:)`: `POST /v2/billingAccounts/{billingAccountId}/locations/{locationId}/buckets/{bucketId}:undelete`
- `updateAsync(billingAccountId:locationId:bucketId:_:_:)`: `POST /v2/billingAccounts/{billingAccountId}/locations/{locationId}/buckets/{bucketId}:updateAsync`
- `list(billingAccountId:locationId:_:)`: `GET /v2/billingAccounts/{billingAccountId}/locations/{locationId}/buckets`
- `create(billingAccountId:locationId:_:_:)`: `POST /v2/billingAccounts/{billingAccountId}/locations/{locationId}/buckets`
- `createAsync(billingAccountId:locationId:_:_:)`: `POST /v2/billingAccounts/{billingAccountId}/locations/{locationId}/buckets:createAsync`
- `get(billingAccountId:locationId:bucketId:)`: `GET /v2/billingAccounts/{billingAccountId}/locations/{locationId}/buckets/{bucketId}`
- `update(billingAccountId:locationId:bucketId:_:_:)`: `PATCH /v2/billingAccounts/{billingAccountId}/locations/{locationId}/buckets/{bucketId}`
- `delete(billingAccountId:locationId:bucketId:)`: `DELETE /v2/billingAccounts/{billingAccountId}/locations/{locationId}/buckets/{bucketId}`

### `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Links`

- `list(billingAccountId:locationId:bucketId:_:)`: `GET /v2/billingAccounts/{billingAccountId}/locations/{locationId}/buckets/{bucketId}/links`
- `create(billingAccountId:locationId:bucketId:_:_:)`: `POST /v2/billingAccounts/{billingAccountId}/locations/{locationId}/buckets/{bucketId}/links`
- `get(billingAccountId:locationId:bucketId:linkId:)`: `GET /v2/billingAccounts/{billingAccountId}/locations/{locationId}/buckets/{bucketId}/links/{linkId}`
- `delete(billingAccountId:locationId:bucketId:linkId:)`: `DELETE /v2/billingAccounts/{billingAccountId}/locations/{locationId}/buckets/{bucketId}/links/{linkId}`

### `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views`

- `list(billingAccountId:locationId:bucketId:_:)`: `GET /v2/billingAccounts/{billingAccountId}/locations/{locationId}/buckets/{bucketId}/views`
- `create(billingAccountId:locationId:bucketId:_:_:)`: `POST /v2/billingAccounts/{billingAccountId}/locations/{locationId}/buckets/{bucketId}/views`
- `get(billingAccountId:locationId:bucketId:viewId:)`: `GET /v2/billingAccounts/{billingAccountId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}`
- `update(billingAccountId:locationId:bucketId:viewId:_:_:)`: `PATCH /v2/billingAccounts/{billingAccountId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}`
- `delete(billingAccountId:locationId:bucketId:viewId:)`: `DELETE /v2/billingAccounts/{billingAccountId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}`

### `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Logs`

- `list(billingAccountId:locationId:bucketId:viewId:_:)`: `GET /v2/billingAccounts/{billingAccountId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}/logs`

### `GoogleCloudLoggingContracts1.BillingAccounts.Locations.Operations`

- `cancel(billingAccountId:locationId:operationId:_:)`: `POST /v2/billingAccounts/{billingAccountId}/locations/{locationId}/operations/{operationId}:cancel`
- `get(billingAccountId:locationId:operationId:)`: `GET /v2/billingAccounts/{billingAccountId}/locations/{locationId}/operations/{operationId}`
- `list(billingAccountId:locationId:_:)`: `GET /v2/billingAccounts/{billingAccountId}/locations/{locationId}/operations`

### `GoogleCloudLoggingContracts1.BillingAccounts.Locations.RecentQueries`

- `list(billingAccountId:locationId:_:)`: `GET /v2/billingAccounts/{billingAccountId}/locations/{locationId}/recentQueries`

### `GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries`

- `list(billingAccountId:locationId:_:)`: `GET /v2/billingAccounts/{billingAccountId}/locations/{locationId}/savedQueries`
- `create(billingAccountId:locationId:_:_:)`: `POST /v2/billingAccounts/{billingAccountId}/locations/{locationId}/savedQueries`
- `get(billingAccountId:locationId:savedQueryId:)`: `GET /v2/billingAccounts/{billingAccountId}/locations/{locationId}/savedQueries/{savedQueryId}`
- `update(billingAccountId:locationId:savedQueryId:_:_:)`: `PATCH /v2/billingAccounts/{billingAccountId}/locations/{locationId}/savedQueries/{savedQueryId}`
- `delete(billingAccountId:locationId:savedQueryId:)`: `DELETE /v2/billingAccounts/{billingAccountId}/locations/{locationId}/savedQueries/{savedQueryId}`

### `GoogleCloudLoggingContracts1.BillingAccounts.Logs`

- `delete(billingAccountId:logId:)`: `DELETE /v2/billingAccounts/{billingAccountId}/logs/{logId}`
- `list(billingAccountId:_:)`: `GET /v2/billingAccounts/{billingAccountId}/logs`

### `GoogleCloudLoggingContracts1.BillingAccounts.Settings`

- `get(billingAccountId:)`: `GET /v2/billingAccounts/{billingAccountId}/settings`

### `GoogleCloudLoggingContracts1.BillingAccounts.Sinks`

- `list(billingAccountId:_:)`: `GET /v2/billingAccounts/{billingAccountId}/sinks`
- `create(billingAccountId:_:_:)`: `POST /v2/billingAccounts/{billingAccountId}/sinks`
- `get(billingAccountId:sinkId:)`: `GET /v2/billingAccounts/{billingAccountId}/sinks/{sinkId}`
- `replace(billingAccountId:sinkId:_:_:)`: `PUT /v2/billingAccounts/{billingAccountId}/sinks/{sinkId}`
- `update(billingAccountId:sinkId:_:_:)`: `PATCH /v2/billingAccounts/{billingAccountId}/sinks/{sinkId}`
- `delete(billingAccountId:sinkId:)`: `DELETE /v2/billingAccounts/{billingAccountId}/sinks/{sinkId}`

### `GoogleCloudLoggingContracts1.Entries`

- `copy(_:)`: `POST /v2/entries:copy`
- `list(_:)`: `POST /v2/entries:list`
- `tail(_:)`: `POST /v2/entries:tail`
- `write(_:)`: `POST /v2/entries:write`

### `GoogleCloudLoggingContracts1.Exclusions`

- `list(parentType:parentId:_:)`: `GET /v2/{parentType}/{parentId}/exclusions`
- `create(parentType:parentId:_:)`: `POST /v2/{parentType}/{parentId}/exclusions`
- `get(parentType:parentId:exclusionId:)`: `GET /v2/{parentType}/{parentId}/exclusions/{exclusionId}`
- `update(parentType:parentId:exclusionId:_:_:)`: `PATCH /v2/{parentType}/{parentId}/exclusions/{exclusionId}`
- `delete(parentType:parentId:exclusionId:)`: `DELETE /v2/{parentType}/{parentId}/exclusions/{exclusionId}`

### `GoogleCloudLoggingContracts1.Folders.CmekSettings`

- `get(folderId:)`: `GET /v2/folders/{folderId}/cmekSettings`

### `GoogleCloudLoggingContracts1.Folders.Exclusions`

- `list(folderId:_:)`: `GET /v2/folders/{folderId}/exclusions`
- `create(folderId:_:)`: `POST /v2/folders/{folderId}/exclusions`
- `get(folderId:exclusionId:)`: `GET /v2/folders/{folderId}/exclusions/{exclusionId}`
- `update(folderId:exclusionId:_:_:)`: `PATCH /v2/folders/{folderId}/exclusions/{exclusionId}`
- `delete(folderId:exclusionId:)`: `DELETE /v2/folders/{folderId}/exclusions/{exclusionId}`

### `GoogleCloudLoggingContracts1.Folders.Locations`

- `get(folderId:locationId:)`: `GET /v2/folders/{folderId}/locations/{locationId}`
- `list(folderId:_:)`: `GET /v2/folders/{folderId}/locations`

### `GoogleCloudLoggingContracts1.Folders.Locations.Buckets`

- `undelete(folderId:locationId:bucketId:_:)`: `POST /v2/folders/{folderId}/locations/{locationId}/buckets/{bucketId}:undelete`
- `updateAsync(folderId:locationId:bucketId:_:_:)`: `POST /v2/folders/{folderId}/locations/{locationId}/buckets/{bucketId}:updateAsync`
- `list(folderId:locationId:_:)`: `GET /v2/folders/{folderId}/locations/{locationId}/buckets`
- `create(folderId:locationId:_:_:)`: `POST /v2/folders/{folderId}/locations/{locationId}/buckets`
- `createAsync(folderId:locationId:_:_:)`: `POST /v2/folders/{folderId}/locations/{locationId}/buckets:createAsync`
- `get(folderId:locationId:bucketId:)`: `GET /v2/folders/{folderId}/locations/{locationId}/buckets/{bucketId}`
- `update(folderId:locationId:bucketId:_:_:)`: `PATCH /v2/folders/{folderId}/locations/{locationId}/buckets/{bucketId}`
- `delete(folderId:locationId:bucketId:)`: `DELETE /v2/folders/{folderId}/locations/{locationId}/buckets/{bucketId}`

### `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Links`

- `list(folderId:locationId:bucketId:_:)`: `GET /v2/folders/{folderId}/locations/{locationId}/buckets/{bucketId}/links`
- `create(folderId:locationId:bucketId:_:_:)`: `POST /v2/folders/{folderId}/locations/{locationId}/buckets/{bucketId}/links`
- `get(folderId:locationId:bucketId:linkId:)`: `GET /v2/folders/{folderId}/locations/{locationId}/buckets/{bucketId}/links/{linkId}`
- `delete(folderId:locationId:bucketId:linkId:)`: `DELETE /v2/folders/{folderId}/locations/{locationId}/buckets/{bucketId}/links/{linkId}`

### `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views`

- `getIamPolicy(folderId:locationId:bucketId:viewId:_:)`: `POST /v2/folders/{folderId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}:getIamPolicy`
- `setIamPolicy(folderId:locationId:bucketId:viewId:_:)`: `POST /v2/folders/{folderId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}:setIamPolicy`
- `testIamPermissions(folderId:locationId:bucketId:viewId:_:)`: `POST /v2/folders/{folderId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}:testIamPermissions`
- `list(folderId:locationId:bucketId:_:)`: `GET /v2/folders/{folderId}/locations/{locationId}/buckets/{bucketId}/views`
- `create(folderId:locationId:bucketId:_:_:)`: `POST /v2/folders/{folderId}/locations/{locationId}/buckets/{bucketId}/views`
- `get(folderId:locationId:bucketId:viewId:)`: `GET /v2/folders/{folderId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}`
- `update(folderId:locationId:bucketId:viewId:_:_:)`: `PATCH /v2/folders/{folderId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}`
- `delete(folderId:locationId:bucketId:viewId:)`: `DELETE /v2/folders/{folderId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}`

### `GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Logs`

- `list(folderId:locationId:bucketId:viewId:_:)`: `GET /v2/folders/{folderId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}/logs`

### `GoogleCloudLoggingContracts1.Folders.Locations.LogScopes`

- `list(folderId:locationId:_:)`: `GET /v2/folders/{folderId}/locations/{locationId}/logScopes`
- `create(folderId:locationId:_:_:)`: `POST /v2/folders/{folderId}/locations/{locationId}/logScopes`
- `get(folderId:locationId:logScopeId:)`: `GET /v2/folders/{folderId}/locations/{locationId}/logScopes/{logScopeId}`
- `update(folderId:locationId:logScopeId:_:_:)`: `PATCH /v2/folders/{folderId}/locations/{locationId}/logScopes/{logScopeId}`
- `delete(folderId:locationId:logScopeId:)`: `DELETE /v2/folders/{folderId}/locations/{locationId}/logScopes/{logScopeId}`

### `GoogleCloudLoggingContracts1.Folders.Locations.Operations`

- `cancel(folderId:locationId:operationId:_:)`: `POST /v2/folders/{folderId}/locations/{locationId}/operations/{operationId}:cancel`
- `get(folderId:locationId:operationId:)`: `GET /v2/folders/{folderId}/locations/{locationId}/operations/{operationId}`
- `list(folderId:locationId:_:)`: `GET /v2/folders/{folderId}/locations/{locationId}/operations`

### `GoogleCloudLoggingContracts1.Folders.Locations.RecentQueries`

- `list(folderId:locationId:_:)`: `GET /v2/folders/{folderId}/locations/{locationId}/recentQueries`

### `GoogleCloudLoggingContracts1.Folders.Locations.SavedQueries`

- `list(folderId:locationId:_:)`: `GET /v2/folders/{folderId}/locations/{locationId}/savedQueries`
- `create(folderId:locationId:_:_:)`: `POST /v2/folders/{folderId}/locations/{locationId}/savedQueries`
- `get(folderId:locationId:savedQueryId:)`: `GET /v2/folders/{folderId}/locations/{locationId}/savedQueries/{savedQueryId}`
- `update(folderId:locationId:savedQueryId:_:_:)`: `PATCH /v2/folders/{folderId}/locations/{locationId}/savedQueries/{savedQueryId}`
- `delete(folderId:locationId:savedQueryId:)`: `DELETE /v2/folders/{folderId}/locations/{locationId}/savedQueries/{savedQueryId}`

### `GoogleCloudLoggingContracts1.Folders.Logs`

- `delete(folderId:logId:)`: `DELETE /v2/folders/{folderId}/logs/{logId}`
- `list(folderId:_:)`: `GET /v2/folders/{folderId}/logs`

### `GoogleCloudLoggingContracts1.Folders.Settings`

- `get(folderId:)`: `GET /v2/folders/{folderId}/settings`
- `update(folderId:_:_:)`: `PATCH /v2/folders/{folderId}/settings`

### `GoogleCloudLoggingContracts1.Folders.Sinks`

- `list(folderId:_:)`: `GET /v2/folders/{folderId}/sinks`
- `create(folderId:_:_:)`: `POST /v2/folders/{folderId}/sinks`
- `get(folderId:sinkId:)`: `GET /v2/folders/{folderId}/sinks/{sinkId}`
- `replace(folderId:sinkId:_:_:)`: `PUT /v2/folders/{folderId}/sinks/{sinkId}`
- `update(folderId:sinkId:_:_:)`: `PATCH /v2/folders/{folderId}/sinks/{sinkId}`
- `delete(folderId:sinkId:)`: `DELETE /v2/folders/{folderId}/sinks/{sinkId}`

### `GoogleCloudLoggingContracts1.Locations`

- `get(parentType:parentId:locationId:)`: `GET /v2/{parentType}/{parentId}/locations/{locationId}`
- `list(parentType:parentId:_:)`: `GET /v2/{parentType}/{parentId}/locations`

### `GoogleCloudLoggingContracts1.Locations.Buckets`

- `undelete(parentType:parentId:locationId:bucketId:_:)`: `POST /v2/{parentType}/{parentId}/locations/{locationId}/buckets/{bucketId}:undelete`
- `updateAsync(parentType:parentId:locationId:bucketId:_:_:)`: `POST /v2/{parentType}/{parentId}/locations/{locationId}/buckets/{bucketId}:updateAsync`
- `list(parentType:parentId:locationId:_:)`: `GET /v2/{parentType}/{parentId}/locations/{locationId}/buckets`
- `create(parentType:parentId:locationId:_:_:)`: `POST /v2/{parentType}/{parentId}/locations/{locationId}/buckets`
- `createAsync(parentType:parentId:locationId:_:_:)`: `POST /v2/{parentType}/{parentId}/locations/{locationId}/buckets:createAsync`
- `get(parentType:parentId:locationId:bucketId:)`: `GET /v2/{parentType}/{parentId}/locations/{locationId}/buckets/{bucketId}`
- `update(parentType:parentId:locationId:bucketId:_:_:)`: `PATCH /v2/{parentType}/{parentId}/locations/{locationId}/buckets/{bucketId}`
- `delete(parentType:parentId:locationId:bucketId:)`: `DELETE /v2/{parentType}/{parentId}/locations/{locationId}/buckets/{bucketId}`

### `GoogleCloudLoggingContracts1.Locations.Buckets.Links`

- `list(parentType:parentId:locationId:bucketId:_:)`: `GET /v2/{parentType}/{parentId}/locations/{locationId}/buckets/{bucketId}/links`
- `create(parentType:parentId:locationId:bucketId:_:_:)`: `POST /v2/{parentType}/{parentId}/locations/{locationId}/buckets/{bucketId}/links`
- `get(parentType:parentId:locationId:bucketId:linkId:)`: `GET /v2/{parentType}/{parentId}/locations/{locationId}/buckets/{bucketId}/links/{linkId}`
- `delete(parentType:parentId:locationId:bucketId:linkId:)`: `DELETE /v2/{parentType}/{parentId}/locations/{locationId}/buckets/{bucketId}/links/{linkId}`

### `GoogleCloudLoggingContracts1.Locations.Buckets.Views`

- `getIamPolicy(parentType:parentId:locationId:bucketId:viewId:_:)`: `POST /v2/{parentType}/{parentId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}:getIamPolicy`
- `setIamPolicy(parentType:parentId:locationId:bucketId:viewId:_:)`: `POST /v2/{parentType}/{parentId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}:setIamPolicy`
- `testIamPermissions(parentType:parentId:locationId:bucketId:viewId:_:)`: `POST /v2/{parentType}/{parentId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}:testIamPermissions`
- `list(parentType:parentId:locationId:bucketId:_:)`: `GET /v2/{parentType}/{parentId}/locations/{locationId}/buckets/{bucketId}/views`
- `create(parentType:parentId:locationId:bucketId:_:_:)`: `POST /v2/{parentType}/{parentId}/locations/{locationId}/buckets/{bucketId}/views`
- `get(parentType:parentId:locationId:bucketId:viewId:)`: `GET /v2/{parentType}/{parentId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}`
- `update(parentType:parentId:locationId:bucketId:viewId:_:_:)`: `PATCH /v2/{parentType}/{parentId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}`
- `delete(parentType:parentId:locationId:bucketId:viewId:)`: `DELETE /v2/{parentType}/{parentId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}`

### `GoogleCloudLoggingContracts1.Locations.Operations`

- `cancel(parentType:parentId:locationId:operationId:_:)`: `POST /v2/{parentType}/{parentId}/locations/{locationId}/operations/{operationId}:cancel`
- `get(parentType:parentId:locationId:operationId:)`: `GET /v2/{parentType}/{parentId}/locations/{locationId}/operations/{operationId}`
- `list(parentType:parentId:locationId:_:)`: `GET /v2/{parentType}/{parentId}/locations/{locationId}/operations`

### `GoogleCloudLoggingContracts2.CmekSettings`

- `get(parentType:parentId:)`: `GET /v2/{parentType}/{parentId}/cmekSettings`
- `update(parentType:parentId:_:_:)`: `PATCH /v2/{parentType}/{parentId}/cmekSettings`

### `GoogleCloudLoggingContracts2.Logs`

- `delete(parentType:parentId:logId:)`: `DELETE /v2/{parentType}/{parentId}/logs/{logId}`
- `list(parentType:parentId:_:)`: `GET /v2/{parentType}/{parentId}/logs`

### `GoogleCloudLoggingContracts2.MonitoredResourceDescriptors`

- `list(_:)`: `GET /v2/monitoredResourceDescriptors`

### `GoogleCloudLoggingContracts2.Organizations.CmekSettings`

- `get(organizationId:)`: `GET /v2/organizations/{organizationId}/cmekSettings`
- `update(organizationId:_:_:)`: `PATCH /v2/organizations/{organizationId}/cmekSettings`

### `GoogleCloudLoggingContracts2.Organizations.Exclusions`

- `list(organizationId:_:)`: `GET /v2/organizations/{organizationId}/exclusions`
- `create(organizationId:_:)`: `POST /v2/organizations/{organizationId}/exclusions`
- `get(organizationId:exclusionId:)`: `GET /v2/organizations/{organizationId}/exclusions/{exclusionId}`
- `update(organizationId:exclusionId:_:_:)`: `PATCH /v2/organizations/{organizationId}/exclusions/{exclusionId}`
- `delete(organizationId:exclusionId:)`: `DELETE /v2/organizations/{organizationId}/exclusions/{exclusionId}`

### `GoogleCloudLoggingContracts2.Organizations.Locations`

- `get(organizationId:locationId:)`: `GET /v2/organizations/{organizationId}/locations/{locationId}`
- `list(organizationId:_:)`: `GET /v2/organizations/{organizationId}/locations`

### `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets`

- `undelete(organizationId:locationId:bucketId:_:)`: `POST /v2/organizations/{organizationId}/locations/{locationId}/buckets/{bucketId}:undelete`
- `updateAsync(organizationId:locationId:bucketId:_:_:)`: `POST /v2/organizations/{organizationId}/locations/{locationId}/buckets/{bucketId}:updateAsync`
- `list(organizationId:locationId:_:)`: `GET /v2/organizations/{organizationId}/locations/{locationId}/buckets`
- `create(organizationId:locationId:_:_:)`: `POST /v2/organizations/{organizationId}/locations/{locationId}/buckets`
- `createAsync(organizationId:locationId:_:_:)`: `POST /v2/organizations/{organizationId}/locations/{locationId}/buckets:createAsync`
- `get(organizationId:locationId:bucketId:)`: `GET /v2/organizations/{organizationId}/locations/{locationId}/buckets/{bucketId}`
- `update(organizationId:locationId:bucketId:_:_:)`: `PATCH /v2/organizations/{organizationId}/locations/{locationId}/buckets/{bucketId}`
- `delete(organizationId:locationId:bucketId:)`: `DELETE /v2/organizations/{organizationId}/locations/{locationId}/buckets/{bucketId}`

### `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Links`

- `list(organizationId:locationId:bucketId:_:)`: `GET /v2/organizations/{organizationId}/locations/{locationId}/buckets/{bucketId}/links`
- `create(organizationId:locationId:bucketId:_:_:)`: `POST /v2/organizations/{organizationId}/locations/{locationId}/buckets/{bucketId}/links`
- `get(organizationId:locationId:bucketId:linkId:)`: `GET /v2/organizations/{organizationId}/locations/{locationId}/buckets/{bucketId}/links/{linkId}`
- `delete(organizationId:locationId:bucketId:linkId:)`: `DELETE /v2/organizations/{organizationId}/locations/{locationId}/buckets/{bucketId}/links/{linkId}`

### `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views`

- `getIamPolicy(organizationId:locationId:bucketId:viewId:_:)`: `POST /v2/organizations/{organizationId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}:getIamPolicy`
- `setIamPolicy(organizationId:locationId:bucketId:viewId:_:)`: `POST /v2/organizations/{organizationId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}:setIamPolicy`
- `testIamPermissions(organizationId:locationId:bucketId:viewId:_:)`: `POST /v2/organizations/{organizationId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}:testIamPermissions`
- `list(organizationId:locationId:bucketId:_:)`: `GET /v2/organizations/{organizationId}/locations/{locationId}/buckets/{bucketId}/views`
- `create(organizationId:locationId:bucketId:_:_:)`: `POST /v2/organizations/{organizationId}/locations/{locationId}/buckets/{bucketId}/views`
- `get(organizationId:locationId:bucketId:viewId:)`: `GET /v2/organizations/{organizationId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}`
- `update(organizationId:locationId:bucketId:viewId:_:_:)`: `PATCH /v2/organizations/{organizationId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}`
- `delete(organizationId:locationId:bucketId:viewId:)`: `DELETE /v2/organizations/{organizationId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}`

### `GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Logs`

- `list(organizationId:locationId:bucketId:viewId:_:)`: `GET /v2/organizations/{organizationId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}/logs`

### `GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes`

- `list(organizationId:locationId:_:)`: `GET /v2/organizations/{organizationId}/locations/{locationId}/logScopes`
- `create(organizationId:locationId:_:_:)`: `POST /v2/organizations/{organizationId}/locations/{locationId}/logScopes`
- `get(organizationId:locationId:logScopeId:)`: `GET /v2/organizations/{organizationId}/locations/{locationId}/logScopes/{logScopeId}`
- `update(organizationId:locationId:logScopeId:_:_:)`: `PATCH /v2/organizations/{organizationId}/locations/{locationId}/logScopes/{logScopeId}`
- `delete(organizationId:locationId:logScopeId:)`: `DELETE /v2/organizations/{organizationId}/locations/{locationId}/logScopes/{logScopeId}`

### `GoogleCloudLoggingContracts2.Organizations.Locations.Operations`

- `cancel(organizationId:locationId:operationId:_:)`: `POST /v2/organizations/{organizationId}/locations/{locationId}/operations/{operationId}:cancel`
- `get(organizationId:locationId:operationId:)`: `GET /v2/organizations/{organizationId}/locations/{locationId}/operations/{operationId}`
- `list(organizationId:locationId:_:)`: `GET /v2/organizations/{organizationId}/locations/{locationId}/operations`

### `GoogleCloudLoggingContracts2.Organizations.Locations.RecentQueries`

- `list(organizationId:locationId:_:)`: `GET /v2/organizations/{organizationId}/locations/{locationId}/recentQueries`

### `GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries`

- `list(organizationId:locationId:_:)`: `GET /v2/organizations/{organizationId}/locations/{locationId}/savedQueries`
- `create(organizationId:locationId:_:_:)`: `POST /v2/organizations/{organizationId}/locations/{locationId}/savedQueries`
- `get(organizationId:locationId:savedQueryId:)`: `GET /v2/organizations/{organizationId}/locations/{locationId}/savedQueries/{savedQueryId}`
- `update(organizationId:locationId:savedQueryId:_:_:)`: `PATCH /v2/organizations/{organizationId}/locations/{locationId}/savedQueries/{savedQueryId}`
- `delete(organizationId:locationId:savedQueryId:)`: `DELETE /v2/organizations/{organizationId}/locations/{locationId}/savedQueries/{savedQueryId}`

### `GoogleCloudLoggingContracts2.Organizations.Logs`

- `delete(organizationId:logId:)`: `DELETE /v2/organizations/{organizationId}/logs/{logId}`
- `list(organizationId:_:)`: `GET /v2/organizations/{organizationId}/logs`

### `GoogleCloudLoggingContracts2.Organizations.Settings`

- `get(organizationId:)`: `GET /v2/organizations/{organizationId}/settings`
- `update(organizationId:_:_:)`: `PATCH /v2/organizations/{organizationId}/settings`

### `GoogleCloudLoggingContracts2.Organizations.Sinks`

- `list(organizationId:_:)`: `GET /v2/organizations/{organizationId}/sinks`
- `create(organizationId:_:_:)`: `POST /v2/organizations/{organizationId}/sinks`
- `get(organizationId:sinkId:)`: `GET /v2/organizations/{organizationId}/sinks/{sinkId}`
- `replace(organizationId:sinkId:_:_:)`: `PUT /v2/organizations/{organizationId}/sinks/{sinkId}`
- `update(organizationId:sinkId:_:_:)`: `PATCH /v2/organizations/{organizationId}/sinks/{sinkId}`
- `delete(organizationId:sinkId:)`: `DELETE /v2/organizations/{organizationId}/sinks/{sinkId}`

### `GoogleCloudLoggingContracts2.Projects.CmekSettings`

- `get(projectId:)`: `GET /v2/projects/{projectId}/cmekSettings`

### `GoogleCloudLoggingContracts2.Projects.Exclusions`

- `list(projectId:_:)`: `GET /v2/projects/{projectId}/exclusions`
- `create(projectId:_:)`: `POST /v2/projects/{projectId}/exclusions`
- `get(projectId:exclusionId:)`: `GET /v2/projects/{projectId}/exclusions/{exclusionId}`
- `update(projectId:exclusionId:_:_:)`: `PATCH /v2/projects/{projectId}/exclusions/{exclusionId}`
- `delete(projectId:exclusionId:)`: `DELETE /v2/projects/{projectId}/exclusions/{exclusionId}`

### `GoogleCloudLoggingContracts2.Projects.Locations`

- `get(projectId:locationId:)`: `GET /v2/projects/{projectId}/locations/{locationId}`
- `list(projectId:_:)`: `GET /v2/projects/{projectId}/locations`

### `GoogleCloudLoggingContracts2.Projects.Locations.Buckets`

- `undelete(projectId:locationId:bucketId:_:)`: `POST /v2/projects/{projectId}/locations/{locationId}/buckets/{bucketId}:undelete`
- `updateAsync(projectId:locationId:bucketId:_:_:)`: `POST /v2/projects/{projectId}/locations/{locationId}/buckets/{bucketId}:updateAsync`
- `list(projectId:locationId:_:)`: `GET /v2/projects/{projectId}/locations/{locationId}/buckets`
- `create(projectId:locationId:_:_:)`: `POST /v2/projects/{projectId}/locations/{locationId}/buckets`
- `createAsync(projectId:locationId:_:_:)`: `POST /v2/projects/{projectId}/locations/{locationId}/buckets:createAsync`
- `get(projectId:locationId:bucketId:)`: `GET /v2/projects/{projectId}/locations/{locationId}/buckets/{bucketId}`
- `update(projectId:locationId:bucketId:_:_:)`: `PATCH /v2/projects/{projectId}/locations/{locationId}/buckets/{bucketId}`
- `delete(projectId:locationId:bucketId:)`: `DELETE /v2/projects/{projectId}/locations/{locationId}/buckets/{bucketId}`

### `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Links`

- `list(projectId:locationId:bucketId:_:)`: `GET /v2/projects/{projectId}/locations/{locationId}/buckets/{bucketId}/links`
- `create(projectId:locationId:bucketId:_:_:)`: `POST /v2/projects/{projectId}/locations/{locationId}/buckets/{bucketId}/links`
- `get(projectId:locationId:bucketId:linkId:)`: `GET /v2/projects/{projectId}/locations/{locationId}/buckets/{bucketId}/links/{linkId}`
- `delete(projectId:locationId:bucketId:linkId:)`: `DELETE /v2/projects/{projectId}/locations/{locationId}/buckets/{bucketId}/links/{linkId}`

### `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views`

- `getIamPolicy(projectId:locationId:bucketId:viewId:_:)`: `POST /v2/projects/{projectId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}:getIamPolicy`
- `setIamPolicy(projectId:locationId:bucketId:viewId:_:)`: `POST /v2/projects/{projectId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}:setIamPolicy`
- `testIamPermissions(projectId:locationId:bucketId:viewId:_:)`: `POST /v2/projects/{projectId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}:testIamPermissions`
- `list(projectId:locationId:bucketId:_:)`: `GET /v2/projects/{projectId}/locations/{locationId}/buckets/{bucketId}/views`
- `create(projectId:locationId:bucketId:_:_:)`: `POST /v2/projects/{projectId}/locations/{locationId}/buckets/{bucketId}/views`
- `get(projectId:locationId:bucketId:viewId:)`: `GET /v2/projects/{projectId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}`
- `update(projectId:locationId:bucketId:viewId:_:_:)`: `PATCH /v2/projects/{projectId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}`
- `delete(projectId:locationId:bucketId:viewId:)`: `DELETE /v2/projects/{projectId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}`

### `GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Logs`

- `list(projectId:locationId:bucketId:viewId:_:)`: `GET /v2/projects/{projectId}/locations/{locationId}/buckets/{bucketId}/views/{viewId}/logs`

### `GoogleCloudLoggingContracts2.Projects.Locations.LogScopes`

- `list(projectId:locationId:_:)`: `GET /v2/projects/{projectId}/locations/{locationId}/logScopes`
- `create(projectId:locationId:_:_:)`: `POST /v2/projects/{projectId}/locations/{locationId}/logScopes`
- `get(projectId:locationId:logScopeId:)`: `GET /v2/projects/{projectId}/locations/{locationId}/logScopes/{logScopeId}`
- `update(projectId:locationId:logScopeId:_:_:)`: `PATCH /v2/projects/{projectId}/locations/{locationId}/logScopes/{logScopeId}`
- `delete(projectId:locationId:logScopeId:)`: `DELETE /v2/projects/{projectId}/locations/{locationId}/logScopes/{logScopeId}`

### `GoogleCloudLoggingContracts2.Projects.Locations.Operations`

- `cancel(projectId:locationId:operationId:_:)`: `POST /v2/projects/{projectId}/locations/{locationId}/operations/{operationId}:cancel`
- `get(projectId:locationId:operationId:)`: `GET /v2/projects/{projectId}/locations/{locationId}/operations/{operationId}`
- `list(projectId:locationId:_:)`: `GET /v2/projects/{projectId}/locations/{locationId}/operations`

### `GoogleCloudLoggingContracts2.Projects.Locations.RecentQueries`

- `list(projectId:locationId:_:)`: `GET /v2/projects/{projectId}/locations/{locationId}/recentQueries`

### `GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries`

- `list(projectId:locationId:_:)`: `GET /v2/projects/{projectId}/locations/{locationId}/savedQueries`
- `create(projectId:locationId:_:_:)`: `POST /v2/projects/{projectId}/locations/{locationId}/savedQueries`
- `get(projectId:locationId:savedQueryId:)`: `GET /v2/projects/{projectId}/locations/{locationId}/savedQueries/{savedQueryId}`
- `update(projectId:locationId:savedQueryId:_:_:)`: `PATCH /v2/projects/{projectId}/locations/{locationId}/savedQueries/{savedQueryId}`
- `delete(projectId:locationId:savedQueryId:)`: `DELETE /v2/projects/{projectId}/locations/{locationId}/savedQueries/{savedQueryId}`

### `GoogleCloudLoggingContracts2.Projects.Logs`

- `delete(projectId:logId:)`: `DELETE /v2/projects/{projectId}/logs/{logId}`
- `list(projectId:_:)`: `GET /v2/projects/{projectId}/logs`

### `GoogleCloudLoggingContracts2.Projects.Metrics`

- `list(projectId:_:)`: `GET /v2/projects/{projectId}/metrics`
- `create(projectId:_:)`: `POST /v2/projects/{projectId}/metrics`
- `get(projectId:metricId:)`: `GET /v2/projects/{projectId}/metrics/{metricId}`
- `replace(projectId:metricId:_:)`: `PUT /v2/projects/{projectId}/metrics/{metricId}`
- `delete(projectId:metricId:)`: `DELETE /v2/projects/{projectId}/metrics/{metricId}`

### `GoogleCloudLoggingContracts2.Projects.Settings`

- `get(projectId:)`: `GET /v2/projects/{projectId}/settings`

### `GoogleCloudLoggingContracts2.Projects.Sinks`

- `list(projectId:_:)`: `GET /v2/projects/{projectId}/sinks`
- `create(projectId:_:_:)`: `POST /v2/projects/{projectId}/sinks`
- `get(projectId:sinkId:)`: `GET /v2/projects/{projectId}/sinks/{sinkId}`
- `replace(projectId:sinkId:_:_:)`: `PUT /v2/projects/{projectId}/sinks/{sinkId}`
- `update(projectId:sinkId:_:_:)`: `PATCH /v2/projects/{projectId}/sinks/{sinkId}`
- `delete(projectId:sinkId:)`: `DELETE /v2/projects/{projectId}/sinks/{sinkId}`

### `GoogleCloudLoggingContracts2.Settings`

- `get(parentType:parentId:)`: `GET /v2/{parentType}/{parentId}/settings`
- `update(parentType:parentId:_:_:)`: `PATCH /v2/{parentType}/{parentId}/settings`

### `GoogleCloudLoggingContracts2.Sinks`

- `list(parentType:parentId:_:)`: `GET /v2/{parentType}/{parentId}/sinks`
- `create(parentType:parentId:_:_:)`: `POST /v2/{parentType}/{parentId}/sinks`
- `get(parentType:parentId:sinkId:)`: `GET /v2/{parentType}/{parentId}/sinks/{sinkId}`
- `replace(parentType:parentId:sinkId:_:_:)`: `PUT /v2/{parentType}/{parentId}/sinks/{sinkId}`
- `delete(parentType:parentId:sinkId:)`: `DELETE /v2/{parentType}/{parentId}/sinks/{sinkId}`

## Laws

- `Google.CloudLogging.API.Laws.reads(_:)`

## Left out

- A stream of entries: the description says that `entries.tail` reads them as they are received, and gives it one request and one reply. `entries.tail` is written as described, and no call here yields entries as they arrive.
- `RequestLog`, `LogLine`, `SourceLocation` and `SourceReference` (App Engine's request log, as it stands in `protoPayload`, which is read as open JSON), and `BucketMetadata`, `CopyLogEntriesMetadata`, `CopyLogEntriesResponse`, `LinkMetadata`, `LocationMetadata`, `CreateBucketRequest`, `UpdateBucketRequest`, `CreateLinkRequest` and `DeleteLinkRequest`: the description declares these messages, and no operation takes or gives them.
- Reading a call of a parent of any kind as a server: `parent("projects", "p")` sends the same address as `project("p")`, and the address is read back as the call of the project, folder, organization or billing account that it names.
- Regional addresses: the client takes an origin argument, such as `https://logging.europe-west4.rep.googleapis.com`.
- Signing in: the client takes an access token, and [google-identity](https://github.com/rule-interfaces/google-identity) gives one.

## Notice

This package is independent of Google: it is not made, checked or endorsed by the company.

The files in the `Generated` folders are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from `Tests/Fixtures/openapi.json`, which [rule-codes/google-discovery](https://github.com/rule-codes/google-discovery) makes from Google's own description of the API. That description, `Tests/Fixtures/discovery.json`, is [`discoveries/logging.v2.json`](https://github.com/googleapis/discovery-artifact-manager/blob/master/discoveries/logging.v2.json) of googleapis/discovery-artifact-manager, unchanged by us. The weekly update copies it again, so the history of the file says when its copy was made. It keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add.
