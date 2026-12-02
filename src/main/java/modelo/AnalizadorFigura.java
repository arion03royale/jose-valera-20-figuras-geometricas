package modelo;

import java.util.Arrays;

/**
 primero empezamos con la clase encargada de analizar los valores recibidos desde el formulario JSP,
 validarlos e identificar automáticamente a qué figura geométrica corresponden.
 */
public class AnalizadorFigura {

    // Guardamos aquí el resultado del análisis: o una figura válida o un mensaje de error
    private Figura figuraIdentificada;
    private String mensajeError;
    private double[] valoresValidos;

    // Constructor que recibe los 4 textos directamente desde request.getParameter(...)
    public AnalizadorFigura(String v1, String v2, String v3, String v4) {
        this.figuraIdentificada = null;
        this.mensajeError = null;
        procesarValores(new String[]{v1, v2, v3, v4});
    }

    // Lee los 4 campos, valida cada número ingresado y determina la figura
    private void procesarValores(String[] entradas) {
        double[] temporales = new double[4];
        int cantidad = 0;

        // Recorremos los 4 campos del formulario sin importar en qué orden escribió el usuario
        for (int i = 0; i < entradas.length; i++) {
            String texto = entradas[i];

            // Si el campo está vacío o nulo, simplemente se ignora
            if (texto == null || texto.trim().isEmpty()) {
                continue;
            }

            // Permitimos coma o punto decimal para evitar errores al escribir decimales
            String limpio = texto.trim().replace(",", ".");

            try {
                double numero = Double.parseDouble(limpio);

                // Las medidas geométricas deben ser números finitos mayores que cero
                if (Double.isNaN(numero) || Double.isInfinite(numero) || numero <= 0) {
                    mensajeError = "El valor del Campo " + (i + 1) + " debe ser un número positivo mayor que cero.";
                    return;
                }

                temporales[cantidad] = numero;
                cantidad++;
            } catch (NumberFormatException e) {
                mensajeError = "El valor ingresado en el Campo " + (i + 1) + " no es un número válido.";
                return;
            }
        }

        // Copiamos únicamente los valores que sí fueron ingresados
        valoresValidos = Arrays.copyOf(temporales, cantidad);

        // Identificamos la figura según la cantidad de valores válidos
        if (cantidad == 0) {
            mensajeError = "Debe ingresar al menos un valor numérico para identificar una figura.";
        } else if (cantidad == 1) {
            // 1 solo valor en cualquier campo corresponde a un Círculo (radio)
            figuraIdentificada = new Circulo(valoresValidos[0]);
        } else if (cantidad == 2) {
            // Con 2 valores no existe ninguna de las figuras solicitadas
            mensajeError = "Con 2 valores no se puede identificar una figura. Ingrese 1 valor (Círculo), 3 valores (Triángulo) o 4 valores (Cuadrado o Rectángulo).";
        } else if (cantidad == 3) {
            // 3 valores corresponden a un Triángulo si cumplen la desigualdad triangular
            double a = valoresValidos[0];
            double b = valoresValidos[1];
            double c = valoresValidos[2];

            if (!Triangulo.esTrianguloValido(a, b, c)) {
                mensajeError = "Los valores ingresados (" + a + ", " + b + ", " + c
                        + ") no forman un triángulo válido. La suma de dos lados siempre debe ser mayor al tercer lado.";
            } else {
                figuraIdentificada = new Triangulo(a, b, c);
            }
        } else if (cantidad == 4) {
            // Ordenamos una copia de los 4 valores de menor a mayor para comparar sin importar el orden ingresado
            double[] ordenados = Arrays.copyOf(valoresValidos, 4);
            Arrays.sort(ordenados);

            // Si el menor y el mayor son iguales, significa que los 4 lados son iguales -> Cuadrado
            if (ordenados[0] == ordenados[3]) {
                figuraIdentificada = new Cuadrado(ordenados[0]);
            } else if (ordenados[0] == ordenados[1] && ordenados[2] == ordenados[3]) {
                // Si existen dos pares de lados iguales (el par menor y el par mayor) -> Rectángulo
                double altura = ordenados[0];
                double base = ordenados[2];
                figuraIdentificada = new Rectangulo(base, altura);
            } else {
                mensajeError = "Los 4 valores ingresados no corresponden a un cuadrado ni a un rectángulo. "
                        + "Para un cuadrado los 4 lados deben ser iguales, y para un rectángulo deben existir dos pares de lados iguales.";
            }
        }
    }

    // Indica si el análisis encontró algún error
    public boolean tieneError() {
        return mensajeError != null;
    }

    public Figura getFiguraIdentificada() {
        return figuraIdentificada;
    }

    public String getMensajeError() {
        return mensajeError;
    }

    public double[] getValoresValidos() {
        return valoresValidos;
    }
}
