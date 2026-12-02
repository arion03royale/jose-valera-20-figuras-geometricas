package modelo;

/**
 segunda Clase hija para el Cuadrado.
 Se utiliza cuando el usuario ingresa cuatro valores iguales.
 */
public class Cuadrado extends Figura {

    // Medida de uno de los lados (todos miden lo mismo)
    private double lado;

    
    public Cuadrado(double lado) {
        this.lado = lado;
    }

    // Fórmula del perímetro: lado * 4
    @Override
    public double calcularPerimetro() {
        return lado * 4;
    }

    // Fórmula del área: lado * lado (lado^2)
    @Override
    public double calcularArea() {
        return lado * lado;
    }

    @Override
    public String getNombreFigura() {
        return "Cuadrado";
    }

    
    public double getLado() {
        return lado;
    }

    public void setLado(double lado) {
        this.lado = lado;
    }
}
