public class Semaforo {
    private final String ubicacion;
    private String estado;

    public Semaforo(String ubicacion) {
        this.ubicacion = ubicacion;
        this.estado = "ROJO";
    }

    public void cambiarA(String nuevoEstado) {
        if (!nuevoEstado.equals("ROJO")
                && !nuevoEstado.equals("AMARILLO")
                && !nuevoEstado.equals("VERDE")) {
            throw new IllegalArgumentException("Estado inválido: " + nuevoEstado);
        }
        this.estado = nuevoEstado;
    }

    public String getUbicacion() {
        return ubicacion;
    }

    public String getEstado() {
        return estado;
    }

    @Override
    public String toString() {
        return "Semáforo en " + ubicacion + ": " + estado;
    }
}
