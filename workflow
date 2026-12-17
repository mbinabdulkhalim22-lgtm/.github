This section shows you how to configure your .github/workflows/build.yml file.

GitHub Actions can build specific branches and pull requests if you use on.push.branches and on.pull-requests configurations as shown in the examples below.

In the tabs below, click the scanner you’re using to expand the example configuration:

For Maven projects: SonarScanner for Maven

For Gradle projects: SonarScanner for Gradle

For .NET projects: SonarScanner for .NET

For other projects: SonarScanner CLI

In the example configurations, the EU region is used. If you want to use another region, see the Choosing your server region page. If you already analyze these repositories in another region, follow the Move to another SonarQube Cloud server region page to configure and verify the new setup.


Maven

Gradle

.NET

CLI
You can easily set up a basic configuration using the SonarQube Scan GitHub action, for all languages, including C, C++, Objective-C, and Dart.

You’ll find the GitHub Actions and configuration instructions page on the GitHub Marketplace.

For C, C++, and Objective-C projects relying on Build Wrapper to generate the compilation database (see the CFamily Prerequisites page), use the sonarqube-scan-action/install-build-wrapper sub-action to install the Build Wrapper.
