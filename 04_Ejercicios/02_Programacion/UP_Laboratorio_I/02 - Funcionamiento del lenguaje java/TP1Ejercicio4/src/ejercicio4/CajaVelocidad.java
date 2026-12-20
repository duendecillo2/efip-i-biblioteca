package ejercicio4;

/**
 * Caja de velocidad para ser utilizada en un auto.
 * La cantidad de marchas solo puede ser seteada en el constructor.
 */
public class CajaVelocidad {
    private String fabricante;
    private int cantidadMarchas;
    private String relacion;

    private int marcha;

    public CajaVelocidad(String fabricante, int cantidadMarchas, String relacion) {
        this.fabricante = fabricante;
        this.cantidadMarchas = cantidadMarchas;
        this.relacion = relacion;
        this.marcha = 0;
    }

    public String toString() {
        return " Fabricante: " + this.getFabricante() +
                " Marchas: " + this.getCantidadMarchas() +
                " Relacion: " + this.getRelacion() +
                " Marcha actual: " + this.getMarcha();
    }

    public int aumentarMarcha() {
        if (this.marcha > this.cantidadMarchas) {
            return this.marcha;
        } else {
            this.marcha++;
            return this.marcha;
        }
    }

    public int disminuirMarcha() {
        if (this.marcha < 0) {
            return this.marcha;
        } else {
            this.marcha--;
            return this.marcha;
        }
    }

    public String getFabricante() {

        return fabricante;
    }

    public void setFabricante(String fabricante) {
        this.fabricante = fabricante;
    }

    /**
     * @return cantidad de marchas soportadas por la caja
     */
    public int getCantidadMarchas() {
        return cantidadMarchas;
    }

    public void setRelacion(String relacion) {
        this.relacion = relacion;
    }

    public String getRelacion() {
        return relacion;
    }

    public void setMarcha(int marcha) {
        if (marcha >= 0 || marcha <= cantidadMarchas) {
            this.marcha = marcha;
        }
    }

    /**
     * @return marcha actual, siendo 0 punto muerto.
     */
    public int getMarcha() {
        return marcha;
    }
}
