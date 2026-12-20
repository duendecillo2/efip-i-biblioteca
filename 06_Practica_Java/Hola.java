///usr/bin/env java "$0" "$@" ; exit $?
public class Hola {
    public static void main(String[] args) {
        String nombre = args.length > 0 ? args[0] : "mundo";
        System.out.println("Hola, " + nombre + "!");
    }
}
