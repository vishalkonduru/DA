# GitLab CI/CD with Automated Testing and JAR Packaging

This lab creates a Java Maven application, tests it with JUnit 5, builds a JAR, and stores the JAR as a GitLab CI artifact.

## Project structure

```text
GitLab-CICD-Demo/
├── src/
│   ├── main/java/App.java
│   └── test/java/AppTest.java
├── pom.xml
└── .gitignore

.gitlab-ci.yml
```

## Java and Maven

The project targets Java 17. The GitLab runner uses the Docker image `maven:3.9-eclipse-temurin-17`, so Java and Maven do not need to be installed on the GitLab runner manually.

## Run locally in VS Code

Open a PowerShell terminal in the repository root (the folder containing `.gitlab-ci.yml`):

```powershell
java -version
javac -version
mvn -f GitLab-CICD-Demo/pom.xml clean test
mvn -f GitLab-CICD-Demo/pom.xml package
dir GitLab-CICD-Demo\target
```

The JAR is generated under `GitLab-CICD-Demo/target/`.

## Push to GitHub

From the repository root:

```powershell
git add .
git commit -m "Add GitLab CI automated testing and JAR packaging lab"
git push origin main
```

## Run this lab on GitLab

1. Create a blank project on GitLab.
2. Copy its HTTPS clone URL.
3. From this local repository folder, add GitLab as a second remote (replace the URL with your actual project URL):

```powershell
git remote add gitlab https://gitlab.com/YOUR_USERNAME/YOUR_PROJECT.git
git push -u gitlab main
```

The root-level `.gitlab-ci.yml` is detected automatically by GitLab. Open **Build > Pipelines** to watch the build, test, and package stages.

When all stages pass, open the successful **package** job and download its artifact. It contains the JAR from `GitLab-CICD-Demo/target/`.

## Important

- The test uses JUnit 5 and checks that `App.add(2, 3)` returns `5`.
- If a test fails, the test job fails and later pipeline stages do not run.
- The JAR artifact is retained for one week.
