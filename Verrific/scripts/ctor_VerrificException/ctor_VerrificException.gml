#export VerrificException

/// @desc An exception to be thrown due to invalid Verrific usage.
/// @arg {String} code              The code of the exception to differentiate between different exception causes.
/// @arg {String} description       A detailed description explaining the exception.
function VerrificException(_code, _description) constructor {
    /// @desc The code of the exception to differentiate between different exception causes.
    /// @type {String}
    code = _code;
    
    /// @desc A detailed description explaining the exception.
    /// @type {String}
    description = _description;
    
    toString = function() {
        return $"Verrific.{code}: {description}";
    }
}

/// @desc Creates a Verrific method not implemented exception, thrown from base methods to be implemented in derived type.
/// @arg {Struct} context               The instance whose method was not implemented.
/// @arg {String} method                The name of method that requires implementation in the derived type.
/// @returns {Struct.VerrificException}
VerrificException.not_implemented = function(_context, _method) {
    return new VerrificException(
        nameof(not_implemented),
        $"{instanceof(_context)}.{_method} was not implemented."
        );
}

/// @desc Creates a Verrific invalid operation exception, thrown when attempting an action invalid for the current state.
/// @arg {String} message               The instance whose method was not implemented.
/// @returns {Struct.VerrificException}
VerrificException.invalid_operation = function(_message) {
    return new VerrificException(nameof(invalid_operation), _message);
}

/// @desc Creates a Verrific no test algorithm exception, thrown from a test when it requires algorithm but has none.
/// @arg {Struct.VerrificTest} test     The test with no algorithm setup.
/// @returns {Struct.VerrificException}
VerrificException.test_no_algorithm = function(_test) {
    return new VerrificException(
        nameof(test_no_algorithm),
        $"The test {_test} has not been setup with any algorithm."
        );
}

/// @desc Creates a Verrific incomplete session exception, thrown when marking a session as ready before it's fully set up.
/// @arg {String} entity                The entity that hasn't been set up.
/// @returns {Struct.VerrificException}
VerrificException.session_incomplete = function(_entity) {
    return new VerrificException(
        nameof(session_incomplete),
        $"The test session cannot be marked as ready, because its {_entity} hasn't been set up."
        );
}

/// @desc Creates a Verrific session not ready exception, thrown when attempting to run the session before it's marked as ready.
/// @returns {Struct.VerrificException}
VerrificException.session_not_ready = function() {
    return new VerrificException(
        nameof(session_not_ready),
        $"The test session cannot be ran before being marked as ready."
        );
}

/// @desc Creates a Verrific provide undefined source exception, thrown from the provider utility when undefined source was given.
/// @arg {Function} type            The expected provided type, if any.
/// @returns {Struct.VerrificException}
VerrificException.provide_undefined_source = function(_type) {
    var _format = "Cannot provide {0} from the undefined source.";
    var _instancedesc = !is_undefined(_type) ? $"an instance of {script_get_name(_type)}" : "an instance";
    return new VerrificException(nameof(provide_undefined_source), string(_format, _instancedesc));
}

/// @desc Creates a Verrific provide unexpected type exception, thrown from the provider utility when the provided instance doesn't match an expected type.
/// @arg {Function} instance        The instance being provided.
/// @arg {Function} type            The expected provided type, if any.
/// @returns {Struct.VerrificException}
VerrificException.provide_unexpected_type = function(_instance, _type) {
    var _format = "Expected to provide {0}, but got " + $"the following {typeof(_instance)} instead: {_instance}";
    var _instancedesc = !is_undefined(_type) ? $"an instance of {script_get_name(_type)}" : "a struct instance";
    return new VerrificException(nameof(provide_unexpected_type), string(_format, _instancedesc));
}

