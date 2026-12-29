# springboot-openshift-demo

Spring Boot 3 / Java 21 app. Pipeline (GitHub Actions): **build + test -> publish jar to Artifactory -> download that jar from Artifactory -> build container image -> push to Artifactory Docker repo -> deploy to OpenShift**.

## One-time setup

1. **GitHub**: create a repo and push this folder to `main`.
2. **Artifactory** (e.g. JFrog free cloud): create a *Maven* repo (local) and a *Docker* repo (local). Create an access token / API key.
3. **OpenShift** (e.g. Red Hat Developer Sandbox): note your namespace and the API server URL; copy a login token (`oc login` command from the web console -> "Copy login command").
4. In GitHub: **Settings -> Secrets and variables -> Actions**, add:

| Secret | Example |
|---|---|
| `ARTIFACTORY_URL` | `https://myname.jfrog.io` |
| `ARTIFACTORY_USER` | your Artifactory user/email |
| `ARTIFACTORY_TOKEN` | access token |
| `ARTIFACTORY_MAVEN_REPO` | `demo-maven-local` |
| `ARTIFACTORY_DOCKER_REPO` | `demo-docker-local` |
| `ARTIFACTORY_DOCKER_REGISTRY` | `myname.jfrog.io` (host only) |
| `OPENSHIFT_SERVER` | `https://api.<cluster>:6443` |
| `OPENSHIFT_TOKEN` | token from the console (Sandbox tokens expire; refresh when deploy fails with 401) |
| `OPENSHIFT_NAMESPACE` | `myname-dev` |

5. Push to `main` (or run the workflow manually). The deploy step prints the app URL; open `<url>/hello`.

## Notes
- Version is `1.0.<run number>`; each run publishes an immutable jar and an image with the same tag.
- Never commit tokens; they belong only in GitHub secrets.
- Local build: `./gradlew build` (Java 21 required).
