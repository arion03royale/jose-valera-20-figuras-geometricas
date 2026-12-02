<%--
    index.jsp
    Página principal de la aplicación web.
    Muestra el formulario con 4 campos numéricos para ingresar los valores
    en cualquier orden y enviarlos mediante POST a procesarFigura.jsp.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Identificador de Figuras Geométricas</title>
    <link rel="stylesheet" href="css/estilos.css">
</head>
<body>

    <div class="contenedor">
        <!-- Encabezado principal -->
        <header class="encabezado">
            <h1>Identificador de Figuras Geométricas</h1>
            <p>Aplicación web desarrollada con Java y JSP</p>
        </header>

        <!-- Instrucciones breves para el usuario -->
        <section class="tarjeta">
            <h2>¿Cómo funciona?</h2>
            <p>Ingrese entre 1 y 4 valores numéricos en cualquier posición y en cualquier orden:</p>
            <ul class="lista-reglas">
                <li><strong>Círculo:</strong> 1 valor (corresponde al radio).</li>
                <li><strong>Triángulo:</strong> 3 valores válidos (los tres lados).</li>
                <li><strong>Cuadrado:</strong> 4 valores iguales.</li>
                <li><strong>Rectángulo:</strong> 4 valores con dos pares de lados iguales.</li>
            </ul>
        </section>

        <!-- Formulario que envía los 4 campos a procesarFigura.jsp usando POST -->
        <section class="tarjeta">
            <h2>Ingrese los valores</h2>

            <form action="procesarFigura.jsp" method="post" class="formulario">
                <div class="rejilla-campos">
                    <div class="campo">
                        <label for="valor1">Valor 1:</label>
                        <input type="number" id="valor1" name="valor1" step="any" placeholder="Ej: 5">
                    </div>

                    <div class="campo">
                        <label for="valor2">Valor 2:</label>
                        <input type="number" id="valor2" name="valor2" step="any" placeholder="Ej: 5">
                    </div>

                    <div class="campo">
                        <label for="valor3">Valor 3:</label>
                        <input type="number" id="valor3" name="valor3" step="any" placeholder="Ej: 3">
                    </div>

                    <div class="campo">
                        <label for="valor4">Valor 4:</label>
                        <input type="number" id="valor4" name="valor4" step="any" placeholder="Ej: 3">
                    </div>
                </div>

                <p class="nota">Los campos que deje en blanco serán ignorados automáticamente.</p>

                <!-- Botones para enviar el formulario o limpiar las cajas -->
                <div class="botones">
                    <button type="submit" class="btn btn-primario">Identificar Figura</button>
                    <button type="reset" class="btn btn-secundario">Limpiar Campos</button>
                </div>
            </form>
        </section>

        <footer class="pie">
            <p>Proyecto JSP &mdash; Identificación y Cálculo de Figuras Geométricas</p>
        </footer>
    </div>

</body>
</html>
