DAY ?= $(shell date +%-d)
DIR := $(shell printf "day%02d" $(DAY))

.PHONY: new run test bench vet

new:      ## založí den: make new DAY=3
	@./scripts/new.sh $(DAY)

run:      ## spustí řešení: make run DAY=3
	@cd $(DIR) && go run .

test:     ## testy na příkladu: make test DAY=3
	@go test ./$(DIR)/ -v

bench:    ## benchmarky: make bench DAY=3
	@go test ./$(DIR)/ -bench=. -benchmem

vet:
	@go vet ./...
