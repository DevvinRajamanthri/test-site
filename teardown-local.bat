@echo off
echo Setting up AWS credentials for LocalStack...
set AWS_ACCESS_KEY_ID=test
set AWS_SECRET_ACCESS_KEY=test
set AWS_DEFAULT_REGION=us-east-1
set JSII_SILENCE_WARNING_UNTESTED_NODE_VERSION=1

echo Destroying CDK stack...
npx cdklocal destroy --force

echo Stopping LocalStack...
docker-compose down

echo Teardown complete!