.PHONY: run-jvm run-native run-go run-rust run-micronaut build-docker-jvm-classic build-docker-jvm build-docker-jvm-aot build-docker-jvm-aot-leyden build-docker-native build-docker-go build-docker-rust build-docker-micronaut bench bench-jvm-classic bench-jvm bench-jvm-aot bench-jvm-aot-leyden bench-native bench-go bench-rust bench-micronaut bench-crac bench-all clean help

# Local run
run-jvm:
	mvn spring-boot:run

run-native:
	mvn -Pnative native:compile -DskipTests && ./target/spring-boot-lean

run-go:
	cd go && go run ./cmd/server

run-rust:
	cd rust && cargo run

run-micronaut:
	cd micronaut && mvn mn:run

# Docker build
build-docker-jvm-classic:
	docker build -f Dockerfile.jvm-classic -t spring-lean:jvm-classic .

build-docker-jvm:
	docker build -f Dockerfile.jvm -t spring-lean:jvm .

build-docker-jvm-aot:
	docker build -f Dockerfile.jvm-aot -t spring-lean:jvm-aot .

build-docker-jvm-aot-leyden:
	docker build -f Dockerfile.jvm-aot-leyden -t spring-lean:jvm-aot-leyden .

build-docker-native:
	docker build -f Dockerfile.native -t spring-lean:native .

build-docker-go:
	docker build -f go/Dockerfile -t spring-lean:go ./go

build-docker-rust:
	docker build -f rust/Dockerfile -t spring-lean:rust ./rust

build-docker-micronaut:
	docker build -f micronaut/Dockerfile -t spring-lean:micronaut ./micronaut

# Benchmarks
bench:
	./benchmark/run-benchmarks.sh

bench-jvm-classic:
	./benchmark/run-benchmarks.sh jvm-classic

bench-jvm:
	./benchmark/run-benchmarks.sh jvm

bench-jvm-aot:
	./benchmark/run-benchmarks.sh jvm-aot

bench-jvm-aot-leyden:
	./benchmark/run-benchmarks.sh jvm-aot-leyden

bench-native:
	./benchmark/run-benchmarks.sh native

bench-go:
	./benchmark/run-benchmarks.sh go

bench-rust:
	./benchmark/run-benchmarks.sh rust

bench-micronaut:
	./benchmark/run-benchmarks.sh micronaut

bench-crac:
	./benchmark/run-benchmarks.sh crac

bench-all:
	./benchmark/run-benchmarks.sh all

clean:
	mvn clean
	cd micronaut && mvn clean 2>/dev/null || true
	cd rust && cargo clean 2>/dev/null || true
	docker rmi spring-lean:jvm-classic spring-lean:jvm spring-lean:jvm-aot spring-lean:jvm-aot-leyden spring-lean:native spring-lean:go spring-lean:rust spring-lean:micronaut spring-lean:crac 2>/dev/null || true
	rm -rf target/
	rm -f /tmp/golean

help:
	@echo "Available targets:"
	@echo "  run-jvm            - Run JVM locally (mvn spring-boot:run)"
	@echo "  run-native         - Build native binary and run (mvn -Pnative ...)"
	@echo "  run-go             - Run Go server locally (go run ./cmd/server)"
	@echo "  run-rust           - Run Rust server locally (cargo run)"
	@echo "  run-micronaut      - Run Micronaut locally (mvn mn:run)"
	@echo "  build-docker-jvm-classic - Build JVM classic Docker image (spring-lean:jvm-classic)"
	@echo "  build-docker-jvm   - Build JVM Leyden Docker image (spring-lean:jvm)"
	@echo "  build-docker-jvm-aot - Build Spring AOT JVM Docker image (spring-lean:jvm-aot)"
	@echo "  build-docker-jvm-aot-leyden - Build Spring AOT + Leyden JVM Docker image (spring-lean:jvm-aot-leyden)"
	@echo "  build-docker-native- Build Native Docker image (spring-lean:native)"
	@echo "  build-docker-go    - Build Go Docker image (spring-lean:go) with context ./go"
	@echo "  build-docker-rust  - Build Rust Docker image (spring-lean:rust) with context ./rust"
	@echo "  build-docker-micronaut - Build Micronaut Docker image (spring-lean:micronaut) with context ./micronaut"
	@echo "  bench            - Run all benchmarks (all JVM variants + native go rust micronaut crac) [alias bench-all]"
	@echo "  bench-jvm-classic  - Run JVM classic benchmark only"
	@echo "  bench-jvm          - Run JVM+Leyden benchmark only"
	@echo "  bench-jvm-aot      - Run Spring AOT JVM benchmark only"
	@echo "  bench-jvm-aot-leyden - Run Spring AOT + Leyden benchmark only"
	@echo "  bench-native       - Run Native benchmark only"
	@echo "  bench-go           - Run Go benchmark only"
	@echo "  bench-rust         - Run Rust benchmark only"
	@echo "  bench-micronaut    - Run Micronaut benchmark only"
	@echo "  bench-crac         - Run Spring Boot + CRaC benchmark only"
	@echo "  bench-all          - Run all benchmarks (all JVM variants + native go rust micronaut crac)"
	@echo "  clean              - Clean build artifacts and Docker images"
	@echo "  help               - Show this help"
