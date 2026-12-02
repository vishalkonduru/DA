# GitHub CI/CD with Automated Testing and JAR Packaging

This lab builds a Java Maven application, runs JUnit 5 tests, packages the application into a JAR, and uploads the JAR as a GitHub Actions artifact.

## Project structure

```text
GitHub-JUnit-CICD-Demo/
├── src/
│   ├── main/java/App.java
│   └── test/java/AppTest.java
├── pom.xml
└── .gitignore
```

## Run locally in VS Code

Open PowerShell at the repository root:

```powershell
java -version
javac -version
mvn -f GitHub-JUnit-CICD-Demo/pom.xml clean test
mvn -f GitHub-JUnit-CICD-Demo/pom.xml package
dir GitHub-JUnit-CICD-Demo\target
```

## Push to GitHub

```powershell
git add .
git commit -m "Add JUnit automated testing and JAR packaging lab"
git push origin main
```

## Verify GitHub Actions

Open the repository's Actions tab. The workflow runs compile, test, package, and upload-artifact steps. Download the `github-junit-jar` artifact from the successful workflow run.

The test verifies that `App.add(2, 3)` returns `5`. A failing test causes the workflow to fail before packaging.
