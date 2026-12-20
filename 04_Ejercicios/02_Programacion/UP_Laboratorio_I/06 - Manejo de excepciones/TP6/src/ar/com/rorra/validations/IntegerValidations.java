package ar.com.rorra.validations;

public class IntegerValidations {
    public static boolean isPositiveInteger(int number) throws InvalidNumberException {
        if (number <= 0) {
            throw new InvalidNumberException(ErrorType.NegativeOrZeroNumber);
        }
        return true;
    }

    public static boolean isPositiveOrZeroInteger(int number) throws InvalidNumberException {
        if (number < 0) {
            throw new InvalidNumberException(ErrorType.NegativeNumber);
        }
        return true;
    }

    public static boolean isNegativeInteger(int number) throws InvalidNumberException {
        if (number >= 0) {
            throw new InvalidNumberException(ErrorType.PositiveOrZeroNumber);
        }
        return true;
    }

    public static boolean isNegativeOrZeroInteger(int number) throws InvalidNumberException {
        if (number > 0) {
            throw new InvalidNumberException(ErrorType.PositiveNumber);
        }
        return true;
    }

    public static boolean isInRangeInteger(int number, int min, int max) throws InvalidNumberException {
        if (number < min || number > max) {
            throw new InvalidNumberException(ErrorType.OutOfRange);
        }
        return true;
    }

    public static boolean isMinInteger(int number, int min) throws InvalidNumberException {
        if (number < min) {
            throw new InvalidNumberException(ErrorType.OutOfRange);
        }
        return true;
    }

    public static boolean isMaxInteger(int number, int max) throws InvalidNumberException {
        if (number > max) {
            throw new InvalidNumberException(ErrorType.OutOfRange);
        }
        return true;
    }
}
