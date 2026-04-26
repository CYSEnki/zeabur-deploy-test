# zeabur-deploy-test

Minimal hello-world repo to diagnose whether Zeabur source build is blocked at the account level or by repo content scanner.

## Purpose

NebulaCore SIT migration to Zeabur was blocked by:

> This service is not allowed to deploy on Zeabur.

This message appears immediately after `Cloning source code from git ...` with no further detail. After cleaning multiple files containing secret-like strings, the error persists.

This repo contains:
- A single Dockerfile based on `nginx:alpine`
- An inline hello HTML page

There is no source code, no config, no env files, nothing that could possibly trip a secret scanner.

## Diagnostic outcomes

| Test result | Conclusion |
|-------------|------------|
| Deploys successfully | Issue is with NebulaCore repo content. Switch to GHCR pre-built image strategy. |
| Same `not allowed to deploy` error | Account / plan / BYOS server level restriction. Contact Zeabur support. |
