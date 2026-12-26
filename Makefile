.PHONY: build clean

build:
	./scripts/build-repo.sh

clean:
	rm -rf repo pkg/*/src pkg/*/pkg pkg/*/*.pkg.tar.zst pkg/*/*.pkg.tar.zst.sig
