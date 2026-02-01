GameOverState = Class{__includes = BaseState}

-- Store the final score when entering game over state
function GameOverState:enter(parameters)
  self.score = parameters.score
end

-- Handle input to restart the game
function GameOverState:update(dt)
  if love.keyboard.wasPressed('return') then
    GameState:change('countdown')
  end
end

-- Render the final score and restart instructions
function GameOverState:render()
  love.graphics.setFont(bigFont)
  love.graphics.printf(self.score, 0, 100, VIRTUAL_WIDTH, 'center')

  love.graphics.setFont(smallFont)
  love.graphics.printf('Press Enter to play again', 0, 150, VIRTUAL_WIDTH, 'center')
end