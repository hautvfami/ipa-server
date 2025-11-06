
all:: web

web::
	go run cmd/ipasd/ipasd.go -del

debug::
	go run cmd/ipasd/ipasd.go -d -del

run::
	dlv debug --build-flags='-ldflags=-linkmode=external' ./cmd/ipasd -- -d -addr 0.0.0.0 -port 9008 -dir upload -public-url http://localhost:9008 -meta-path appList.json -del=true
build::
	go build cmd/ipasd/ipasd.go

test::
	go test ./...
