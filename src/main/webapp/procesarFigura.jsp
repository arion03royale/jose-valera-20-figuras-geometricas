<%--
    esta seria la parte del procesamiento de figura osea (procesarFigura.jsp)
    Recibe los 4 valores enviados desde index.jsp, utiliza las clases del paquete modelo
    para validar e identificar la figura geométrica y muestra los cálculos correspondientes.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="modelo.AnalizadorFigura" %>
<%@ page import="modelo.Figura" %>
<%@ page import="modelo.Circulo" %>
<%@ page import="modelo.Cuadrado" %>
<%@ page import="modelo.Rectangulo" %>
<%@ page import="modelo.Triangulo" %>

<%
    // Aseguramos la codificación UTF-8 al leer los parámetros enviados
    request.setCharacterEncoding("UTF-8");

    // 1. Recibir los cuatro campos del formulario
    String v1 = request.getParameter("valor1");
    String v2 = request.getParameter("valor2");
    String v3 = request.getParameter("valor3");
    String v4 = request.getParameter("valor4");

    // 2. Analizar los datos e identificar la figura usando nuestra clase del modelo
    AnalizadorFigura analizador = new AnalizadorFigura(v1, v2, v3, v4);
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Resultado - Figuras Geométricas</title>
    <link rel="stylesheet" href="css/estilos.css">
</head>
<body>

    <div class="contenedor">
        <header class="encabezado">
            <h1>Resultado del Análisis</h1>
            <p>Identificación automática y cálculo de propiedades</p>
        </header>

        <%
            // 3. Si hubo algún error de validación o los valores no forman una figura, mostramos el aviso
            if (analizador.tieneError()) {
        %>
            <section class="tarjeta tarjeta-error">
                <h2>No se pudo identificar la figura</h2>
                <p><%= analizador.getMensajeError() %></p>
                <div class="botones">
                    <a href="index.jsp" class="btn btn-primario">Volver al formulario</a>
                </div>
            </section>
        <%
            } else {
                // 4. Obtenemos la figura identificada (polimorfismo usando la clase padre Figura)
                Figura figura = analizador.getFiguraIdentificada();
                double[] valores = analizador.getValoresValidos();
        %>
            <section class="tarjeta tarjeta-resultado">
                <h2>Figura identificada: <span class="etiqueta-figura"><%= figura.getNombreFigura() %></span></h2>

                <!-- Mostramos los valores válidos que ingresó el usuario -->
                <p class="resumen-valores">
                    <strong>Valores recibidos:</strong>
                    <%
                        for (int i = 0; i < valores.length; i++) {
                            out.print(figura.formatear(valores[i]));
                            if (i < valores.length - 1) {
                                out.print(", ");
                            }
                        }
                    %>
                </p>

                <!-- Tabla con las propiedades y fórmulas según el tipo de figura -->
                <table class="tabla-resultados">
                    <thead>
                        <tr>
                            <th>Propiedad</th>
                            <th>Fórmula</th>
                            <th>Resultado</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            if (figura instanceof Circulo) {
                                Circulo c = (Circulo) figura;
                        %>
                            <tr>
                                <td>Radio</td>
                                <td>Valor ingresado</td>
                                <td><strong><%= c.formatear(c.getRadio()) %></strong></td>
                            </tr>
                            <tr>
                                <td>Diámetro</td>
                                <td>2 &times; Radio</td>
                                <td><strong><%= c.formatear(c.calcularDiametro()) %></strong></td>
                            </tr>
                            <tr>
                                <td>Circunferencia</td>
                                <td>2 &times; &pi; &times; Radio</td>
                                <td><strong><%= c.formatear(c.calcularCircunferencia()) %></strong></td>
                            </tr>
                            <tr>
                                <td>Área</td>
                                <td>&pi; &times; Radio&sup2;</td>
                                <td><strong><%= c.formatear(c.calcularArea()) %></strong></td>
                            </tr>
                        <%
                            } else if (figura instanceof Cuadrado) {
                                Cuadrado cu = (Cuadrado) figura;
                        %>
                            <tr>
                                <td>Lado</td>
                                <td>Valor ingresado (4 lados iguales)</td>
                                <td><strong><%= cu.formatear(cu.getLado()) %></strong></td>
                            </tr>
                            <tr>
                                <td>Perímetro</td>
                                <td>Lado &times; 4</td>
                                <td><strong><%= cu.formatear(cu.calcularPerimetro()) %></strong></td>
                            </tr>
                            <tr>
                                <td>Área</td>
                                <td>Lado&sup2;</td>
                                <td><strong><%= cu.formatear(cu.calcularArea()) %></strong></td>
                            </tr>
                        <%
                            } else if (figura instanceof Rectangulo) {
                                Rectangulo r = (Rectangulo) figura;
                        %>
                            <tr>
                                <td>Base</td>
                                <td>Par de lados mayores</td>
                                <td><strong><%= r.formatear(r.getBase()) %></strong></td>
                            </tr>
                            <tr>
                                <td>Altura</td>
                                <td>Par de lados menores</td>
                                <td><strong><%= r.formatear(r.getAltura()) %></strong></td>
                            </tr>
                            <tr>
                                <td>Perímetro</td>
                                <td>2 &times; (Base + Altura)</td>
                                <td><strong><%= r.formatear(r.calcularPerimetro()) %></strong></td>
                            </tr>
                            <tr>
                                <td>Área</td>
                                <td>Base &times; Altura</td>
                                <td><strong><%= r.formatear(r.calcularArea()) %></strong></td>
                            </tr>
                        <%
                            } else if (figura instanceof Triangulo) {
                                Triangulo t = (Triangulo) figura;
                        %>
                            <tr>
                                <td>Clasificación</td>
                                <td>Comparación de lados</td>
                                <td><strong>Triángulo <%= t.getTipoTriangulo() %></strong></td>
                            </tr>
                            <tr>
                                <td>Lados (a, b, c)</td>
                                <td>Valores ingresados</td>
                                <td><strong><%= t.formatear(t.getLadoA()) %>, <%= t.formatear(t.getLadoB()) %>, <%= t.formatear(t.getLadoC()) %></strong></td>
                            </tr>
                            <tr>
                                <td>Semiperímetro (s)</td>
                                <td>(a + b + c) / 2</td>
                                <td><strong><%= t.formatear(t.calcularSemiperimetro()) %></strong></td>
                            </tr>
                            <tr>
                                <td>Perímetro</td>
                                <td>a + b + c</td>
                                <td><strong><%= t.formatear(t.calcularPerimetro()) %></strong></td>
                            </tr>
                            <tr>
                                <td>Área (Fórmula de Herón)</td>
                                <td>&radic;(s(s-a)(s-b)(s-c))</td>
                                <td><strong><%= t.formatear(t.calcularArea()) %></strong></td>
                            </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>

                <div class="botones">
                    <a href="index.jsp" class="btn btn-primario">Calcular otra figura</a>
                </div>
            </section>
        <%
            }
        %>

        <footer class="pie">
            <p>Proyecto JSP &mdash; Identificación y Cálculo de Figuras Geométricas</p>
        </footer>
    </div>

</body>
</html>
