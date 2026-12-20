package ejercicio3;

public class Disco {
    private String marca;
    private float capacidad;
    private float velocidad;
    private Estado estado;

    public Disco(String marca, float capacidad, float velocidad) {
        this.marca = marca;
        this.capacidad = capacidad;
        this.velocidad = velocidad;
        this.estado = Estado.APAGADO;
    }

    public String toString() {
        return "Marca: " + marca + " Capacidad: " + capacidad + "gb Velocidad: " + velocidad + "rpm";
    }

    public String getMarca() {
        return marca;
    }

    public void setMarca(String marca) {
        this.marca = marca;
    }

    public float getCapacidad() {
        return capacidad;
    }

    public void setCapacidad(float capacidad) {
        this.capacidad = capacidad;
    }

    public float getVelocidad() {
        return velocidad;
    }

    public void setVelocidad(float velocidad) {
        this.velocidad = velocidad;
    }

    public Estado getEstado() {
        return estado;
    }

    public void encender() {
        this.estado = Estado.ENCENDIDO;
    }

    public void apagar() {
        this.estado = Estado.APAGADO;
    }
}
