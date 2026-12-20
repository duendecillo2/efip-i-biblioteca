public class SistemaArmas {
    private State state;
    public SistemaArmas() {
        state = new DesarmadoState();
    }
    public void armar() {
        state.armar(this);
    }
    public void desarmar() {
        state.desarmar(this);
    }
    public void cargarArma() {
        state.cargarArma(this);
    }
    public void disparar() {
        state.disparar(this);
    }
    public void setState(State state) {
        this.state = state;
    }

}
