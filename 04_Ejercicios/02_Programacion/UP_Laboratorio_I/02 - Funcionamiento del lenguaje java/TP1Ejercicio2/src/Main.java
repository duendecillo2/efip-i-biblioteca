import ejercicio2.CajaVelocidad;
public class Main {
    public static void main(String[] args) {
        CajaVelocidad[] cajas = new CajaVelocidad[3];

        cajas[0] = new CajaVelocidad("Ford", 5, "L-M-C");
        cajas[1] = new CajaVelocidad("Chevrolet", 4, "L-M-C");
        cajas[2] = new CajaVelocidad("Nissan", 6, "L-M-C");

        for (int i = 0; i < cajas.length; i++) {
            System.out.println(cajas[i]);
        }

        cajas[0].aumentarMarcha();
        cajas[0].disminuirMarcha();
        cajas[0].setMarcha(2);
        System.out.println(cajas[0]);
    }
}