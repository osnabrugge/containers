# PrintStash API

`docker-bake.hcl` pins the upstream API tag and digest and derives the downstream
`X.Y.Z-homeops.1` tag. Renovate updates that single pin. The image factory in
[container-images](https://github.com/osnabrugge/container-images/actions/workflows/printstash-api.yaml)
builds the merged recipe, runs its capture tests, and requires the matching
upstream frontend tag before publishing.

Upstream v0.18.0 now restricts inherited directory permissions to `0700` and
refuses to proceed if it cannot do so. The previous downstream setgid patch is
no longer needed. The capture tests still cover inherited `fsGroup` permissions,
failure to make quarantine private, and slot-backed captures staying out of URL
resolution until finalization. The browser extension's deadline is independent.

Build and test with `mise run local-build printstash-api`. Tests use isolated
data, not the live installation. The v0.18.0 upgrade migrates the application
database and DBOS engine; see the [upstream upgrade guide](https://github.com/xiao-villamor/PrintStash/blob/v0.18.0/UPGRADE.md)
before deploying it.

The upstream runtime is not modified. The image includes the release's Elastic
License 2.0 at `/usr/share/licenses/printstash/LICENSE`. The build verifies the
license checksum; review any licensing change before updating it.
