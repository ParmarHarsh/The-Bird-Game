PlayState = Class{__includes = BaseState}

local PIPE_SPAWN_INTERVAL = 2.5
local PIPE_WIDTH = 70

-- Initialize game objects and state
function PlayState:init()
  self.bird = Bird()
  self.pipePairs = {}
  self.timer = 0
  self.score = 0
end

-- Update game logic: spawn pipes, check collisions, update score
function PlayState:update(dt)

  self.timer = self.timer + dt

  if(self.timer > PIPE_SPAWN_INTERVAL) then
    table.insert(self.pipePairs, TopLowerPipes())
    self.timer = 0
  end

  -- Check if bird hits the ground
  if(self.bird.y + self.bird.height) >= VIRTUAL_HEIGHT - 16 then
    sounds['collision']:play()
      GameState:change('gameOver', {
        score = self.score
      })
  end

  -- Update pipes and check for scoring/collisions
  for k, pair in pairs(self.pipePairs) do
    pair:update(dt)
    self:checkForScore(pair)
    self:checkForCollision(pair)
  end

  self.bird:update(dt)

  -- Remove pipes that have moved off-screen
  for k, pipePair in pairs(self.pipePairs) do
    if pipePair.remove then
      table.remove(self.pipePairs, k)
    end
  end
end

-- Check if bird has passed a pipe pair for scoring
function PlayState:checkForScore(pipePair)
  if(pipePair.x + PIPE_WIDTH < self.bird.x and not pipePair.scored) then
    self.score = self.score + 1
    pipePair.scored = true
    sounds['scored']:play()
  end
end

-- Check for collision between bird and pipes
function PlayState:checkForCollision(pipePair)
  for k, pipe in pairs(pipePair.pipes) do
    if self.bird:collides(pipe) then
      sounds['collision']:play()
      GameState:change('gameOver', {
        score = self.score
      })
    end
  end
end

-- Render pipes, bird, and score
function PlayState:render()

  for k, pipePair in pairs(self.pipePairs) do
    pipePair:render()
  end
  self.bird:render()
  love.graphics.setFont(smallFont)
  love.graphics.print('SCORE: ' .. tostring(self.score), 10, 10)
end