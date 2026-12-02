package modelo;

/**
 luego vamos con su primera Clase hija para el Círculo.
 Se utiliza cuando el usuario ingresa un único valor numérico (el radio)
 en cualquiera de los cuatro campos del formulario.
 */
public class Circulo extends Figura {

   
    private double radio;

    // la parte del constructor que recibe el radio
    public Circulo(double radio) {
        this.radio = radio;
    }

    // Fórmula 
    public double calcularDiametro() {
        return 2 * radio;
    }

    // Fórmula de la circunferencia: 2 * PI * radio
    public double calcularCircunferencia() {
        return 2 * Math.PI * radio;
    }

    // El perímetro de un círculo es su circunferencia
    @Override
    public double calcularPerimetro() {
        return calcularCircunferencia();
    }

    // Fórmula del área: PI * radio^2
    @Override
    public double calcularArea() {
        return Math.PI * radio * radio;
    }

    @Override
    public String getNombreFigura() {
        return "Círculo";
    }

    
    public double getRadio() {
        return radio;
    }

    public void setRadio(double radio) {
        this.radio = radio;
    }
}
