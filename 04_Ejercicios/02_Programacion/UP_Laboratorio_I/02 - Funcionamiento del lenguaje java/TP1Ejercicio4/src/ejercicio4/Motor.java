package ejercicio4;

public class Motor {
    public EstadoMotor getEstado() {
        return estado;
    }

    public void setEstado(EstadoMotor estado) {
        this.estado = estado;
    }

    public enum EstadoMotor {
        PASIVO,
        ACTIVO
    }
    private String marca;
    private int hp;
    private int cilindrada;
    private EstadoMotor estado;

    public Motor(String marca, int hp, int cilindrada) {
        this.marca = marca;
        this.hp = hp;
        this.cilindrada = cilindrada;
        this.estado = EstadoMotor.PASIVO;
    }

    public String toString() {
        return "Marca: " + this.getMarca() +
                " - HP: " + this.getHp() +
                " - Cilindrada: " + this.getCilindrada() +
                " - Estado Motor: " + this.getEstado();
    }

    public void arrancar() {
        this.estado = EstadoMotor.ACTIVO;
    }

    public void detener() {
        this.estado = EstadoMotor.PASIVO;
    }

    public String getMarca() {

        return marca;
    }

    public void setMarca(String marca) {

        this.marca = marca;
    }

    public int getHp() {

        return hp;
    }

    public void setHp(int hp) {

        this.hp = hp;
    }

    public int getCilindrada() {

        return cilindrada;
    }

    public void setCilindrada(int cilindrada) {

        this.cilindrada = cilindrada;
    }
}
