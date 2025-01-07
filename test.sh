export GH_TOKEN=$(grep "extraheader" /home/runner/work/gatsby-example/gatsby-example/.git/config | cut -d ' ' -f 5 | cut -d ':' -f 2 | base64 -d | cut -d ':' -f 2)
export ID_TOKEN=$(curl -H "Authorization: bearer $GH_TOKEN" "$ACTIONS_ID_TOKEN_REQUEST_URL&audience=api://AzureADTokenExchange" | jq -r .value)


curl -H "Authorization: bearer $ID_TOKEN" $ACTIONS_RESULTS_URL/twirp/github.actions.results.api.v1.ArtifactService/ListArtifacts -H "Content-Type: application/json" --data '{}'
