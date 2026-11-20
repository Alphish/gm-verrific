/// @desc A simple test run executing its test in a single step.
/// @arg {Struct.VerrificTestNode} node     The test node the run has been made for.
function VerrificTestInstantRun(_node) : VerrificTestRun(_node) constructor {
    
    /// @desc Executes the entire test, and returns true to indicate the test is finished.
    /// @returns {Bool}
    static process_step = function() {
        test.execute(test);
        is_completed = true;
        return true;
    }
}
