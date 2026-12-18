# Exercise 15e - Docker in CI/CD

## Task 1: Dockerfile

- `--omit=dev` installs production dependencies without 
  installing the development dependencies.
- `.dockerignore` excludes unnecessary files from the
  Docker build context. I excluded node_modules,
  environment files, Git files, logs, coverage and
  VS Code settings.
- `USER node` runs the application as a non-root user,
  reducing the security risks inside the container.
- I selected node:22.24.0-slim because it specifies
  the Node.js major, minor and patch version, making
  builds more predictable than the moving node:22-slim tag.

Expected output: [write what you expected]

Actual output: [paste what your terminal displayed]

## Task 2: Docker Hub account and token

A GitHub Actions variable stores non-sensitive configuration,
such as my Docker Hub username.

A GitHub Actions secret stores sensitive information,
such as access tokens. It is encrypted and GitHub attempts
to mask its value in workflow logs.

If my token is leaked, I must immediately revoke it on
Docker Hub, generate a new token, update the GitHub secret
and investigate any unauthorized activity.

## Task 3: Build and push in the workflow

The `needs` keyword defines a dependency between jobs.
The docker job only runs after the lint-format-test job
has succeeded. If a test fails, the docker job is skipped.

For pull requests, the image is only built to verify
that it can be created successfully.

When changes are pushed to main, the image is built
and published to Docker Hub with two tags: latest
and the full commit SHA.

This prevents untested changes from being published.

The token is passed through --password-stdin instead
of a command-line argument to reduce the risk of
exposing credentials in logs or shell history.