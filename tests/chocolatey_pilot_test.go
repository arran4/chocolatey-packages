package pullpackager

import (
	"context"
	"os"
	"testing"
)

// Test against the already published v0.0.6 archives without uploading or
// altering that release. Ignore its existing completion index for this pilot.
type chocolateyPilotSupplier struct{ githubSupplier }

func (s chocolateyPilotSupplier) Release(ctx context.Context, repository, tag string) (ReleaseInfo, error) {
	rel, err := s.githubSupplier.Release(ctx, repository, tag)
	if err != nil {
		return rel, err
	}
	var assets []Asset
	for _, a := range rel.Assets {
		if a.Name != indexName {
			assets = append(assets, a)
		}
	}
	rel.Assets = assets
	return rel, nil
}

func TestChocolateyPilot(t *testing.T) {
	output := os.Getenv("PILOT_OUTPUT")
	if output == "" {
		t.Skip("requires explicit pilot output directory")
	}
	err := release(context.Background(), chocolateyPilotSupplier{}, os.DirFS("."), "arran4/pull-packager", ".pull-packaging.txtar", "v0.0.6", output, false, "chocolatey")
	if err != nil {
		t.Fatal(err)
	}
}
