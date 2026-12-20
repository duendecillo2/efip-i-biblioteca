package ejercicio2;

public class Memoria {
    private String marca;
    private String modelo;
    private int velocidad;

    public Memoria(String marca, String modelo, int velocidad) {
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

    public int getVelocidad() {
        return velocidad;
    }

    public void setVelocidad(int velocidad) {
        this.velocidad = velocidad;
    }
}
