function Class(base)
    local cls = {}
    cls.__index = cls
    cls.__type = "BaseClass"

    base = base or {}

    if base then
        setmetatable(cls, { __index = base })
        cls.__base = base
    end

    -- The unified constructor
    function cls:new(...)
        local obj = setmetatable({}, cls)
        if self.__base and self.__base.new then
            self.__base.new(obj, ...)
        end
        if obj.init then
            obj:init(...)
        end
        return obj
    end

    function cls:super(method, ...)
        if self.__base and self.__base[method] then
            return self.__base[method](self, ...)
        end
    end

    function cls:is_a(target)
        local mt = getmetatable(self)
        while mt do
            if mt == target then return true end
            mt = mt.__base
        end
        return false
    end

    setmetatable(cls, {
        __index = base,
        __call = function(_, ...)
            return cls:new(...)
        end
    })

    return cls
end

return Class
