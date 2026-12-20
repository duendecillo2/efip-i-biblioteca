import ejercicio4.*;
public class Main {
    public static void main(String[] args) {
        Auto auto = new Auto(
                "Nissan",
                "Kicks",
                new Motor("Nissan", 150, 1600),
                new CajaVelocidad("Nissan", 5, "L-M-C"),
                new Rueda[] {
                        new Rueda(1.5f, "Negra", "Aleación"),
                        new Rueda(1.5f, "Negra", "Aleación"),
                        new Rueda(1.5f, "Negra", "Aleación"),
                        new Rueda(1.5f, "Negra", "Aleación")
                },
                5,
                true
        );

        System.out.println(auto);

    }
}