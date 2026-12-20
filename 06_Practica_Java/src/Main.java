///usr/bin/env java "$0" "$@" ; exit $?
public class Main {
    public static void main(String[] args) {
        Semaforo semaforo = new Semaforo("Av. Colón y San Martín");

        semaforo.cambiarA("VERDE");
        System.out.println(semaforo);

        semaforo.cambiarA("AMARILLO");
        System.out.println(semaforo);

        semaforo.cambiarA("ROJO");
        System.out.println(semaforo);
    }
}
