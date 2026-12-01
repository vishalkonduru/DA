# GitHub CI/CD Demo

A basic Java application built with Maven and automatically packaged by GitHub Actions.

## Project structure

```text
GitHub-CICD-Demo/
├── src/main/java/App.java
├── pom.xml
└── .gitignore
```

## CI pipeline

On every push or pull request targeting `main`, GitHub Actions:
1. Checks out the source code.
2. Sets up JDK 21.
3. Builds the Maven project.
4. Uploads the generated JAR as a workflow artifact.

The generated JAR is available under **Actions → workflow run → Artifacts**.
