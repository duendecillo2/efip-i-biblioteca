package ar.com.rorra.archivos;

public class Archivo {
    private byte[] bytes;
    private String texto;
    private ArchivoTipo tipo;

    public Archivo(String texto) {
        this.texto = texto;
        this.tipo = ArchivoTipo.TEXTO;
    }

    public Archivo(byte[] bytes) {
        this.bytes = bytes;
        this.tipo = ArchivoTipo.BINARIO;
    }

    public byte[] getBytes() {
        return bytes;
    }

    public String getTexto() {
        return texto;
    }

    public ArchivoTipo getTipo() {
        return tipo;
    }
}
