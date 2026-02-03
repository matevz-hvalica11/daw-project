<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <link rel="stylesheet" href="css/styles.css">
        <title>Inicio Sesión </title>
    </head>
    <body>

    <?php include 'header.php'; ?>

    <div class="login-container">
        <form class="login-form">
            <h2>Para poder acceder debes primero registrarte</h2>

            <input type="text" placeholder="Introduzca el usuario">
            <input type="password" placeholder="Introduzca la contraseña">

            <label class="remember">
                <input type="checkbox"> Recuérdame
            </label>

            <button class="btn-red">Iniciar Sesión</button>
        </form>
    </div>

    </body>
</html>