#export VerrificTestMethod

/// @desc A test method information used for putting together its corresponding test item.
/// @arg {Function} callback        The callback to use as the test method.
function VerrificTestMethod(_callback = undefined) constructor {
    /// @desc The constructor of test type defining the method.
    /// @returns {Function}
    test_type = undefined;
    
    /// @desc The description of the system being tested.
    /// @returns {String}
    test_subject = undefined;
    
    /// @desc The name of the test type property holding the test method information.
    /// @returns {String}
    property_name = undefined;
    
    /// @desc The content or subject-based template of the test title.
    /// @returns {String}
    title_template = undefined;
    
    /// @desc The resolved test title.
    /// @returns {String}
    title = undefined;
    
    /// @desc The test method used for testing.
    /// @returns {Function}
    test_method = _callback;
    
    /// @desc Links the given callback as the test method.
    /// @arg {Function} callback        The test method callback.
    /// @returns {Struct.VerrificTestMethod}
    static with_test_method = function(_callback) {
        if (!is_undefined(test_method))
            throw VerrificException.invalid_operation($"Cannot link a test method to {instanceof(self)}; it already has a test method.");
        
        test_method = method(undefined, _callback);
        return self;
    }
    
    /// @desc Sets the title template or the title shown for the test method.
    /// @arg {String} title             The title of the test method.
    /// @returns {Struct.VerrificTestMethod}
    static with_title = function(_title) {
        title_template = _title;
        return self;
    }
    
    /// @desc Links the test type and property information and resolves the title.
    /// @arg {Function} type            The test type constructor.
    /// @arg {String} subject           The test subject description.
    /// @arg {String} property          The name of the property holding the test information.
    static link_test_type = function(_type, _subject, _property) {
        test_type = _type;
        test_subject = _subject;
        property_name = _property;
        
        title_template ??= $"{"{0}"} {string_replace_all(property_name, "_", " ")}";
        title = string(title_template, test_subject);
    }
    
    /// @desc Creates the test case or test suite corresponding to the given test method.
    /// @returns {Struct.VerrificTestItem}
    static create_test_item = function() {
        throw VerrificException.not_implemented(self, nameof(create_test_item));
    }
}
