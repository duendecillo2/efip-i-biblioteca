package ejercicio4;

public class Rueda {
    private float radio;
    private String color;
    private String material;

    public Rueda(float radio, String color, String material) {
        this.radio = radio;
        this.color = color;
        this.material = material;
    }

    public void girar() {
    }

    public String toString() {
        return "Radio: " + this.getRadio() + " Color: " + this.getColor() + " Material: " + this.getMaterial();
    }

    public void setRadio(float radio) {
        this.radio = radio;
    }

    public float getRadio() {
        return this.radio;
    }

    public void setColor(String color) {
        this.color = color;
    }

    public String getColor() {
        return this.color;
    }

    public void setMaterial(String material) {
        this.material = material;
    }

    public String getMaterial() {
        return this.material;
    }
}
