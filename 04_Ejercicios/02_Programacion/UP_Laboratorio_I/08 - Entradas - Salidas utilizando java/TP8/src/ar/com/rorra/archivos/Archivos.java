package ar.com.rorra.archivos;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.charset.StandardCharsets;
import java.nio.file.StandardOpenOption;

public class Archivos {
    private static void copiarArchivos(String origen, String destino, boolean borrar) throws IOException {
        File[] archivos = new File(origen).listFiles();

        if (archivos != null) {
            for (File file : archivos) {
                Path origenPath = file.toPath();
                Path destinoPath = Paths.get(destino, file.getName());

                if (file.isFile()) {
                    Files.copy(origenPath, destinoPath);
                    if (borrar) {
                        Files.delete(origenPath);
                    }
                }
            }
        }
    }

    public static void copiar(String origen, String destino) throws IOException {
        copiarArchivos(origen, destino, false);
    }

    public static void mover(String origen, String destino) throws IOException {
        copiarArchivos(origen, destino, true);
    }

    public static void borrar(String directorio) throws IOException {
        File[] archivos = new File(directorio).listFiles();

        if (archivos != null) {
            for (File file : archivos) {
                Path path = file.toPath();

                if (file.isFile()) {
                    Files.delete(path);
                }
            }
        }
    }

    public static Archivo leerArchivo(String archivo) throws IOException {
        Path path = Path.of(archivo);
        byte[] bytes = Files.readAllBytes(path);
        if (isTextFile(bytes)) {
            return new Archivo(new String(bytes, StandardCharsets.UTF_8));
        } else {
            return new Archivo(bytes);
        }
    }

    public static void agregar(String archivo, String texto) throws IOException {
        Path path = Path.of(archivo);
        byte[] bytesToAppend = (texto + System.lineSeparator()).getBytes(StandardCharsets.UTF_8);
        Files.write(path, bytesToAppend, StandardOpenOption.APPEND);
    }

    private static boolean isTextFile(byte[] data) {
        for (byte b : data) {
            if (b < 32 && b != 9 && b != 10 && b != 13) {
                return false;
            }
        }
        return true;
    }
}
