package ar.com.rorra.validations;

public class InvalidStringException extends ValidationException {
    public InvalidStringException(ErrorType errorType) {
        super(errorType);
    }
}
