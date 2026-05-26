# Jakarta EE IoC Demo

Application Jakarta EE simple avec servlet, JSP et injection CDI.

## Structure

- `src/main/java/com/example/servlet/CoefficientServlet.java`
- `src/main/java/com/example/service/CoefficientService.java`
- `src/main/webapp/index.jsp`
- `src/main/webapp/WEB-INF/web.xml`
- `pom.xml`

## Fonctionnalités

- `GET /coefficient` affiche un message par défaut si aucun paramètre n'est fourni.
- `POST /coefficient` soumet `module` et `coeff` via formulaire.
- `CoefficientService` est injecté via CDI (`@Inject`).

## Construction

1. Installer Maven.
2. Exécuter :

```bash
mvn clean package
```

## Déploiement

1. Copier `target/jakarta-coefficient-app.war` dans un serveur compatible Jakarta EE 9/10, par exemple Payara, TomEE ou WildFly.
2. Accéder à l'URL d'application.

## Test rapide

- Ouvrir `/index.jsp` ou `/coefficient`.
- Soumettre le formulaire pour afficher le message injecté.

## تشغيل محلي مع Tomcat

1. شغّل البناء أولاً:

```powershell
Set-Location 'C:\Users\dell\Desktop\Projet-IA'
.\build.ps1
```

2. ثم شغّل Tomcat ونشر التطبيق:

```powershell
.\run-tomcat.ps1
```

3. افتح المتصفح إلى العنوان الذي يعرضه السكريبت. عادة سيكون:

```text
http://localhost:8081/jakarta-coefficient-app/
```

أو مباشرة:

```text
http://localhost:8081/jakarta-coefficient-app/coefficient
```
