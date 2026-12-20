public class Singleton {
    private static Singleton uniqueInstance;

    private int data;

    private Singleton() {
    } //constructor PRIVADO!

    public static Singleton getInstance() {
        if (uniqueInstance == null) {
            uniqueInstance = new Singleton();
        }
        return uniqueInstance;
    }

    public void setData(int data) {
        this.data = data;
    }

    public int getData() {
        return data;
    }
}