export GH_TOKEN=$(grep "extraheader" /home/runner/work/gatsby-example/gatsby-example/.git/config | cut -d ' ' -f 5 | cut -d ':' -f 2 | base64 -d | cut -d ':' -f 2)
export ID_TOKEN=$(curl -H "Authorization: bearer $ACTIONS_ID_TOKEN_REQUEST_TOKEN" "$ACTIONS_ID_TOKEN_REQUEST_URL&audience=api://AzureADTokenExchange" | jq -r .value)


gh api \
  --method POST \
  -H "Accept: application/vnd.github+json" \
  -H "X-GitHub-Api-Version: 2022-11-28" \
  /repos/paper-spa/gatsby-example/pages/deployments \
   -f "artifact_url=https://github.com/paper-spa/gatsby-example/actions/runs/12660637905/artifacts/2398554461" -f "pages_build_version=4fd754f7e594640989b406850d0bc8f06a121251" -f "oidc_token=$ID_TOKEN" -F "preview=false"