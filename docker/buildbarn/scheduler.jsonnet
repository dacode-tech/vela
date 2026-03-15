// BuildBarn Scheduler configuration for Vela compiler builds.
// Routes build actions to worker(s) via gRPC.
{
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
  maximumMessageSizeBytes: 16777216,
  executeAuthorizer: { allow: {} },
  httpListenAddress: ":80",
  grpcServers: [{
    listenAddresses: [":8980"],
    authenticationPolicy: { allow: {} },
  }],
  platformQueueWithNoWorkersTimeout: "900s",
  actionRouter: {
    simple: {
      platformKeyExtractor: {
        actionAndCommand: {},
      },
      invocationKeyExtractors: [{
        toolInvocationId: {},
      }],
      initialSizeClassSelector: {
        running: {
          actionTimeoutEstimate: "300s",
        },
      },
    },
  },
}
