function makeFrames(sheet) -- sheet
  local sw, sh = sheet:getDimensions()
  local fw, fh = sw / 3, sh /4
  local frames = {}
  for row = 1, 4 do
    frames[row] = {}
    for col = 1, 3 do
      frames[row][col] = love.graphics.newQuad(
        (col-1) * fw, (row - 1) * fh, fw, fh, sw, sh
      )
    end
  end
  return frames, fw ,fh
end

function love.load()
  -- Runs once when the game starts.
  x, y = 400, 300

  -- intro
  screen = "intro"
 introlines = {
    "It's a chilly evening in the burrow.",
    "Hungy Bunwife has decided to make the best carrot stew in the whole history of stews!"
 }
  introindex = 1
  introShown = 0
  introTimer = 0

  -- backgrounds
  kitchenbackground = love.graphics.newImage("sprites/kitchen_background.png")
  kitchenbackground:setFilter("nearest", "nearest")

  -- Bunwife<33
  bunwifeSheet = love.graphics.newImage("sprites/bunwife_walk_sheet.png")
  bunwifeSheet:setFilter("nearest", "nearest")
  bunwifeFrames, bwframeW, bwframeH = makeFrames(bunwifeSheet)

  -- Husbun :3
  husbunsheet = love.graphics.newImage("sprites/husbun_walk_sheet.png")
  husbunsheet:setFilter("nearest","nearest")
  husbunFrames, hbframeW, hbframeH = makeFrames(husbunsheet)

  DOWN, LEFT, RIGHT, UP = 1, 2, 3, 4
  direction = DOWN
  frame = 1
  timer = 0

end

function love.update(dt)
  -- Runs every frame. dt is the time since the last frame, in seconds.
  if screen == "intro" then
     introTimer = introTimer +dt
     introShown = math.floor(introTimer * 40)
  return
  end

  local speed = 250
  local moving = false

  if love.keyboard.isDown("left","a") then x = x - speed * dt; direction = LEFT; moving = true end
  if love.keyboard.isDown("right","d") then x = x + speed * dt; direction = RIGHT; moving = true end
  if love.keyboard.isDown("up","w") then y = y - speed * dt; direction = UP; moving = true end
  if love.keyboard.isDown("down","s") then y = y + speed * dt; direction = DOWN; moving = true end

  if moving then
    timer = timer + dt
    if timer > 0.15 then
      timer = timer - 0.15
      frame = frame % 3 + 1
    end
  else
    frame = 1
    timer = 0
  end
end

function love.draw()
  love.graphics.setColor(1,1,1)

  if screen == "intro" then
    love.graphics.printf(string.sub(introlines[introindex], 1, introShown),100,250,600, "center")

  elseif screen == "kitchen" then
    love.graphics.draw(kitchenbackground, 0, 0, 0, 2.5, 2.5) -- for that undertale vibe
    love.graphics.draw(bunwifeSheet, bunwifeFrames[direction][frame],
      x, y, 0, 3, 3, bwframeW / 2, bwframeH / 2)
  end
end

function love.keypressed(key)
if key == "escape" then
      love.event.quit()
  end
if screen == "intro" and key == "space" then
    if introShown < #introlines[introindex] then
      introTimer = 999
    elseif introindex < #introlines then
      introindex = introindex + 1
      introTimer = 0
      introShown = 0
    else
      screen = "kitchen"
    end
  end
end
