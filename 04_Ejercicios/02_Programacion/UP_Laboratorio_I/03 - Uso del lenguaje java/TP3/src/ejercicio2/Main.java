package ejercicio2;

public class Main {
    public static void main(String[] args) {
        Computadora[] computadoras = new Computadora[2];

        Disco disco = new Disco("Toshiba", 200, 5400);

        computadoras[0] = new Computadora("Lenovo", "Thinkpad", 2018, Computadora.TipoComputadora.A,
                disco,
                new Procesador("AMD", "Ryzen 3 3200GE", 3.3f),
                new Memoria("Kingston", "KF432C16BBA/8", 3200)
        );
        computadoras[1] = new Computadora("Dell", "Inspiron", 2017, Computadora.TipoComputadora.L,
                disco,
                new Procesador("Intel", "Xeon W-2125", 4.0f),
                new Memoria("Kingston", "KF432C16BB/8", 3200)
        );

        for (int i = 0; i < computadoras.length; i++) {
            System.out.println(computadoras[i] + "\n");
        }
        /**
         * COMPUTADORA: Tipo A Marca: Lenovo Modelo: Thinkpad Año: 2018
         *     Disco: Marca: Toshiba Capacidad: 200.0gb Velocidad: 5400.0rpm
         *     Procesador: Marca: AMD Modelo: Ryzen 3 3200GE Velocidad: 3.3ghz
         *     Memoria: Marca: Kingston Modelo: KF432C16BBA/8 Velocidad: 3200ghz
         *
         * COMPUTADORA: Tipo L Marca: Dell Modelo: Inspiron Año: 2017
         *     Disco: Marca: Toshiba Capacidad: 200.0gb Velocidad: 5400.0rpm
         *     Procesador: Marca: Intel Modelo: Xeon W-2125 Velocidad: 4.0ghz
         *     Memoria: Marca: Kingston Modelo: KF432C16BB/8 Velocidad: 3200ghz
         */

        disco.setVelocidad(7200f);
        disco.setCapacidad(500f);

        for (int i = 0; i < computadoras.length; i++) {
            System.out.println(computadoras[i] + "\n");
        }
        /**
         * COMPUTADORA: Tipo A Marca: Lenovo Modelo: Thinkpad Año: 2018
         *     Disco: Marca: Toshiba Capacidad: 500.0gb Velocidad: 7200.0rpm
         *     Procesador: Marca: AMD Modelo: Ryzen 3 3200GE Velocidad: 3.3ghz
         *     Memoria: Marca: Kingston Modelo: KF432C16BBA/8 Velocidad: 3200ghz
         *
         * COMPUTADORA: Tipo L Marca: Dell Modelo: Inspiron Año: 2017
         *     Disco: Marca: Toshiba Capacidad: 500.0gb Velocidad: 7200.0rpm
         *     Procesador: Marca: Intel Modelo: Xeon W-2125 Velocidad: 4.0ghz
         *     Memoria: Marca: Kingston Modelo: KF432C16BB/8 Velocidad: 3200ghz
         */
    }
}