# CI Demo Project (Maven + Jenkins/GitLab + Blue/Green)

Proyecto de ejemplo para cumplir con **Actividad 1, 2 y 3**:

- **Actividad 1**: Repositorio Git con flujo de ramas (GitFlow o Trunk-Based) y `pom.xml` con dependencias de pruebas.
- **Actividad 2**: Pipeline de CI (Jenkinsfile y/o `.gitlab-ci.yml`) con stages de *build* y pruebas automatizadas (unitarias e integración).
- **Actividad 3**: Pipeline de *deployment* con *acceptance tests* y estrategia **Blue/Green** con rollback.

## Estructura
```text
ci-demo-project/
├── Jenkinsfile
├── .gitlab-ci.yml
├── pom.xml
├── README.md
├── src/
│   ├── main/java/com/example/app/App.java
│   └── test/java/com/example/app/{AppTest.java, integration/AppIT.java, ui/GoogleSearchUITest.java}
└── deploy/
    ├── docker-compose.yml
    ├── nginx/
    │   ├── proxy.conf
    │   ├── upstream-blue.conf
    │   └── upstream-green.conf
    ├── html/
    │   ├── index-blue.html
    │   └── index-green.html
    ├── acceptance-tests.sh
    ├── blue-green.sh
    └── rollback.sh
```

## Flujo de ramas sugerido
- **GitFlow**: `main` (producción), `develop` (integración), *feature/*, *release/*, *hotfix/*.
- **Trunk-Based**: `main` como rama única + *feature* cortas a través de *PRs*.
> Usa el que prefieras; el proyecto funciona con ambos.

## Requisitos
- Java 17+
- Maven 3.9+
- Docker + Docker Compose (para despliegue Blue/Green y acceptance tests)
- (Opcional) Chrome/Chromium para pruebas UI con Selenium en modo *headless*

## Construcción y pruebas
```bash
mvn -q -B -DskipTests=false clean verify
```
Ejecuta unit tests y de integración (Failsafe). Para activar UI tests:
```bash
mvn -P ui-tests -DrunUi=true -DskipTests=false clean verify
```

## Pipelines
- **Jenkins**: Usa `Jenkinsfile`.
- **GitLab CI/CD**: Usa `.gitlab-ci.yml`.

## Despliegue Blue/Green (Actividad 3)
Levanta un *proxy* Nginx y dos variantes de *app* estática (Blue y Green) que simulan versiones.
```bash
cd deploy
./blue-green.sh up blue   # despliega versión BLUE
./acceptance-tests.sh     # pruebas de aceptación contra BLUE
./blue-green.sh switch green  # cambia el tráfico a GREEN
./acceptance-tests.sh         # verifica GREEN
# Si falla, rollback:
./rollback.sh
```
Para apagar todo:
```bash
./blue-green.sh down
```

## Evidencias
- Captura de *pipeline* exitoso (Jenkins o GitLab).
- Capturas de `acceptance-tests.sh` mostrando OK en ambos colores.
- Logs/Artefactos de Maven (`target/surefire-reports` y `target/failsafe-reports`).

---
© 2025 CI Demo Project
