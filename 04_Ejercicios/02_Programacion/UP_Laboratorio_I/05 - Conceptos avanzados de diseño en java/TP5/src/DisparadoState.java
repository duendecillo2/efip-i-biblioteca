public class DisparadoState implements State {
    public void armar(SistemaArmas ctx) {
    }
    public void desarmar(SistemaArmas ctx) {
        System.out.println("El arma se desarma");
        ctx.setState(new DesarmadoState());
    }
    public void cargarArma(SistemaArmas ctx) {
    }
    public void disparar(SistemaArmas ctx) {
    }
}
