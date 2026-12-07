#export VerrificFact

/// @desc A test method information for a simple function call.
/// @arg {Function} callback        The callback to use as the test method.
function VerrificFact(_callback = undefined) : VerrificTestMethod(_callback) constructor {
    
    /// @desc Creates a single test case for the associated callback..
    /// @returns {Struct.VerrificTestItem}
    static create_test_item = function() {
        return new VerrificCallbackTestCase(title, test_method).with_test_type(test_type);
    }
}
