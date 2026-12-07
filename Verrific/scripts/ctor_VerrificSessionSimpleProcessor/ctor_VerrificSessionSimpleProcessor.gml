#export VerrificSessionSimpleProcessor

/// @desc A simple test session processor, running tests in order.
/// @arg {Struct.VerrificTestSession} session       The session whose tests should be processed.
function VerrificSessionSimpleProcessor(_session) : VerrificSessionProcessor(_session) constructor {
    /// @ignore
    remaining_nodes = undefined;
    
    /// @ignore
    entered_suites = [];
    
    /// @ignore
    leave_indices = [];
    
    /// @ignore
    current_run = undefined;
    
    /// @desc Performs a single session processing step.
    /// @returns {Bool}
    static run_step = function() {
        if (session.is_finished)
            return true;
        else if (is_undefined(remaining_nodes))
            return process_selector();
        else if (!is_undefined(current_run))
            return process_test();
        else if (try_leave_suite())
            return false;
        else
            return prepare_node();
    }
    
    /// @ignore
    static process_selector = function() {
        if (!is_undefined(session.selector.error)) {
            session.is_finished = true;
            session.selector.cleanup();
            return true;
        } else if (session.selector.is_completed) {
            remaining_nodes = session.selector.result;
            session.selector.cleanup();
            return false;
        } else {
            session.selector.process_step();
            return false;
        }
    }
    
    /// @ignore
    static try_leave_suite = function() {
        if (array_length(entered_suites) == 0)
            return false;
        
        if (array_length(remaining_nodes) > 0 && remaining_nodes[0].node_index < array_last(leave_indices))
            return false;
        
        session.handler.leave_suite(array_pop(entered_suites));
        array_pop(leave_indices);
        return true;
    }
    
    /// @ignore
    static prepare_node = function() {
        var _node = array_shift(remaining_nodes);
        if (is_undefined(_node)) {
            session.is_finished = true;
            return true;
        }
        
        if (_node.test_item.is_suite) {
            session.handler.enter_suite(_node);
            array_push(entered_suites, _node);
            array_push(leave_indices, _node.get_index_after());
        } else {
            session.handler.enter_test(_node);
            current_run = _node.prepare_test();
            try {
                current_run.init();
                current_run.prepare_update();
            } catch (_exception) {
                current_run.error = _exception;
                current_run.prepare_update();
            }
        }
        return false;
    }
    
    /// @ignore
    static process_test = function() {
        if (current_run.is_completed || !is_undefined(current_run.error)) {
            complete_test();
            return false;
        }
        
        try {
            current_run.process_step();
            current_run.prepare_update();
        } catch (_exception) {
            current_run.error = _exception;
            current_run.prepare_update();
        }
        return false;
    }
    
    /// @ignore
    static complete_test = function() {
        current_run.cleanup();
        session.handler.receive_result(current_run);
        session.handler.leave_test(current_run.test_node);
        current_run = undefined;
    }
}
