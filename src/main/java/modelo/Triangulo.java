package modelo;

/**
 cuarta Clase hija para el Triángulo.
 estz se utiliza cuando el usuario ingresa tres valores numéricos válidos
 que cumplen con la regla de desigualdad triangular
 */
public class Triangulo extends Figura {

    // Los tres lados del triángulo
    private double ladoA;
    private double ladoB;
    private double ladoC;

    // Constructor que recibe los tres lados
    public Triangulo(double ladoA, double ladoB, double ladoC) {
        this.ladoA = ladoA;
        this.ladoB = ladoB;
        this.ladoC = ladoC;
    }

    // Verifica la desigualdad triangular: la suma de dos lados siempre debe ser mayor al tercero 
    
    public static boolean esTrianguloValido(double a, double b, double c) {
        return (a + b > c) && (a + c > b) && (b + c > a);
    }

    // Clasifica el triángulo según la igualdad de sus lados
    public String getTipoTriangulo() {
        if (ladoA == ladoB && ladoB == ladoC) {
            return "Equilátero";
        } else if (ladoA == ladoB || ladoA == ladoC || ladoB == ladoC) {
            return "Isósceles";
        } else {
            return "Escaleno";
        }
    }

    // Semiperímetro necesario para la fórmula de Herón: (a + b + c) / 2
    public double calcularSemiperimetro() {
        return (ladoA + ladoB + ladoC) / 2.0;
    }

    // Perímetro: suma de los tres lados
    @Override
    public double calcularPerimetro() {
        return ladoA + ladoB + ladoC;
    }

    // Área usando la fórmula de Herón: sqrt(s * (s - a) * (s - b) * (s - c))
    @Override
    public double calcularArea() {
        double s = calcularSemiperimetro();
        return Math.sqrt(s * (s - ladoA) * (s - ladoB) * (s - ladoC));
    }

    @Override
    public String getNombreFigura() {
        return "Triángulo " + getTipoTriangulo();
    }

    // Métodos get y set
    public double getLadoA() {
        return ladoA;
    }

    public void setLadoA(double ladoA) {
        this.ladoA = ladoA;
    }

    public double getLadoB() {
        return ladoB;
    }

    public void setLadoB(double ladoB) {
        this.ladoB = ladoB;
    }

    public double getLadoC() {
        return ladoC;
    }

    public void setLadoC(double ladoC) {
        this.ladoC = ladoC;
    }
}
