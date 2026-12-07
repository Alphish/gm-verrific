#export VerrificSessionTreeSelector

/// @desc A session test selector adding all tests in a tree for processing.
/// @arg {Struct.VerrificTestTree} tree     The test tree to process.
function VerrificSessionTreeSelector(_tree) : VerrificSessionSelector() constructor {
    /// @desc The test tree to process in the test session.
    /// @returns {Struct.VerrificTestTree}
    tree = _tree;
    
    
    /// @desc Copies all test tree nodes for processing in the test session.
    static init = function() {
        result = [];
        array_copy(result, 0, tree.all_nodes, 0, array_length(tree.all_nodes));
        is_completed = true;
    }
    
    /// @desc Returns true to indicate the processing has finished.
    /// @return {Bool}
    static process_step = function() {
        return true;
    }
}
