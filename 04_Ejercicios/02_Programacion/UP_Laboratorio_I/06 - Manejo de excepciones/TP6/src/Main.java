import ar.com.rorra.validations.*;

public class Main {
    public static void main(String[] args) {
        int entero;
        float flotante;
        String cadena = "";

        entero = -1;
        try {
            IntegerValidations.isNegativeInteger(entero);
        } catch (InvalidNumberException e) {
            System.out.println(e.getMessage());
        }

        entero = 0;
        try {
            IntegerValidations.isPositiveOrZeroInteger(entero);
        } catch (InvalidNumberException e) {
            System.out.println(e.getMessage());
        }

        entero = 1;
        try {
            IntegerValidations.isPositiveInteger(entero);
        } catch (InvalidNumberException e) {
            System.out.println(e.getMessage());
        }

        entero = 5;
        try {
            IntegerValidations.isInRangeInteger(entero, 4, 8);
        } catch (InvalidNumberException e) {
            System.out.println(e.getMessage());
        }

        flotante = -1;
        try {
            FloatValidations.isNegativeFloat(flotante);
        } catch (InvalidNumberException e) {
            System.out.println(e.getMessage());
        }

        flotante = 0;
        try {
            FloatValidations.isPositiveOrZeroFloat(flotante);
        } catch (InvalidNumberException e) {
            System.out.println(e.getMessage());
        }

        flotante = 1;
        try {
            FloatValidations.isPositiveFloat(flotante);
        } catch (InvalidNumberException e) {
            System.out.println(e.getMessage());
        }

        flotante = 5;
        try {
            FloatValidations.isInRangeFloat(flotante, 4, 8);
        } catch (InvalidNumberException e) {
            System.out.println(e.getMessage());
        }

        try {
            StringValidations.isEmpty(cadena);
        } catch (InvalidStringException e) {
            System.out.println(e.getMessage());
        }

        cadena = "foo";
        try {
            StringValidations.isPresent(cadena);
        } catch (InvalidStringException e) {
            System.out.println(e.getMessage());
        }

        cadena = "foo";
        try {
            StringValidations.isMinLength(cadena, 2);
        } catch (InvalidStringException e) {
            System.out.println(e.getMessage());
        }

        cadena = "fooo";
        try {
            StringValidations.isMaxLength(cadena, 10);
        } catch (InvalidStringException e) {
            System.out.println(e.getMessage());
        }

        cadena = "foo";
        try {
            StringValidations.isInRangeLength(cadena, 2, 4);
        } catch (InvalidStringException e) {
            System.out.println(e.getMessage());
        }
    }
}