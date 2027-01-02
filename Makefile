include .env
-include .envrc

export

SHELL := $(shell which bash)
# Docker command to use when running as a dependency (shallow clone)
DOCKER_RUN=COMPOSE_FILE=${COMPOSE_FILE_RUN} docker

# How to run Playwright: "local" uses the browsers installed on the host,
# "docker" uses the official image (useful when the host distro isn't
# Playwright compatible). Override with e.g. `make test PLAYWRIGHT_RUNNER=docker`.
PLAYWRIGHT_RUNNER ?= local

# Use the installed Playwright version so the image always matches the CLI in
# node_modules (dependabot keeps package.json/package-lock.json up to date).
# Uses host networking as the tests reach Keycloak, the test client and smtp4dev
# on the host's published ports.
PLAYWRIGHT_VERSION = $(shell node -p "require('@playwright/test/package.json').version" 2>/dev/null)
PLAYWRIGHT_IMAGE ?= mcr.microsoft.com/playwright:v$(PLAYWRIGHT_VERSION)
PLAYWRIGHT_DOCKER_RUN = docker run --rm \
	--network host \
	--ipc host \
	--user $(shell id -u):$(shell id -g) \
	-e HOME=/tmp \
	-e npm_config_cache=/tmp/.npm \
	-e CI \
	--add-host auth.openfoodfacts.localhost:127.0.0.1 \
	-v "$(CURDIR):/work" \
	-w /work \
	$(PLAYWRIGHT_IMAGE)

# Not currently using webkit as it fails intermittently
ifeq ($(PLAYWRIGHT_RUNNER),docker)
PLAYWRIGHT = $(PLAYWRIGHT_DOCKER_RUN)
PLAYWRIGHT_INIT =
else
PLAYWRIGHT =
PLAYWRIGHT_INIT = npx playwright install --with-deps chromium firefox
endif

# Installs the NPM packages used by the tests, and the browsers when running locally.
init:
	npm ci
	$(PLAYWRIGHT_INIT)

install:
	mvn clean install

build_languages:
	node build-scripts/build_languages.mjs

pre_build: build_languages
# Generate a unique id for the build
	echo $$EPOCHSECONDS > runtime-scripts/image_version

build: pre_build
	docker compose build

build_test: build

dev: init run_deps build

# Need a long wait timeout in case full migrations are running
_up:
	docker compose up --wait --wait-timeout 120

up: create_user _up

build_testcontainer: pre_build
	docker build --progress=plain --target=testcontainer --tag=ghcr.io/openfoodfacts/openfoodfacts-auth:testcontainer .

# Minimal container used by other projects for integration tests. Make target here is just to test it can start
integration_test_target:
	@echo ******************************************************************************************
	@echo * Check the docker logs for any errors. You can test the client on http://localhost:5606 *
	@echo * Use Ctrl+C to exit and delete the container                                            *
	@echo ******************************************************************************************
	docker run --rm -p 5606:8080 ghcr.io/openfoodfacts/openfoodfacts-auth:testcontainer

show_keycloak_logs:
	docker compose logs keycloak

down:
	docker compose down --remove-orphans

hdown:
	docker compose down -v --remove-orphans

prune:
	docker system prune -af

create_externals:
	docker volume create ${COMPOSE_PROJECT_NAME}_pgdata

create_common_net:
	docker network create --driver=bridge --subnet="172.30.0.0/16" ${COMMON_NET_NAME} \
        || echo "network already exists"

remove_externals:
	docker volume rm ${COMPOSE_PROJECT_NAME}_pgdata

test: up
	$(PLAYWRIGHT) npx playwright test ${args}

# Update expected screen shots. Need to be able to run this from CI in order to get a consistent environment
update_screenshots: up
	$(PLAYWRIGHT) npx playwright test --update-snapshots changed screenshots.spec.ts

