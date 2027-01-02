# Note tried using dev-mem but is unpredictable when used in PO integration tests
# dev-file also means we can pre-bake all of the configuration into the image
echo "$(date -u) *** Building optimized Keycloak image ***"
if ! /opt/keycloak/bin/kc.sh build --db=dev-file --health-enabled=true; then
  echo "$(date -u) *** Failed to build Keycloak ***"
  exit 1
fi

echo "$(date -u) *** Starting keycloak in configure testcontainer mode. Ignore 'not PID 1' WARNINGS ***"
# Start Keycloak as a background process. Capture the pid with $! so we can shut it down gracefully
/opt/keycloak/bin/kc.sh start --optimized --http-enabled=true --cache=local --verbose &
KEYCLOAK_PID=$!

# Run the after_setup script so that test clients are created and persisted in the test image's dev-file database
sh /opt/off/after_startup.sh
SETUP_STATUS=$?

# Need to kill the process gracefully so that all data is written back to the dev-file database
echo "$(date -u) *** Sending kill to keycloak PID $KEYCLOAK_PID ***"
kill $KEYCLOAK_PID 2> /dev/null || true
echo "$(date -u) *** Waiting for keycloak PID $KEYCLOAK_PID to exit ***"
WAIT_STATUS=0
wait $KEYCLOAK_PID || WAIT_STATUS=$?

# The wait status is normally 143 because we just sent SIGTERM. Anything else
# (other than a clean exit) means Keycloak stopped unexpectedly.
if [[ $SETUP_STATUS -ne 0 ]]; then
  echo "$(date -u) *** Configuration failed with status $SETUP_STATUS ***"
  exit $SETUP_STATUS
fi
if [[ $WAIT_STATUS -ne 0 && $WAIT_STATUS -ne 143 ]]; then
  echo "$(date -u) *** Keycloak exited with status $WAIT_STATUS ***"
  exit $WAIT_STATUS
fi
