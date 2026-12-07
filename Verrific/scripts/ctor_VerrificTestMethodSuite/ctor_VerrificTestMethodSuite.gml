#export VerrificTestMethodSuite

/// @desc A test suite covering test methods for the given test type.
/// @arg {Function} type            The test type constructor.
/// @arg {String} [subject]         The test subject description.
/// @arg {String} [title]           The title of the test suite.
function VerrificTestMethodSuite(_type, _subject = undefined, _title = undefined) : VerrificTestSuite(_title) constructor {
    var _reference_test = new _type(); // ensuring statics are initialised
    
    /// @ignore
    test_type = _type;
    
    /// @ignore
    test_subject = _subject ?? _reference_test.test_subject;
    
    /// @ignore
    title ??= $"{test_subject} tests";
    
    /// @ignore
    found_methods = [];
    
    /// @desc Discovers test items from test methods.
    static discover = function() {
        struct_foreach(static_get(test_type), function(_property, _value) {
            if (_property == nameof(available_test_methods))
                found_methods = _value;
            
            if (!is_instanceof(_value, VerrificTestMethod))
                return;
            
            _value.link_test_type(test_type, test_subject, _property);
        });
        
        items = array_map(found_methods, function(_mtd) { return _mtd.create_test_item(); });
    }
}
