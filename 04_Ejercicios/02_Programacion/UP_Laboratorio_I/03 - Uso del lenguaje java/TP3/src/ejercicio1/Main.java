package ejercicio1;

public class Main {
    public static void main(String[] args) {
        Computadora[] computadoras = new Computadora[3];

        computadoras[0] = new Computadora("HP", "Pavilion", 2019, Computadora.TipoComputadora.D,
                new Disco("Seagate", 2000, 7200),
                new Procesador("Intel", "i7-13700K", 4.2f),
                new Memoria("Corsair", "Vengeance RGB Pro", 3200)
        );
        computadoras[1] = new Computadora("Lenovo", "Thinkpad", 2018, Computadora.TipoComputadora.A,
                new Disco("Toshiba", 200, 5400),
                new Procesador("AMD", "Ryzen 3 3200GE", 3.3f),
                new Memoria("Kingston", "KF432C16BBA/8", 3200)
        );
        computadoras[2] = new Computadora("Dell", "Inspiron", 2017, Computadora.TipoComputadora.L,
                new Disco("Western Digital", 500, 7200),
                new Procesador("Intel", "Xeon W-2125", 4.0f),
                new Memoria("Kingston", "KF432C16BB/8", 3200)
        );

        for (int i = 0; i < computadoras.length; i++) {
            System.out.println(computadoras[i] + "\n");
        }
    }
}