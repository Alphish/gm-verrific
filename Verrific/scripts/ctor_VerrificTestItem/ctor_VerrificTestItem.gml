#export VerrificTestItem

/// @desc A test item (a test suite or a test case).
/// @arg {String} title     The title of the test item.
function VerrificTestItem(_title) constructor {
    /// @desc Indicates whether the test item is a suite or not.
    static is_suite = false;
    
    /// @desc The title of the test item.
    /// @returns {String}
    title = _title
    
    /// @desc Yields the item typed as a test suite.
    /// @returns {Struct.VerrificTestCase}
    static as_test_case = function() {
        return self;
    }
    
    /// @desc Yields the item typed as a test suite.
    /// @returns {Struct.VerrificTestSuite}
    static as_suite = function() {
        return self;
    }
}
