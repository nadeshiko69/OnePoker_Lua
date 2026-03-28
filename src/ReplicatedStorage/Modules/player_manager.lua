Player = {
    name = "",
    ready = false,
}

function Player:new(name)
    local obj = {
        name = name,
        ready = false,
    }
    setmetatable(obj, self)
    self.__index = self
    return obj
end

function Player:getName()
    print(self.name)
end

function Player:ready(ready)
    self.ready = ready
end
