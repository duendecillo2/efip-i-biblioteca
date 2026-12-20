package ejercicio3;

public class Main {
    public static void main(String[] args) {
        Computadora  computadora = new Computadora(
                "HP", "Pavilion", 2019, Computadora.TipoComputadora.D,
                new Disco("Seagate", 2000, 7200),
                new Procesador("Intel", "i7-13700K", 4.2f),
                new Memoria("Corsair", "Vengeance RGB Pro", 3200)
        );

        if (computadora.getEstado() == Estado.APAGADO) {
            System.out.println("La computadora esta apagada. Encendiendo...");
            computadora.encender();
            if (computadora.getEstado() == Estado.ENCENDIDO) {
                System.out.println("La computadora esta encendida.");
            } else {
                throw new RuntimeException("La computadora no se pudo encender.");
            }
        } else {
            System.out.println("La computadora esta encendida.");
        }

        if (computadora.getDisco().getEstado() == Estado.APAGADO) {
            System.out.println("El disco esta apagado.");
        } else {
            System.out.println("El disco esta encendido.");
        }

        if (computadora.getProcesador().getEstado() == Estado.APAGADO) {
            System.out.println("El procesador esta apagado.");
        } else {
            System.out.println("El procesador esta encendido.");
        }

        if (computadora.getMemoria().getEstado() == Estado.APAGADO) {
            System.out.println("La memoria esta apagada.");
        } else {
            System.out.println("La memoria esta encendida.");
        }

    }
}