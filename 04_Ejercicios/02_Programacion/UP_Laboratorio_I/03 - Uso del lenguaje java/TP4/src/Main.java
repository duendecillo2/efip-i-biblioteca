class Empleado {
    int acelerar(int velocidad) {
        return velocidad;
    }
}

class Ejecutivo extends Empleado {
    int acelerar(int velocidad) {
        return velocidad * 2;
    }
}

public class Main {
    public static void main(String[] args) {
        Empleado e = new Ejecutivo();
        System.out.println(e.acelerar(10));
    }
}