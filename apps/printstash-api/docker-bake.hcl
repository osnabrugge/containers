target "docker-metadata-action" {}

variable "APP" {
  default = "printstash-api"
}

variable "UPSTREAM" {
  default = "ghcr.io/xiao-villamor/printstash-api:v0.19.0@sha256:3cb5cb4cebc090520875ea50b4fbe2f363a370e7e92564b4afa9f5de87cec2e8"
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
