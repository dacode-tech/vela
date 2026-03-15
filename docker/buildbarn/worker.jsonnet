// BuildBarn Worker configuration for Vela builds.
// Executes build actions in isolation with resource limits.
{
  blobstore: {
    contentAddressableStorage: {
      grpc: {
        address: "bb-storage:8982",
      },
    },
    actionCache: {
      grpc: {
        address: "bb-storage:8982",
      },
    },
  },
  scheduler: {
    address: "bb-scheduler:8980",
  },
  maximumMessageSizeBytes: 16777216,
  buildDirectories: [{
    native: {
      buildDirectoryPath: "/worker/build",
      cacheDirectoryPath: "/worker/cache",
      maximumCacheFileCount: 10000,
      maximumCacheSizeBytes: 1073741824,
      cacheReplacementPolicy: "LEAST_RECENTLY_USED",
    },
    runners: [{
      endpoint: { address: "unix:///worker/runner" },
      concurrency: 4,
      platform: {
        properties: [
          { name: "OSFamily", value: "Linux" },
          { name: "container-image", value: "docker://vela-builder:latest" },
        ],
      },
      defaultExecutionTimeout: "300s",
      maximumExecutionTimeout: "600s",
    }],
  }],
}
