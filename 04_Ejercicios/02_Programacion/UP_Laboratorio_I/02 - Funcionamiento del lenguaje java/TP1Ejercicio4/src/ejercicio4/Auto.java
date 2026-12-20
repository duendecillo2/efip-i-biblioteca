package ejercicio4;

public class Auto {
    private String marca;
    private String modelo;
    private Motor motor;
    private CajaVelocidad cajaVelocidad;
    private Rueda[] ruedas;
    private int cantidadPuertas;
    private boolean aireAcondicionado;

    public Auto(String marca,
                String modelo,
                Motor motor,
                CajaVelocidad cajaVelocidad,
                Rueda[] ruedas,
                int cantidadPuertas,
                boolean aireAcondicionado) {
        this.marca = marca;
        this.modelo = modelo;
        this.motor = motor;
        this.cajaVelocidad = cajaVelocidad;
        this.ruedas = ruedas;
        this.cantidadPuertas = cantidadPuertas;
        this.aireAcondicionado = aireAcondicionado;
    }

    public String toString() {
        return "Marca: " + this.getMarca() +
                " - Modelo: " + this.getModelo() +
                "\nMotor: " + this.getMotor() +
                "\nCaja de velocidades: " + this.getCajaVelocidad() +
                "\nRuedas: " + this.ruedasToString() +
                "\nCantidad de puertas: " + this.getCantidadPuertas() +
                "\nAire acondicionado?: " + this.isAireAcondicionado();
    }

    public String ruedasToString() {
        StringBuffer fmtRuedas = new StringBuffer(1000);
        for (int i = 0; i < ruedas.length; i++) {
            fmtRuedas.append("Rueda " + (i + 1) + ": " + ruedas[i]);
            if (i != ruedas.length - 1) {
                fmtRuedas.append(" | ");
            }
        }
        return fmtRuedas.toString();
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

    public Motor getMotor() {
        return motor;
    }

    public void setMotor(Motor motor) {
        this.motor = motor;
    }

    public CajaVelocidad getCajaVelocidad() {
        return cajaVelocidad;
    }

    public void setCajaVelocidad(CajaVelocidad cajaVelocidad) {
        this.cajaVelocidad = cajaVelocidad;
    }

    public Rueda[] getRuedas() {
        return ruedas;
    }

    public void setRuedas(Rueda[] ruedas) {
        this.ruedas = ruedas;
    }

    public int getCantidadPuertas() {
        return cantidadPuertas;
    }

    public void setCantidadPuertas(int cantidadPuertas) {
        this.cantidadPuertas = cantidadPuertas;
    }

    public boolean isAireAcondicionado() {
        return aireAcondicionado;
    }

    public void setAireAcondicionado(boolean aireAcondicionado) {
        this.aireAcondicionado = aireAcondicionado;
    }
}
