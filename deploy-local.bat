@echo off
echo Setting up AWS credentials for LocalStack...
set AWS_ACCESS_KEY_ID=test
set AWS_SECRET_ACCESS_KEY=test
set AWS_DEFAULT_REGION=us-east-1
set AWS_ACCOUNT_ID=000000000000

echo Starting LocalStack with Docker Compose...
docker-compose up -d

echo Waiting for LocalStack to be ready...
:wait_loop
powershell -Command "try { Invoke-WebRequest -Uri http://localhost:4566/_localstack/health -UseBasicParsing | Out-Null; exit 0 } catch { exit 1 }"
if %errorlevel% neq 0 (
    echo Still waiting...
    timeout /t 2 /nobreak >nul
    goto wait_loop
)
echo LocalStack is ready!

echo Building TypeScript...
npm run build

echo Bootstrapping CDK...
cmd /c "set AWS_ACCESS_KEY_ID=test && set AWS_SECRET_ACCESS_KEY=test && set AWS_DEFAULT_REGION=us-east-1 && set AWS_ACCOUNT_ID=000000000000 && npm run cdklocal bootstrap"

echo Deploying to LocalStack...
cmd /c "set AWS_ACCESS_KEY_ID=test && set AWS_SECRET_ACCESS_KEY=test && set AWS_DEFAULT_REGION=us-east-1 && set AWS_ACCOUNT_ID=000000000000 && npm run cdklocal deploy"

echo Deployment complete!
echo API Gateway URL: http://localhost:4566/restapis/*/dev/_user_request_/