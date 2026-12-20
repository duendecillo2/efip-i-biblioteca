package ar.com.rorra.validations;

public class InvalidNumberException extends ValidationException {
    public InvalidNumberException(ErrorType errorType) {
        super(errorType);
    }
}

