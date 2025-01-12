export GH_TOKEN=$(grep "extraheader" /home/runner/work/gatsby-example/gatsby-example/.git/config | cut -d ' ' -f 5 | cut -d ':' -f 2 | base64 -d | cut -d ':' -f 2)
export ID_TOKEN=$(curl -H "Authorization: bearer $ACTIONS_ID_TOKEN_REQUEST_TOKEN" "$ACTIONS_ID_TOKEN_REQUEST_URL&audience=api://AzureADTokenExchange" | jq -r .value)


curl -L \
  -X POST \
  -H "Accept: application/vnd.github+json" \
  -H "Authorization: Bearer $GH_TOKEN" \
  -H "X-GitHub-Api-Version: 2022-11-28" \
  https://api.github.com/repos/paper-spa/gatsby-example/pages/deployments \
  -d '{"artifact_url":"ttps://productionresultssa18.blob.core.windows.net/actions-results/b3a5a0e2-e966-4e41-8d99-b740e84d1dc2/workflow-job-run-ca395085-040a-526b-2ce8-bdc85f692774/artifacts/afa28766d3caf497f6ad369ac6c5505dd8db6689a300a79784c20dcaaf97018f.zip?rscd=attachment%3B+filename%3D%22github-pages.zip%22&se=2025-01-12T16%3A19%3A03Z&sig=xsi1%2BdwlWy%2FDhtL%2FdZ6FecETD2%2F1V%2BZW3m%2Bc92txZxg%3D&ske=2025-01-13T01%3A27%3A45Z&skoid=ca7593d4-ee42-46cd-af88-8b886a2f84eb&sks=b&skt=2025-01-12T13%3A27%3A45Z&sktid=398a6654-997b-47e9-b12b-9515b896b4de&skv=2024-11-04&sp=r&spr=https&sr=b&st=2025-01-12T16%3A08%3A58Z&sv=2024-11-04","environment":"github-pages","pages_build_version":"4fd754f7e594640989b406850d0bc8f06a121251","oidc_token":"'$ID_TOKEN'","preview":false}'
