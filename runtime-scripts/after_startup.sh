function wait_for_keycloak() {
  local -r MAX_WAIT=120
  local config_command
  local wait_time

  config_command="/opt/keycloak/bin/kcadm.sh config credentials --server http://localhost:8080 --user $KC_BOOTSTRAP_ADMIN_USERNAME --password $KC_BOOTSTRAP_ADMIN_PASSWORD --realm master"
  wait_time=0

  # Waiting for the application to return a 200 status code.
  until ${config_command}; do
    if [[ ${wait_time} -ge ${MAX_WAIT} ]]; then
      echo "$(date -u) *** The application service did not start within ${MAX_WAIT} seconds. Aborting. ***"
      exit 1
    else
      echo "$(date -u) *** Waiting (${wait_time}/${MAX_WAIT}) ... ***"
      sleep 1
      ((++wait_time))
    fi
  done

  echo "$(date -u) *** Keycloak is now accepting requests. ***"
}

# Docker healthcheck waits for this file to appear and for port to be open
rm -f /tmp/health

# Waiting for Keycloak to start before proceeding with the configurations.
wait_for_keycloak

# Keycloak is running. Check to see if if this is a new build, in which case apply realm settings
# Note the /opt/off folder holds read-only data and ~/off holds data that is generated during script runs
# They are kept separate as we mount /opt/off to a local folder during development to avoid rebuilds but that
# creates permission issues in GitHub actions if we attempt to write back to the folder from the container
if [ -f ~/off/deployed_image_id ] && [[ `cat /opt/off/image_id` == `cat ~/off/deployed_image_id` ]]; then
    echo "$(date -u) *** Build is unchanged ***"
