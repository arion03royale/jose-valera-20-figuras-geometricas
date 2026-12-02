package modelo;

/**
 tercer Clase hija para el Rectángulo.
 la que Se utiliza cuando el usuario ingresa cuatro valores que forman
 dos pares de lados iguales (por ejemplo: 5, 3, 5, 3 en cualquier orden).
 */
public class Rectangulo extends Figura {

    // Base y altura del rectángulo
    private double base;
    private double altura;

    // constructor
    public Rectangulo(double base, double altura) {
        this.base = base;
        this.altura = altura;
    }

    // Fórmula del perímetro
    @Override
    public double calcularPerimetro() {
        return 2 * (base + altura);
    }

    // Fórmula del área: base * altura
    @Override
    public double calcularArea() {
        return base * altura;
    }

    @Override
    public String getNombreFigura() {
        return "Rectángulo";
    }

    
    public double getBase() {
        return base;
    }

    public void setBase(double base) {
        this.base = base;
    }

    public double getAltura() {
        return altura;
    }

    public void setAltura(double altura) {
        this.altura = altura;
    }
}
