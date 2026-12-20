import ar.com.rorra.archivos.Archivo;
import ar.com.rorra.archivos.ArchivoTipo;
import ar.com.rorra.archivos.Archivos;

import java.io.IOException;

public class Main {
    public static void main(String[] args) {
        try {
            System.out.println("Copiando archivos de origenCopiar a destinoCopiar...");
            Archivos.copiar("origenCopiar", "destinoCopiar");
        } catch (IOException e) {
            System.out.println("Error al copiar archivos: " + e.getMessage());
        }

        try {
            System.out.println("Moviendo archivos de origenMover a destinoMover...");
            Archivos.mover("origenMover", "destinoMover");
        } catch (IOException e) {
            System.out.println("Error al mover archivos: " + e.getMessage());
        }

        try {
            System.out.println("Borrando archivos de borrar...");
            Archivos.borrar("borrar");
        } catch (IOException e) {
            System.out.println("Error al borrar archivos: " + e.getMessage());
        }

        try {
            System.out.println("Leyendo archivo archivo.txt...");
            Archivo archivo = Archivos.leerArchivo("archivo.txt");
            if (archivo.getTipo() == ArchivoTipo.TEXTO) {
                System.out.println(archivo.getTexto());
            } else {
                System.out.println(archivo.getBytes());
            }

            System.out.println("Leyendo archivo archivo.bin...");
            Archivo binario = Archivos.leerArchivo("archivo.bin");
            if (binario.getTipo() == ArchivoTipo.TEXTO) {
                System.out.println(binario.getTexto());
            } else {
                System.out.println(binario.getBytes());
            }
        } catch (IOException e) {
            System.out.println("Error al leer archivo: " + e.getMessage());
        }

        try {
            System.out.println("Agregando texto al archivo archivo.txt...");
            Archivos.agregar("archivo.txt", "Texto agregado");
        } catch (IOException e) {
            System.out.println("Error al agregar texto al archivo: " + e.getMessage());
        }
    }
}