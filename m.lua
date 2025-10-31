local Class = require "disaronno.class"

local Animal = Class()

function Animal:init(name)
    self.name = name or "unnamed animal"
end

function Animal:whoami()
    print("Hi Dad, i'm '" .. self.name .. "'")
end
function Animal:noise()
    print("Hi Dad, i'm '" .. self.name .. "' i make no sound")
end

local ani = Animal()
ani:whoami()
ani:noise()

local Dog = Class(Animal)

function Dog:init(name, sound)
    self:super('init', name)
    self.sound = sound or "Bark!"
end
function Dog:noise()
    print(self.sound)
end

local dog = Dog('Dachshund', "Yippee!!!")
dog:whoami()
dog:noise()