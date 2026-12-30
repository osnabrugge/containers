target "docker-metadata-action" {}

variable "APP" {
  default = "printstash-api"
}

variable "UPSTREAM" {
  default = "ghcr.io/xiao-villamor/printstash-api:v0.18.0@sha256:26f577bf271390bf336a4923fc9ba3f674c6a3d1dc160a2f12fb439dddca70ef"
}

variable "UPSTREAM_TAG" {
  default = regex(":(v[0-9]+\\.[0-9]+\\.[0-9]+)@sha256:[a-f0-9]{64}$", UPSTREAM)[0]
}

variable "VERSION" {
  default = "${trimprefix(UPSTREAM_TAG, "v")}-homeops.1"
}

variable "SOURCE" {
  default = "https://github.com/xiao-villamor/PrintStash"
}

group "default" {
  targets = ["image-local"]
}

target "image" {
  inherits = ["docker-metadata-action"]
  args = {
    UPSTREAM     = UPSTREAM
    UPSTREAM_TAG = UPSTREAM_TAG
  }
  labels = {
    "org.opencontainers.image.source" = "${SOURCE}"
  }
}

target "image-local" {
  inherits = ["image"]
  output = ["type=docker"]
  tags = ["${APP}:${VERSION}"]
}

target "image-all" {
  inherits = ["image"]
  platforms = ["linux/amd64"]
}
