import ejercicio1.*;
public class Main {
    public static void main(String[] args) {
        Rueda[] ruedas = new Rueda[3];
        ruedas[0] = new Rueda(2.3f, "Negro", "Acero");
        ruedas[1] = new Rueda(2.5f, "Marrón", "Aleación");
        ruedas[2] = new Rueda(0.5f, "Verde", "Plástico");

        for (int i = 0; i < ruedas.length; i++) {
            ruedas[i].girar();
            System.out.println(ruedas[i]);
        }
    }
}