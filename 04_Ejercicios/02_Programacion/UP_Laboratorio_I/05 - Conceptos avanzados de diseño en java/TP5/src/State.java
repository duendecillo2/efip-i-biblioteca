public interface State {
    public void armar(SistemaArmas ctx);
    public void desarmar(SistemaArmas ctx);
    public void cargarArma(SistemaArmas ctx);
    public void disparar(SistemaArmas ctx);
}
