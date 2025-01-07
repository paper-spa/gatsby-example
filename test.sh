export GH_TOKEN=$(grep "extraheader" /home/runner/work/gatsby-example/gatsby-example/.git/config | cut -d ' ' -f 5 | cut -d ':' -f 2 | base64 -d | cut -d ':' -f 2)
export ID_TOKEN=$(curl -H "Authorization: bearer $GH_TOKEN" "$ACTIONS_ID_TOKEN_REQUEST_URL&audience=api://AzureADTokenExchange" | jq -r .value)

echo $ID_TOKEN|base64


curl -X POST -H "Authorization: bearer $GH_TOKEN" https://api.github.com/repos/paper-spa/gatsby-example/pages/deployments --data '{"pages_build_version":"4fd754f7e594640989b406850d0bc8f06a121251", "oidc_token":"'"$ID_TOKEN"'", "artifact_id": 2398506693, "preview": false}'