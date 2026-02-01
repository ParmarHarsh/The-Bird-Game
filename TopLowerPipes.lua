require 'Pipe'

TopLowerPipes = Class{}

-- Gap between upper and lower pipes
local PIPE_GAP = 100
local SCROLL_SPEED = -60

-- Initialize a pair of pipes with random height
function TopLowerPipes:init()
  local topPipeY = math.random(40, VIRTUAL_HEIGHT / 2)
  self.x = VIRTUAL_WIDTH
  self.pipes = {
    ['upper'] = Pipe(self.x, topPipeY, 'top'),
    ['lower'] = Pipe(self.x, topPipeY + PIPE_GAP, 'bottom')
  }
  self.remove = false
  self.scored = false
end

-- Update pipe positions and mark for removal if off-screen
function TopLowerPipes:update(dt)
  if self.x + self.pipes['upper'].width > 0 then
    self.x = self.x + SCROLL_SPEED * dt
    self.pipes['upper'].x = self.x
    self.pipes['lower'].x = self.x
  else
    self.remove = true
  end
end

-- Render both pipes in the pair
function TopLowerPipes:render()
  for k, pipe in pairs(self.pipes) do
    pipe:render()
  end
end