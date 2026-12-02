# Identificador de Figuras Geométricas (JSP)

Aplicación web desarrollada en **Java, JSP, HTML y CSS** con Apache NetBeans (Maven) que identifica automáticamente una figura geométrica a partir de hasta 4 valores numéricos ingresados por el usuario y calcula sus propiedades matemáticas.

## Estructura del proyecto

```text
FigurasGeometricasJSP/
├── pom.xml                                 # Configuración de Maven y servidor web
├── .gitignore                              # Archivos excluidos del repositorio
├── README.md                               # Documentación del proyecto
└── src/
    └── main/
        ├── java/
        │   └── modelo/
        │       ├── Figura.java             # Clase padre abstracta
        │       ├── Circulo.java            # Subclase para el círculo
        │       ├── Cuadrado.java           # Subclase para el cuadrado
        │       ├── Rectangulo.java         # Subclase para el rectángulo
        │       ├── Triangulo.java          # Subclase para el triángulo (clasificación y Herón)
        │       └── AnalizadorFigura.java   # Validación e identificación automática
        └── webapp/
            ├── index.jsp                   # Formulario de captura de datos
            ├── procesarFigura.jsp          # Procesamiento y vista de resultados
            ├── css/
            │   └── estilos.css             # Hoja de estilos CSS
            └── WEB-INF/
                └── web.xml                 # Descriptor de despliegue web
```

## Reglas de identificación y cálculo

| Figura | Condición | Cálculos |
|---|---|---|
| **Círculo** | 1 único valor (en cualquier campo) | Radio, Diámetro (`2 × r`), Circunferencia (`2 × π × r`) y Área (`π × r²`) |
| **Triángulo** | 3 valores válidos (en cualquier orden) | Clasificación (Equilátero, Isósceles o Escaleno), Perímetro y Área (Fórmula de Herón) |
| **Cuadrado** | 4 valores iguales | Perímetro (`Lado × 4`) y Área (`Lado²`) |
| **Rectángulo** | 4 valores con 2 pares iguales | Perímetro (`2 × (Base + Altura)`) y Área (`Base × Altura`) |

## Cómo abrir y ejecutar en NetBeans

1. Abrir **Apache NetBeans**.
2. Ir a **File → Open Project...** y seleccionar la carpeta `FigurasGeometricasJSP`.
3. Ejecutar con **clic derecho sobre el proyecto → Run Maven → Goals...**, escribir `jetty:run` y presionar **OK** (o configurar Apache Tomcat 10/11 en NetBeans y presionar **Run**).
4. Abrir en el navegador: `http://localhost:8080/FigurasGeometricasJSP/`

## Autor

José Valera