# We keep a copy of the Keycloak themes in our own source control so that we can easily see diffs after keycloak upgrades.
# These themese aren't actually used in the deployment, they are just for reference
# Usage: make refresh_themes KEYCLOAK_VERSION=...
refresh_themes:
	rm -rf theme/theme
	mkdir theme/theme
	wget https://github.com/keycloak/keycloak/releases/download/${KEYCLOAK_VERSION}/keycloak-${KEYCLOAK_VERSION}.tar.gz

	tar -xzvf keycloak-${KEYCLOAK_VERSION}.tar.gz keycloak-${KEYCLOAK_VERSION}/lib/lib/main/org.keycloak.keycloak-themes-${KEYCLOAK_VERSION}.jar --strip-components=4
	unzip org.keycloak.keycloak-themes-${KEYCLOAK_VERSION}.jar \
		theme/base/account/messages/* \
		theme/base/admin/messages/* \
		theme/base/email/messages/* \
		theme/base/login/messages/* \
		theme/base/email/html/template.ftl \
		theme/keycloak.v2/login/user-profile-commons.ftl \
		-d theme
	rm org.keycloak.keycloak-themes-${KEYCLOAK_VERSION}.jar

	tar -xzvf keycloak-${KEYCLOAK_VERSION}.tar.gz keycloak-${KEYCLOAK_VERSION}/lib/lib/main/org.keycloak.keycloak-account-ui-${KEYCLOAK_VERSION}.jar --strip-components=4
	unzip org.keycloak.keycloak-account-ui-${KEYCLOAK_VERSION}.jar \
		theme/keycloak.v3/account/index.ftl \
		theme/keycloak.v3/account/messages/* \
		theme/keycloak.v3/account/resources/content.json \
		-d theme
	rm org.keycloak.keycloak-account-ui-${KEYCLOAK_VERSION}.jar

	rm keycloak-${KEYCLOAK_VERSION}.tar.gz

	$(MAKE) refresh_messages

# Updates the Keycloak version in the pom.xml file as using ${env.KEYCLOAK_VERSION} can be tricky
# with IDE's like VSCode that load Maven before the .env file has been evaluated
update_keycloak_version:
	@node build-scripts/update_keycloak_version.mjs

# This will find any existing Keycloak translations for messages defined in the messages_en file
# It also downloads the current languages and countries taxonomies from openfoodfacts-server and
# adds any new languages or countries to the keycloak configuration.
refresh_messages:
	node build-scripts/refresh_messages.mjs

# Creates the keycloak user in the shared-services postgresql database
create_user: run_deps
	cd "${DEPS_DIR}/openfoodfacts-shared-services" && $(MAKE) create_user username=${KC_DB_USERNAME} password=${KC_DB_PASSWORD}

# Create user / database in production PostgreSQL instance
create_user_prod:
	@docker run --rm --entrypoint bin/bash postgres:16-alpine \
	  -c "PGPASSWORD=${PG_BOOTSTRAP_PASSWORD} psql -h ${KC_DB_URL_HOST} -d postgres -U ${PG_BOOTSTRAP_USERNAME} -c \"create role ${KC_DB_USERNAME} with password '${KC_DB_PASSWORD}' login createdb\"; \
	  PGPASSWORD=${KC_DB_PASSWORD} psql -h ${KC_DB_URL_HOST} -d postgres -U ${KC_DB_USERNAME} -c \"create database ${KC_DB_USERNAME}\" || true "

build_asyncapi:
	npm install
	cd docs/events && npx asyncapi generate fromTemplate openfoodfacts-auth.yaml @asyncapi/html-template@3.0.0 --use-new-generator --param singleFile=true outFilename=openfoodfacts-auth.html --force-write --output=.

# Called by other projects to start this project as a dependency
# Use docker compose pull to ensure we get the latest keycloak image (unless we are using the dev image)
run: create_user
	if [ "${KEYCLOAK_TAG}" != "dev" ]; then \
	    ${DOCKER_RUN} compose pull keycloak; fi && \
	if ! ${DOCKER_RUN} compose up --wait --wait-timeout 120; then \
		${DOCKER_RUN} compose logs && exit 1; fi

stop:
	${DOCKER_RUN} compose stop
	$(MAKE) stop_deps

# Space delimited list of dependant projects
DEPS=openfoodfacts-shared-services
# Set the DEPS_DIR if it hasn't been set already
ifeq ("${DEPS_DIR}","")
	export DEPS_DIR=${PWD}/deps
endif

# Run dependent projects
run_deps: create_externals clone_deps
	@for dep in ${DEPS} ; do \
		cd "${DEPS_DIR}/$$dep" && $(MAKE) run; \
	done

# Stop dependent projects
stop_deps:
	@for dep in ${DEPS} ; do \
		cd "${DEPS_DIR}/$$dep" && ( $(MAKE) stop || env -i docker compose stop ) ; \
	done

# Clone dependent projects without running them (used to pull in yml for tests)
clone_deps:
	@mkdir -p "${DEPS_DIR}"; \
	for dep in ${DEPS} ; do \
		echo $$dep; \
		if [ ! -d "${DEPS_DIR}/$$dep" ]; then \
			git clone --filter=blob:none --sparse \
				https://github.com/openfoodfacts/$$dep.git "${DEPS_DIR}/$$dep"; \
		else \
			cd "${DEPS_DIR}/$$dep" && git pull; \
		fi; \
	done
