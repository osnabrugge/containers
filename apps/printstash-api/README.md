# PrintStash API capture fixes

This image extends the exact upstream v0.16.0 API image. It preserves the
upstream runtime and applies a narrow Kubernetes permission fix:

- Permit an inherited setgid bit on otherwise owner-only quarantine and import
  scratch directories. Kubernetes `fsGroup` creates mode `2700`; access must
  still be `0700`. Inode, marker, lock, symlink and atomic-quarantine checks
  remain intact.

Upstream v0.16.0 already keeps slot-backed browser captures out of URL
resolution until explicit finalization, including stale queued resolver jobs.
The native SQLite regression tests retain that check without patching it again.

The browser extension's separate upload deadline is not changed by this image.
The patch adds no database migration or storage-provider change. Upstream
v0.16.0 does upgrade the application database and DBOS engine; verify a backup
and stop all old API and worker processes before upgrading a real installation.

Run the app's normal container tests with `TEST_IMAGE` pointing to the built
image. They exercise real staging cleanup and isolated native SQLite resolver
queries, without production data or additional runtime test dependencies.

The upstream application is AGPL-3.0. Its source is
[xiao-villamor/PrintStash v0.16.0](https://github.com/xiao-villamor/PrintStash/tree/v0.16.0);
the complete downstream changes are in `capture.patch` beside this recipe.
