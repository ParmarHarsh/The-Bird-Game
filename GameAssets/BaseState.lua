BaseState = Class{}

-- Base state class with default empty implementations
function BaseState:init() end
function BaseState:enter() end
function BaseState:exit() end
function BaseState:update(dt) end
function BaseState:render() end
