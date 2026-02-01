CountdownState = Class { __includes = BaseState }

-- Countdown duration before game starts
local COUNTDOWN_TIME = 5.5

-- Initialize countdown timer
function CountdownState:enter()
  love.graphics.setFont(bigFont)
  self.timer = COUNTDOWN_TIME
end

-- Update timer and transition to play state when countdown ends
function CountdownState:update(dt)
  self.timer = self.timer - dt
  if(self.timer <= 0.5) then
    GameState:change('play')
  end
end

-- Render the countdown number
function CountdownState:render()
  love.graphics.printf(tostring(math.floor(self.timer + 0.5)), 0, 100, VIRTUAL_WIDTH, 'center')
end