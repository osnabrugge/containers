package main

import (
	_ "embed"
	"os"
	"testing"

	helpers "github.com/home-operations/containers/tests"
)

//go:embed capture_test.py
var captureTests string

func Test(t *testing.T) {
	image := os.Getenv("TEST_IMAGE")
	if image == "" {
		t.Fatal("TEST_IMAGE must refer to the freshly built PrintStash API image")
	}
	helpers.RequireCommandSucceeds(t, image, &helpers.ContainerConfig{
		Env: map[string]string{"VAULT_DATA_ROOT": "/tmp/printstash-capture-test"},
	}, "/app/.venv/bin/python", "-c", captureTests)
	helpers.RequireCommandSucceeds(t, image, nil, "/usr/local/bin/uv", "pip", "check",
		"--python", "/app/.venv/bin/python")
}
