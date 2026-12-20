package ar.com.rorra.validations;

public class ValidationException extends RuntimeException {
    protected ErrorType errorType;

    public ValidationException(ErrorType errorType) {
        super();
        this.errorType = errorType;
    }

    public ValidationException(ErrorType errorType, String message) {
        super(message);
        this.errorType = errorType;
    }

    public String getMessage() {
        String message = super.getMessage();
        if (message != null) {
            return message;
        } else {
            switch (errorType) {
                case NegativeNumber:
                    return "El número es negativo";
                case Zero:
                    return "El número es cero";
                case NegativeOrZeroNumber:
                    return "El número es negativo o cero";
                case PositiveNumber:
                    return "El número es positivo";
                case PositiveOrZeroNumber:
                    return "El número es positivo o cero";
                case OutOfRange:
                    return "El número esta fuera del rango permitido";
                case EmptyString:
                    return "La cadena esta vacía";
                case TooShort:
                    return "La cadena es demasiado corta";
                case TooLong:
                    return "La cadena es demasiado larga";
                case StringOutOfRange:
                    return "La cadena esta fuera del rango permitido";
                default:
                    return "Error de validación";
            }
        }
    }

    public ErrorType getErrorType() {
        return this.errorType;
    }
}
