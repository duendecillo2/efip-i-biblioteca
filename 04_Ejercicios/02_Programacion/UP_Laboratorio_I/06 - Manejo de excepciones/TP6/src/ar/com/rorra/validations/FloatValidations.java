package ar.com.rorra.validations;

public class FloatValidations {
    public static boolean isPositiveFloat(float number) throws InvalidNumberException {
        if (number <= 0) {
            throw new InvalidNumberException(ErrorType.NegativeOrZeroNumber);
        }
        return true;
    }

    public static boolean isPositiveOrZeroFloat(float number) throws InvalidNumberException {
        if (number < 0) {
            throw new InvalidNumberException(ErrorType.NegativeNumber);
        }
        return true;
    }

    public static boolean isNegativeFloat(float number) throws InvalidNumberException {
        if (number >= 0) {
            throw new InvalidNumberException(ErrorType.PositiveOrZeroNumber);
        }
        return true;
    }

    public static boolean isNegativeOrZeroFloat(float number) throws InvalidNumberException {
        if (number > 0) {
            throw new InvalidNumberException(ErrorType.PositiveNumber);
        }
        return true;
    }

    public static boolean isInRangeFloat(float number, float min, float max) throws InvalidNumberException {
        if (number < min || number > max) {
            throw new InvalidNumberException(ErrorType.OutOfRange);
        }
        return true;
    }

    public static boolean isMinFloat(float number, float min) throws InvalidNumberException {
        if (number < min) {
            throw new InvalidNumberException(ErrorType.OutOfRange);
        }
        return true;
    }

    public static boolean isMaxFloat(float number, float max) throws InvalidNumberException {
        if (number > max) {
            throw new InvalidNumberException(ErrorType.OutOfRange);
        }
        return true;
    }
}