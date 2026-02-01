MachineState = Class{}

-- Initialize the state machine with available states
function MachineState:init(states)
  self.empty = {
    render = function() end,
    update = function() end,
    enter = function() end,
    exit = function () end
  }

  self.states = states or {}
  self.current = self.empty
end

-- Change to a new state, calling enter with parameters
function MachineState:change(stateName, parameters)
  assert(self.states[stateName])
  self.current = self.states[stateName]()
  self.current:enter(parameters)
end

-- Update the current state
function MachineState:update(dt)
  self.current:update(dt)
end

-- Render the current state
function MachineState:render()
  self.current:render()
end