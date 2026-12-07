#export VerrificSessionProcessor

/// @desc A base class for processing a given test session.
/// @arg {Struct.VerrificTestSession} session       The session to be processed.
function VerrificSessionProcessor(_session) constructor {
    /// @desc The session being processed.
    /// @returns {Struct.VerrificTestSession}
    session = _session;
    
    /// @desc Prepares the session for the processing. Initialises the session selector by default.
    static init = function() {
        session.selector.init();
    }
    
    /// @desc Processes the session until the given time limit.
    /// @arg {Real} limit       The limit until which the session should be processed.
    /// @returns {Bool}
    static run_until = function(_limit) {
        var _result = false;
        do {
            _result = run_step();
        } until (_result || get_timer() > _limit);
        return _result;
    }
    
    /// @desc Performs a single session processing step.
    /// @returns {Bool}
    static run_step = function() {
        throw VerrificException.not_implemented(self, nameof(run_step));
    }
}
