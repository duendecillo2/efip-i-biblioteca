package ar.com.rorra.validations;

public class StringValidations {
    public static boolean isEmpty(String value) {
        if (value != null && value.length() > 0) {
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

    public static boolean isMinLength(String value, int min) {
        if (value == null || value.length() < min) {
            throw new InvalidStringException(ErrorType.TooShort);
        }
        return true;
    }

    public static boolean isMaxLength(String value, int max) {
        if (value == null || value.length() > max) {
            throw new InvalidStringException(ErrorType.TooLong);
        }
        return true;
    }

    public static boolean isInRangeLength(String value, int min, int max) {
        if (value == null || value.length() < min || value.length() > max) {
            throw new InvalidStringException(ErrorType.StringOutOfRange);
        }
        return true;
    }
}
