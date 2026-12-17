Security considerations
Pass any value that comes from the fork's pull request (branch names, ref names, the head SHA) through an env: block, never by interpolating it directly into a run: shell command.

Validate extracted values (the head SHA, head branch, PR number, base ref) with a regex before using them in the checkout or scan steps.

Do not quote the scan action's args: values that reference ${{ }} expressions. Quoting can change how the action parses individual arguments.

Keep the analysis workflow's permissions as narrow as the steps above require, and never run fork-provided build commands (like mvn verify) directly in this workflow.

For a full working example, see this community thread and the referenced example repository workflow files.

Managing certificates for the SonarQube Cloud scan GitHub Action
If you use the sonarqube-scan-action for your GitHub Action and SonarQube Cloud is behind a secured proxy with certificates that need to be recognized by the GitHub runner, you’ll need to set the SONAR_ROOT_CERT environment variable in GitHub.

Troubleshooting
Scanner cannot resolve file paths in test coverage report
When using GitHub Action, the SonarScanner fails to resolve the paths within the test coverage report and raises the warning "Could not resolve <n> file paths in <file>".

You may resolve this problem by switching off relative_paths=True in the coverage settings.

"Container action is only supported on Linux" error
You may encounter this error if you use the SonarQube Scan GitHub Action before version 4, i.e. sonarcloud-github-action. This action is based on Docker and is only supported on Linux runners. In that case, move to sonarqube-scan-action (see Prerequisites).

"Container action is only supported on Linux" error
You may encounter this error if you use the SonarQube Scan GitHub Action before version 4, i.e. sonarcloud-github-action. This action is based on Docker and is only supported on Linux runners. In that case, move to sonarqube-scan-action (see Preqrequisites above).

"The job was not started because recent account payments have failed" error
You may encounter this GitHub error if your GitHub options are set to use a GitHub-hosted runner instead of your self-hosted runner. In this case, we recommend checking your GitHub options to ensure your self-hosted runner is selected.

"Failed to import SonarSource public key from all keyservers."
You may encounter this error if dirmngr is not installed in the runner. It is confirmed by those logs:


Ask

Copy
gpg: error running '/usr/bin/dirmngr': probably not installed
gpg: failed to start dirmngr '/usr/bin/dirmngr': Configuration error
gpg: can't connect to the dirmngr: Configuration error
gpg: keyserver receive failed: No dirmngr
Ensure that dirmngr is installed on the runner, or disable signature verification by setting skipSignatureVerification: true on your pipeline (not recommended).
