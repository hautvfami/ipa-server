
all:: web

web::
	go run cmd/ipasd/ipasd.go -del

debug::
	go run cmd/ipasd/ipasd.go -d -del

run::
	dlv debug --build-flags='-ldflags=-linkmode=external' ./cmd/ipasd -- -d -addr 0.0.0.0 -port 9008 -dir upload -public-url http://localhost:9008 -meta-path appList.json -del=true

go::
	go run -ldflags=-linkmode=external ./cmd/ipasd -d -addr 0.0.0.0 -port 9008 -dir upload -public-url http://localhost:9008 -meta-path appList.json -del=true

build::
	go build cmd/ipasd/ipasd.go

test::
	go test ./...

docker-build::
	docker buildx build --platform linux/amd64,linux/arm64 -t hautvfami/ipa-server:latest -t hautvfami/ipa-server:v1.3 --push .

docker-push::
	@echo "Images are pushed during docker-build step"

docker-hub:: docker-build
	@echo "✅ Deployed hautvfami/ipa-server:v1.3 (amd64 + arm64) to Docker Hub"