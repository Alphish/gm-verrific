/// @desc A simple test processor with added interception of inner test results to validate them.
/// @arg {Struct.VerrificTestSession} session       The session whose tests should be processed.
function DogfoodSessionProcessor(_session) : VerrificSessionSimpleProcessor(_session) constructor {
    
    /// @ignore
    static complete_test = function() {
        current_run.cleanup();
        
        var _dogfood_run = new DogfoodTestRun(current_run);
        try {
            _dogfood_run.init();
            _dogfood_run.process_step();
            _dogfood_run.prepare_update();
        } catch (_exception) {
            _dogfood_run.error = _exception;
            _dogfood_run.prepare_update();
        }
        session.handler.receive_result(_dogfood_run.output_run);
        session.handler.leave_test(_dogfood_run.output_run.test_node);
        current_run = undefined;
    }
}