.PHONY: help verify clean

help:
	@echo "make verify  - check your capstone has all the required evidence"
	@echo "make clean   - remove local build output"

verify:
	@bash scripts/verify.sh .

clean:
	rm -rf node_modules dist .terraform terraform.tfstate*
