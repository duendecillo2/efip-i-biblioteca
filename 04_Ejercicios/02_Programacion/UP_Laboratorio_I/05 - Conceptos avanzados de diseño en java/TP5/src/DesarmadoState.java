public class DesarmadoState implements State {
    public void armar(SistemaArmas ctx) {
        System.out.println("El arma se arma");
        ctx.setState(new ArmadoState());
    }
    public void desarmar(SistemaArmas ctx) {
    }
    public void cargarArma(SistemaArmas ctx) {
    }
    public void disparar(SistemaArmas ctx) {
    }
}
