// BuildBarn Storage configuration — Content-Addressable Storage + Action Cache.
// Uses local filesystem volumes for persistence across restarts.
{
  blobstore: {
    contentAddressableStorage: {
      local: {
        keyLocationMapOnBlockDevice: {
          file: {
            path: "/storage/cas/key_location_map",
            sizeBytes: 16777216,
          },
        },
        keyLocationMapMaximumGetAttempts: 8,
        keyLocationMapMaximumPutAttempts: 32,
        oldBlocks: 8,
        currentBlocks: 24,
        newBlocks: 3,
        blocksOnBlockDevice: {
          source: {
            file: {
              path: "/storage/cas/blocks",
              sizeBytes: 2147483648,
            },
          },
          spareBlocks: 3,
        },
      },
    },
    actionCache: {
      local: {
        keyLocationMapOnBlockDevice: {
          file: {
            path: "/storage/ac/key_location_map",
            sizeBytes: 1048576,
          },
        },
        keyLocationMapMaximumGetAttempts: 8,
        keyLocationMapMaximumPutAttempts: 32,
        oldBlocks: 8,
        currentBlocks: 24,
        newBlocks: 1,
        blocksOnBlockDevice: {
          source: {
            file: {
              path: "/storage/ac/blocks",
              sizeBytes: 268435456,
            },
          },
          spareBlocks: 3,
        },
      },
    },
  },
  grpcServers: [{
    listenAddresses: [":8982"],
    authenticationPolicy: { allow: {} },
  }],
  contentAddressableStorageAuthorizers: {
    get: { allow: {} },
    put: { allow: {} },
    findMissing: { allow: {} },
  },
  actionCacheAuthorizers: {
    get: { allow: {} },
    put: { allow: {} },
  },
  maximumMessageSizeBytes: 16777216,
}
