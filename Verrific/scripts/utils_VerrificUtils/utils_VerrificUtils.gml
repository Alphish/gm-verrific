#export VerrificUtils

/// @desc A set of utilities used in Verrific; access its methods via 'VerrificUtils.method_name(...)'.
function VerrificUtils() {
    /// @desc Creates or passes an instance from the given source, optionally ensuring a specific constructor type.
    /// @arg {Any} source           The instance source.
    /// @arg {Function} [type]      The expected type of the entity, if any.
    /// @returns {Any}
    static provide_entity = function(_source, _type = undefined) {
        if (is_undefined(_source))
            throw VerrificException.provide_undefined_source(_type);
        
        var _instance = _source;
        if (is_callable(_source)) {
            _instance = asset_has_tags(_source, "@@constructor", asset_script)
                ? new _instance()
                : _instance;
        }
        
        if (is_struct(_instance)) {
            if (is_undefined(_type) || is_instanceof(_instance, _type))
                return _instance;
        }
        throw VerrificException.provide_unexpected_type(_instance, _type);
    }
}

VerrificUtils(); // prepare the static methods
