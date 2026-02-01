TitleScreenState = Class{__includes = BaseState}

-- Handle input to start the game
function TitleScreenState:update(dt)
  if love.keyboard.wasPressed('return') then
    GameState:change('countdown')
  end
end

-- Render the title screen with game name and instructions
function TitleScreenState:render()
  love.graphics.setFont(bigFont)
  love.graphics.printf('The Bird Game', 0, 100, VIRTUAL_WIDTH, 'center')
  love.graphics.setFont(smallFont)
  love.graphics.printf('Press ENTER to play', 0, 150, VIRTUAL_WIDTH, 'center')
end