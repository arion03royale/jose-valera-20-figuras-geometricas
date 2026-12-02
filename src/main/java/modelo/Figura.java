package modelo;

public abstract class Figura {

    // Devuelve el nombre de la figura identificada (ej: "Círculo", "Cuadrado")
    public abstract String getNombreFigura();

    // Cada figura hija implementa su propia fórmula de área
    public abstract double calcularArea();

    // Cada figura hija implementa su propia fórmula de perímetro (o circunferencia)
    public abstract double calcularPerimetro();

    // Método auxiliar para mostrar los números con 2 decimales de forma ordenada
    public String formatear(double valor) {
        return String.format("%.2f", valor);
    }
}
