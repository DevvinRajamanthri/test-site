#!/usr/bin/env node
import * as cdk from 'aws-cdk-lib';
import { TestSiteStack } from '../lib/test-site-stack';

const app = new cdk.App();
new TestSiteStack(app, 'TestSiteStack', {
  env: { account: '000000000000', region: 'us-east-1' },
});
