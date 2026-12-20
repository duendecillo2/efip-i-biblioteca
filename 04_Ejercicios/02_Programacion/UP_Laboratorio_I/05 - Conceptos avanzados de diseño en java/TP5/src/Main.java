public class Main {
    public static void main(String[] args) {
//        SistemaArmas arma = new SistemaArmas();
//        arma.armar();
//        arma.cargarArma();
//        arma.disparar();
//        arma.desarmar();
//        arma.armar();
//        arma.desarmar();

        Singleton s1 = Singleton.getInstance();
        s1.setData(10);

        hacerAlgo();
    }

    public static void hacerAlgo() {
        Singleton s = Singleton.getInstance();
        System.out.println(s.getData());
    }

}