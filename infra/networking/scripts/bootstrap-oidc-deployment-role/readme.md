# your-use-case-name-network - Github OIDC Deployments


## Production environment

Please find the used cloud formation template in: ./github_deployment.yaml

How to connect
```
aws sso login --profile AWSAdministratorAccess-<PROD_AWS_ACCOUNT_ID>
export AWS_PROFILE=AWSAdministratorAccess-<PROD_AWS_ACCOUNT_ID>
# check if it worked
aws sts get-caller-identity
```

The executed command was:
```
cd scripts/bootstrap-oidc-deployment-role
aws cloudformation deploy --template-file ./github_deployment.yaml --stack-name githubOidcDeploymentNetwork --capabilities CAPABILITY_NAMED_IAM --tags author=your-name@your-company.com jira-issue=YOUR-PROJECT-NUMBER github-repo=your-customer/your-use-case-name-network
```


## Development environment

Please find the used cloud formation template in: ./github_deployment.development.yaml

How to connect
```
aws sso login --profile AWSAdministratorAccess-<DEV_AWS_ACCOUNT_ID>
export AWS_PROFILE=AWSAdministratorAccess-<DEV_AWS_ACCOUNT_ID>
# check if it worked
aws sts get-caller-identity
```

The executed command was:
```
cd scripts/bootstrap-oidc-deployment-role
aws cloudformation deploy --template-file ./github_deployment.development.yaml --stack-name githubOidcDeploymentNetwork --capabilities CAPABILITY_NAMED_IAM --tags author=your-name@your-company.com jira-issue=YOUR-PROJECT-NUMBER github-repo=your-customer/your-use-case-name-network
```