else
  echo "$(date -u) *** Configuring Keycloak ***"

  REALM_DISPLAY_NAME="Open Food Facts"
  if [[ "$KEYCLOAK_STARTUP" == "dev" ]]; then
    REALM_DISPLAY_NAME="Open Food Facts [DEV]"
  elif [[ "$KEYCLOAK_STARTUP" == "staging" ]]; then
    REALM_DISPLAY_NAME="Open Food Facts [STAGING]"
  fi

  # Migrate old realm name
  echo "$(date -u) *** Checking if open-products-facts realm exists ***"
  /opt/keycloak/bin/kcadm.sh get realms/open-products-facts --fields realm &> /dev/null
  if [[ $? == 0 ]]; then
    echo "$(date -u) *** Renaming realm ***"
    /opt/keycloak/bin/kcadm.sh update realms/open-products-facts -s realm=openfoodfacts -s displayName="$REALM_DISPLAY_NAME"
  else
    # Import (not performed at startup) does not interpolate variables https://github.com/keycloak/keycloak/issues/12069
    echo "$(date -u) *** Checking if realm exists ***"
    /opt/keycloak/bin/kcadm.sh get realms/openfoodfacts --fields realm &> /dev/null
    if [[ $? != 0 ]]; then
      echo "$(date -u) *** Importing realm ***"
      /opt/keycloak/bin/kcadm.sh create realms -f /opt/off/openfoodfacts_realm.json
    fi
  fi

  # Note the realm import won't update an existing realm so the following are done explicitly as they
  # are more likely to change between releases
  # We use printf to do this as envsubst isn't available in the standard Keycloak image
  # Need to make sure arguments are added in the right order. 
  # Note refresh_messages will sort JSON templates alphabetically by key. 
  REALM_SETTINGS=$(cat /opt/off/realm_settings_template.json)

  # These are the current placeholders, in order. Note these are sorted
  # displayName
  # smtpServer.auth
  # smtpServer.fromDisplayName
  # smtpServer.host
  # smtpServer.password
  # smtpServer.port
  # smtpServer.user
  printf "$REALM_SETTINGS" \
    "$REALM_DISPLAY_NAME" \
    "$SMTP_AUTH" \
    "$REALM_DISPLAY_NAME" \
    "$SMTP_SERVER" \
    "$SMTP_PASSWORD" \
    "$SMTP_PORT" \
    "$SMTP_USER" \
    > ~/off/interpolated_realm_settings.json

  # Apply latest settings, e.g. SMTP server
  echo "$(date -u) *** Applying realm settings ***"
  /opt/keycloak/bin/kcadm.sh update realms/openfoodfacts -f ~/off/interpolated_realm_settings.json
  # Set up user attributes
  echo "$(date -u) *** Configuring user profiles ***"
  /opt/keycloak/bin/kcadm.sh update users/profile -r openfoodfacts -f /opt/off/users_profile.json

  # Include name in standard access token
  echo "$(date -u) *** Adding name to token profile [ignore duplicate errors] ***"
  /opt/keycloak/bin/kcadm.sh create client-scopes/e100d014-3f1d-4075-9777-643deeda8811/protocol-mappers/add-models -r openfoodfacts -f /opt/off/name_profile.json

  # Add the API audience and standard scopes so that access tokens are bound to the ProductOpener API.
  # Note the realm update above does not process clientScopes or clients, so this is done explicitly here.
  # See AUDIENCE_AND_SCOPES.md for details.
  echo "$(date -u) *** Configuring API audience and standard scopes ***"
  for SCOPE_FILE in client_scope_off_api.json client_scope_products_read.json client_scope_products_write.json
  do
    case "$SCOPE_FILE" in
      client_scope_off_api.json) SCOPE_NAME="off-api" ;;
      client_scope_products_read.json) SCOPE_NAME="products:read" ;;
      client_scope_products_write.json) SCOPE_NAME="products:write" ;;
    esac
    echo "$(date -u) *** Checking if client scope $SCOPE_NAME exists ***"
    EXISTING_SCOPE=$(/opt/keycloak/bin/kcadm.sh get client-scopes -r openfoodfacts --fields name 2> /dev/null | grep -cF "\"$SCOPE_NAME\"")
    if [[ "$EXISTING_SCOPE" == "0" ]]; then
      echo "$(date -u) *** Creating client scope $SCOPE_NAME ***"
      /opt/keycloak/bin/kcadm.sh create client-scopes -r openfoodfacts -f /opt/off/$SCOPE_FILE || true
    fi
  done

  # Bind all tokens to the API audience and allow reading product data by default
  echo "$(date -u) *** Assigning realm default client scopes ***"
  /opt/keycloak/bin/kcadm.sh update default-default-client-scopes/400fc1a5-e2e7-403e-b76b-fb1b45df2ea5 -r openfoodfacts &> /dev/null || true
  /opt/keycloak/bin/kcadm.sh update default-default-client-scopes/54de9610-c39f-42ed-b51f-48145582e2a3 -r openfoodfacts &> /dev/null || true
  /opt/keycloak/bin/kcadm.sh update default-optional-client-scopes/f6406774-df2f-4440-86f1-a68a0d48d79a -r openfoodfacts &> /dev/null || true

  # Assign the API scopes to the first-party clients
  for CLIENT_ID in hoppscotch ProductOpener; do
    echo "$(date -u) *** Assigning API scopes to client $CLIENT_ID ***"
    CLIENT_UUID=$(/opt/keycloak/bin/kcadm.sh get clients/?clientId=$CLIENT_ID -r openfoodfacts --fields id 2> /dev/null | sed -n 's/.*"id"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -1)
    if [[ -n "$CLIENT_UUID" ]]; then
      for SCOPE_UUID in 400fc1a5-e2e7-403e-b76b-fb1b45df2ea5 54de9610-c39f-42ed-b51f-48145582e2a3 f6406774-df2f-4440-86f1-a68a0d48d79a; do
        /opt/keycloak/bin/kcadm.sh update clients/$CLIENT_UUID/default-client-scopes/$SCOPE_UUID -r openfoodfacts &> /dev/null || true
      done
    else
      echo "$(date -u) *** Client $CLIENT_ID not found, skipping ***"
    fi
  done

  cp /opt/off/image_id ~/off/deployed_image_id
fi

# Only create test clients in dev or test mode.
if [[ "$KEYCLOAK_STARTUP" == "dev" ]] || [[ "$KEYCLOAK_STARTUP" == "test" ]]; then
  echo "$(date -u) *** Creating test clients ***"
  # Create clients
  for CLIENT_ID in OFF test_client test_public_client
  do
    echo "$(date -u) *** Checking if client $CLIENT_ID exists ***"
    EXISTING_CLIENT=$(/opt/keycloak/bin/kcadm.sh get clients/?clientId=$CLIENT_ID -r openfoodfacts  --fields clientId)
    if [[ "$EXISTING_CLIENT" == "[ ]" ]];then
      echo "$(date -u) *** Creating client $CLIENT_ID ***"
      /opt/keycloak/bin/kcadm.sh create clients -r openfoodfacts -f /opt/off/$CLIENT_ID.json
    fi
  done
  # The off client has additional permissions but can't import client role mappings with the user. Note generated user name is always in lower case
  echo "$(date -u) *** Assigning role mappings for client OFF ***"
  /opt/keycloak/bin/kcadm.sh add-roles -r openfoodfacts --uusername service-account-off --cclientid realm-management --rolename manage-users --rolename query-users
  echo "$(date -u) *** Test clients created ***"
fi

echo Healthy > /tmp/health
echo "$(date -u) *** Keycloak is healthy ***"
