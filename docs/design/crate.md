# The storage crate

This library renders one crate, `crates/{project_name}_storage_azure`, into a Rust service's Cargo
workspace. Service archetypes compose it when a service selects Azure Blob object storage. The
crate exposes `connect(&StorageAzureSettings)`, which builds an `azure_storage_blobs`
`BlobServiceClient` from an account name, an access key and an endpoint.

The proof renders the library through a probe archetype (`proofs/fixtures/probe`) that supplies the
workspace a service would, then type-checks it with `cargo check` in the `rust:latest` image the
service archetypes build in.

<!-- claim: crate-compiles -->
The rendered crate compiles against the `azure_*` 0.21 crates it declares, inside a workspace that
supplies `version.workspace` and `edition.workspace`. A service that selects Azure Blob gets a
crate that builds, not one that fails `cargo build`.
