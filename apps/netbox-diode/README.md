# NetBox with Diode

The official NetBox image with the compatible Diode plugin installed at build
time. NetBox's entrypoint and default non-root user are preserved.

Enable `netbox_diode_plugin` in NetBox configuration, supply the existing Diode
OAuth credentials through runtime secrets, and run NetBox's normal migrations.
No credentials or deployment-specific configuration are included in this image.

The image version tracks NetBox. The plugin and additional gRPC runtime are
pinned in `requirements.lock`; regenerate it from `requirements.txt` with
`uv pip compile --no-deps --generate-hashes` using the base image's Python.
Shared dependencies already in the immutable NetBox base are not reinstalled
or downgraded by the plugin recipe. `uv pip check` must verify that the base
satisfies every installed package's dependencies before publication.

The publisher may pass `NETBOX_IMAGE` as a build argument containing an exact
upstream tag and digest. This lets a reviewed base-image update reuse the pinned
plugin recipe without editing the Dockerfile during a build. Set
`NETBOX_EXPECTED_VERSION` when running the container tests against that candidate;
the native release must match, in addition to the non-root and dependency checks.
