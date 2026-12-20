package ar.com.rorra.validations;

public class StringValidations {
    public static boolean isEmpty(String value) {
        if (value == null || value.isEmpty()) {
            throw new InvalidStringException(ErrorType.NonEmptyString);
        }
        return true;
    }

    public static boolean isPresent(String value) {
        if (value == null || value.isEmpty()) {
            throw new InvalidStringException(ErrorType.EmptyString);
        }
        return true;
    }

}
