import ejercicio3.Motor;
public class Main {
    public static void main(String[] args) {
        Motor[] motores = new Motor[2];

        motores[0] = new Motor("Nissan", 134, 1600);
        motores[1] = new Motor("Ford", 75, 1300);

        motores[1].arrancar();

        for (int i = 0; i < motores.length; i++) {
            System.out.println(motores[i]);
        }

    }
}