package ejercicio2;

public class Procesador {
    private String marca;
    private String modelo;
    private float velocidad;

    public Procesador(String marca, String modelo, float velocidad) {
        this.marca = marca;
        this.modelo = modelo;
        this.velocidad = velocidad;
    }

    public String toString() {
        return "Marca: " + marca + " Modelo: " + modelo + " Velocidad: " + velocidad + "ghz";
    }

    public String getMarca() {
        return marca;
    }

    public void setMarca(String marca) {
        this.marca = marca;
    }

    public String getModelo() {
        return modelo;
    }

    public void setModelo(String modelo) {
        this.modelo = modelo;
    }

    public float getVelocidad() {
        return velocidad;
    }

    public void setVelocidad(float velocidad) {
        this.velocidad = velocidad;
    }
}
