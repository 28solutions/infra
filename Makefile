SHELL := /bin/bash

color ?= 1

.PHONY: all bootstrap provision storage deploy services for-each init lint plan detect-drift upgrade versions pending

all: services

bootstrap:
	$(MAKE) --directory bootstrap

provision: bootstrap
	$(MAKE) --directory provisioning

storage: bootstrap
	$(MAKE) --directory storage

deploy: provision storage
	$(MAKE) --directory deployment

services: deploy
	$(MAKE) --directory services

for-each:
	$(MAKE) --directory bootstrap $(MAKECMDGOALS)
	$(MAKE) --directory storage $(MAKECMDGOALS)
	$(MAKE) --directory provisioning $(MAKECMDGOALS)
	$(MAKE) --directory deployment $(MAKECMDGOALS)
	$(MAKE) --directory services $(MAKECMDGOALS)

init: for-each

lint: for-each

plan: for-each

detect-drift: for-each

upgrade: for-each

versions:
	@$(MAKE) --no-print-directory --directory provisioning versions
	@$(MAKE) --no-print-directory --directory deployment versions

# What the next release tag would apply: changes since the latest one.
# Lock files are left out: providers are pinned exactly in the .tf files,
# so their version bumps already show there without the hash noise.
pending:
	git pull --ff-only
	git --no-pager diff $$(git describe --tags --abbrev=0).. -- . ':(exclude)*.terraform.lock.hcl'
