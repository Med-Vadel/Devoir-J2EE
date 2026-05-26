<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8" />
    <title>Jakarta IoC Coefficient</title>
    <link rel="stylesheet" href="css/style.css" />
</head>
<body>
    <div class="container">
        <header>
            <h1>Jakarta EE / Jakarta Servlet + CDI</h1>
        </header>
        <div class="app-card">
            <div class="message-box">
                <strong>Message:</strong>
                <span>${message != null ? message : 'Utilisez le formulaire ci-dessous pour afficher le coefficient.'}</span>
            </div>

            <form action="coefficient" method="post">
                <div class="form-group">
                    <label for="module">Module :</label>
                    <input type="text" id="module" name="module" value="J2EE" />
                </div>
                <div class="form-group">
                    <label for="coeff">Coefficient :</label>
                    <input type="text" id="coeff" name="coeff" value="3" />
                </div>
                <button type="submit">Afficher</button>
            </form>
        </div>
    </div>
</body>
</html>
