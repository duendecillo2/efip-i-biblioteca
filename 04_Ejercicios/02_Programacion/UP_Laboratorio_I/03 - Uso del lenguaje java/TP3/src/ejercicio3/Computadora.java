package ejercicio3;

public class Computadora {
    public enum TipoComputadora {
        D,
        A,
        L,
    }

    private String marca;
    private String modelo;
    private int año;
    private TipoComputadora tipo;
    private Disco disco;
    private Procesador procesador;
    private Memoria memoria;
    private Estado estado;

    public Computadora(String marca, String modelo, int año, TipoComputadora tipo, Disco disco, Procesador procesador, Memoria memoria) {
        this.marca = marca;
        this.modelo = modelo;
        this.año = año;
        this.tipo = tipo;
        this.disco = disco;
        this.procesador = procesador;
        this.memoria = memoria;
        this.estado = Estado.APAGADO;
    }

    public Computadora(String marca, String modelo, int año, TipoComputadora tipo) {
        this.marca = marca;
        this.modelo = modelo;
        this.año = año;
        this.tipo = tipo;
    }

    public String toString() {
        return "COMPUTADORA: Tipo " + tipo + " Marca: " + marca + " Modelo: " + modelo + " Año: " + año +
                "\n    Disco: " + disco +
                "\n    Procesador: " + procesador +
                "\n    Memoria: " + memoria;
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

    public int getAño() {
        return año;
    }

    public void setAño(int año) {
        this.año = año;
    }

    public TipoComputadora getTipo() {
        return tipo;
    }

    public void setTipo(TipoComputadora tipo) {
        this.tipo = tipo;
    }

    public Disco getDisco() {
        return disco;
    }

    public void setDisco(Disco disco) {
        this.disco = disco;
    }

    public Procesador getProcesador() {
        return procesador;
    }

    public void setProcesador(Procesador procesador) {
        this.procesador = procesador;
    }

    public Memoria getMemoria() {
        return memoria;
    }

    public void setMemoria(Memoria memoria) {
        this.memoria = memoria;
    }

    public Estado getEstado() {
        return estado;
    }

    public void encender() {
        if (memoria != null) { memoria.encender(); }
        if (procesador != null) { procesador.encender(); }
        if (disco != null) { disco.encender(); }
        this.estado = Estado.ENCENDIDO;
    }

    public void apagar() {
        if (memoria != null) { memoria.apagar(); }
        if (procesador != null) { procesador.apagar(); }
        if (disco != null) { disco.apagar(); }
        this.estado = Estado.APAGADO;
    }
}
