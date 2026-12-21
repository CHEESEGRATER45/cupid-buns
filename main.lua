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

function hitswall(px, py)
  local bx, by = px + hit.ox, py + hit.oy
  for i, wall in ipairs(walls) do
    if bx < wall.x + wall.w and bx + hit.w > wall.x
       and by < wall.y + wall.h and by + hit.h > wall.y then
      return true
    end
  end
    return false
end

function overlaps(a, b)
  return a.x < b.x + b.w and a.x + a.w > b.x
  and a.y <b.y + b.h and a.y + a.h > b.y
end

function love.load()

  x, y = 400, 300
  DOWN, LEFT, RIGHT, UP = 1, 2, 3, 4
  -- hitbox
  hit = {ox = -42, oy = 18, w = 36, h = 30}
  -- font
  font = love.graphics.newFont("fonts/PressStart2P-Regular.ttf", 16)
  love.graphics.setFont(font)

  -- intro
  screen = "intro"
 introlines = {
    "It's a chilly evening in the burrow.",
    "Hungy Bunwife has decided to make the best carrot stew in the whole history of stews!"
 }
  introindex = 1
  introShown = 0
  introTimer = 0


  -- outro
  outrolines= {
    "Bunwife cooks the stew with all her heart.",
    "The stew is perfect. Bunwife eats 75% of it.",
    "Husbun notices. He loves it. (secretly) :3",
    "THE END"
  }
  outroindex = 1
  outroShown = 0
  outrotimer = 0

  -- backgrounds :3

  -- kitchen
  kitchenbackground = love.graphics.newImage("sprites/kitchen_background.png")
  kitchenbackground:setFilter("nearest", "nearest")
  -- living room
    livingbackground = love.graphics.newImage("sprites/living_room_bg.png")
    livingbackground:setFilter("nearest", "nearest")
  -- garden
  gardenbackground = love.graphics.newImage("sprites/garden_bg.png")
  gardenbackground:setFilter("nearest", "nearest")



  -- walls


      kitchenwalls = {
      {x = 0, y = 0, w = 800, h = 120}, -- top
      {x = 0, y = 0, w= 40, h = 600}, -- left
      {x = 758, y = 120, w = 42, h = 480}, -- right
      {x = 0, y = 560, w = 800, h = 40}, -- bottom
      {x = 133, y = 485, w = 119, h = 77}, -- table
      {x = 257, y= 506, w= 41, h = 41}, -- right stool
      {x = 87,  y = 506, w = 40,  h = 41},  -- left stool
      {x = 400, y = 120, w =40, h = 20}, -- the basket stool
      {x = 712, y= 165, w = 46, h= 88}, -- the sink table
      {x = 670, y= 207, w = 42, h= 46}, -- another part of the sink table
      }

    walls = kitchenwalls

      livingwalls= {
      {x = 0, y = 0, w = 800, h = 125}, -- top + furniture
      {x = 0, y = 0, w= 40, h = 600}, -- left
      {x = 758, y = 120, w = 42, h = 480}, -- right
      {x = 0, y = 560, w = 800, h = 40}, -- bottom
      {x = 42, y= 462, w = 46, h= 82}, -- study desk
      {x = 95, y= 487, w = 35, h = 42 }, -- deskstool
      {x =  580, y =340, w = 68, h = 55,}, -- tv
      {x = 545, y = 431, w=40, h=31}, -- orange cushion
      {x = 575, y = 447, w = 40, h= 33}, -- pink cushion (hubun loves to eep on this one :3)
      }

    eepyBunwalls= {
      {x = 518, y = 438, w = 81, h = 45}, -- husbun (body)
      {x = 566, y = 414, w= 28, h = 24} -- husbun (ears)
    }

      gardenwalls = {
    {x= 0, y=0, w = 800, h= 196 }, -- burrow
    {x=0, y=0, w=10, h= 600}, -- left side
    {x=790, y=0, w=10, h=600}, -- right side
    {x=0, y=590, w=800, h=1},   -- bottom
    {x= 30, y = 160, w= 135, h = 70}, -- bush (left)
    {x=745, y= 160, w= 55, h=70}, -- bush (right)
    {x=12, y=238, w=76, h = 40}, -- container
    {x=463, y=400, w=116, h=90}, -- table
    {x= 425, y=395, w=35, h=32}, -- stool1
    {x= 408, y=458, w=35, h=32} , -- stool2
    {x=727, y =271, w=16, h=24}, -- bridge post 1
    {x=727, y =363, w=16, h=34}  -- bridge post 2



      }

    for i, w in ipairs(eepyBunwalls) do
     table.insert(livingwalls, w)
    end

    -- nuuu eep button >:(
    husbunawake = false
    basketgiven = false
    husbunnear = false
    husbunzone = {x=470, y=390, w=190, h=140}
    husbunstand = {x= 560, y=430}
    husbunDIRECTION = LEFT
    player = "bunwife"
    bunwifestand = {x = 470, y = 440}
    bunwifestandhitbox = {x= 428, y = 458, w=36, h=30}

    showDebug = false

  -- pantry
  --pantrynearimg = love.graphics.newImage("sprites/pantry_near.png")
  --pantrynearimg:setFilter("nearest", "nearest")
  pantryopenimg = love.graphics.newImage("sprites/pantry_open.png")
  pantryopenimg:setFilter("nearest", "nearest")

  pantryopen = false
  pantrynear = false
  pantryzone = {x= 40, y=120, w=120, h=50}
  pantrywall = {x = 150, y =120, w= 10, h = 33}

  -- basket
  basketimg = love.graphics.newImage("sprites/basket.png")
  basketimg:setFilter("nearest", "nearest")
  basketstool = {x=402, y=88}
  basketfullimg = love.graphics.newImage("sprites/basket_full.png")
  basketfullimg:setFilter("nearest", "nearest")
  basketfullstool =false
  stoolzone = {x =370, y=120, w=100, h=70}
  stoolnear = false
  basketpickedup = false
  basketplaced = false
  basketspot = {x=0,y=0, screen =nil}
  basketnear = false
  basketreturned = false
  bunwifenear = false
  bunwifezone = {x = 400, y = 390, w=140, h = 130 }
  husbunspot = nil


  -- cook at the drawer
  cooknear = false
  cookzone = {x=240, y=120, w=125, h=50}


  -- carrot
  -- normal
  carrotimg = love.graphics.newImage("sprites/carrot.png")
  carrotimg:setFilter("nearest","nearest")
  -- rotten
  rcarrotimg =love.graphics.newImage("sprites/rotten_carrot.png")
  rcarrotimg:setFilter("nearest","nearest")
  -- icon
  carroticon = love.graphics.newImage("sprites/carrot_icon.png")
  carroticon:setFilter("nearest", "nearest" )

  carrotfarm = {
    {x= 81, y=312, row =1},
    {x =163, y=319, row =1},

    {x=121, y= 344, row=2},
    {x= 76, y=366, row=2},
    {x=166, y=374, row=2},

    {x=112, y=404, row=3, rotten=true}, -- rotten one :(
    {x=173, y=429, row=3},
    {x=73, y=451, row=3},
    {x=128, y=462, row =3},

    {x=95, y=510, row=4},
    {x=172, y=508, row=4},
  }
  carrotrows = {
    {x=30, y=290, w=180, h=50},
    {x=30, y=340, w=180, h=60},
    {x=30, y=400, w=180, h=65},
    {x=30, y=465, w=180, h=70},
  }
  carrotnear = nil
  -- carrotheld = 0
  -- maxhold = 2
  carrotinbasket = 0
  maxcarrotinbasket = 10


  -- doors

  -- door kitchen --> living
  kldoorzone = {x = 752, y = 317, w = 6, h = 83}
  kldoornear = false

  -- door living --> kitchen
  lkdoorzone = {x=40, y=322, w=6, h=78}
  lkdoornear = false

  -- door living --> garden
  lgdoorzone = {x=350, y=120, w=110, h=50}
  lgdoornear = false

  -- door garden -- living
  gldoorzone = {x=340, y=196, w=100, h=45}
  gldoornear = false


  -- door garden --> living

  -- Bunwife<33
  -- normal
  bunwifeSheet = love.graphics.newImage("sprites/bunwife_walk_sheet.png")
  bunwifeSheet:setFilter("nearest", "nearest")
  bunwifeFrames, bwframeW, bwframeH = makeFrames(bunwifeSheet)
  -- carry full basket
  bunwifefullbasketsheet = love.graphics.newImage("sprites/bunwife_basket_full_sheet.png")
  bunwifefullbasketsheet: setFilter("nearest", "nearest")
  bunwifefullbasketFrames, bwfframeW, bwfframeH = makeFrames(bunwifefullbasketsheet)


  --angy >:(
  bunwifeAngySheet = love.graphics.newImage("sprites/bunwife_angy_walk_sheet.png")
  bunwifeAngySheet:setFilter("nearest","nearest")
  bunwifeAngyFrames, bwaframeW, bwaframeH = makeFrames(bunwifeAngySheet)

  bunwifeaStandingimg = love.graphics.newImage("sprites/bunwife_standing_angy.png")
  bunwifeaStandingimg:setFilter("nearest", "nearest")
  BwasW, bwasH = bunwifeaStandingimg:getDimensions()

  -- angy + carrying basket
  bunwifeAngyBasketSheet =love.graphics.newImage("sprites/bunwife_angy_basket_sheet.png")
  bunwifeAngyBasketSheet:setFilter("nearest","nearest")
  bunwifeAngybasketFrames, bwabframeW, bwabframeH = makeFrames(bunwifeAngyBasketSheet)



  -- Husbun :3
  -- normal
  husbunsheet = love.graphics.newImage("sprites/husbun_walk_sheet.png")
  husbunsheet:setFilter("nearest","nearest")
  husbunFrames, hbframeW, hbframeH = makeFrames(husbunsheet)
  -- eppy Zzz...
  husbuneppyimg = love.graphics.newImage("sprites/eepy_husbun.png")
  husbuneppyimg:setFilter ("nearest","nearest")
  husbuneppy = {x = 518, y = 414}
  --  carrying basket
  husbunbasketsheet = love.graphics.newImage("sprites/husbun_basket_sheet.png")
  husbunbasketsheet:setFilter("nearest","nearest")
  husbunbasketFrames, hbbframeW,hbbframeH = makeFrames(husbunbasketsheet)
  -- carring full basket
  husbunbasketfsheet = love.graphics.newImage("sprites/husbun_basket_full_sheet.png")
  husbunbasketfsheet: setFilter("nearest","nearest")
  husbunbasketfFrames, hbbffW, hbbffH = makeFrames(husbunbasketfsheet)


  direction = DOWN
  frame = 1
  timer = 0


end

function love.update(dt)
  -- Runs every frame. dt is the time since the last frame, in seconds.
  -- intro
  if screen == "intro" then
     introTimer = introTimer +dt
     introShown = math.floor(introTimer * 40)
  return
  end
  -- outro
    if screen == "outro" then
     outrotimer = outrotimer +dt
     outroShown = math.floor(outrotimer * 40)
  return
  end


  local speed = 250
  local moving = false
  local oldX, oldY = x, y


  if love.keyboard.isDown("left","a") then x = x - speed * dt; direction = LEFT; moving = true end
  if love.keyboard.isDown("right","d") then x = x + speed * dt; direction = RIGHT; moving = true end
  if hitswall(x,y)then x = oldX end
  if love.keyboard.isDown("up","w") then y = y - speed * dt; direction = UP; moving = true end
  if love.keyboard.isDown("down","s") then y = y + speed * dt; direction = DOWN; moving = true end
  if hitswall(x,y)then y = oldY end

  if x == oldX and y == oldY then
    moving = false
  end

  pantrynear = overlaps(
    {x = x +hit.ox, y = y + hit.oy, w = hit.w, h = hit.h},
    pantryzone
  )

  stoolnear = overlaps(
    {x = x + hit.ox, y = y + hit.oy, w = hit.w, h=hit.h},
    stoolzone
  )

  kldoornear = screen == "kitchen" and overlaps(
    {x = x + hit.ox, y = y + hit.oy, w = hit.w, h=hit.h},
    kldoorzone
  )

  lkdoornear = screen == "living" and overlaps(
    {x=x + hit.ox, y= y + hit.oy, w=hit.w, h=hit.h},
    lkdoorzone
  )

  lgdoornear = screen == "living" and overlaps(
    {x=x + hit.ox, y= y + hit.oy, w=hit.w, h=hit.h},
    lgdoorzone
  )

  gldoornear = screen == "garden" and overlaps(
    {x=x + hit.ox, y= y + hit.oy, w=hit.w, h=hit.h},
    gldoorzone
  )

  carrotnear = nil
  if screen == "garden" and player == "husbun" and carrying() and carrotinbasket < maxcarrotinbasket then
    for r, zone in pairs(carrotrows) do
      if overlaps({x=x+hit.ox, y=y+hit.oy, w=hit.w, h=hit.h}, zone) then
        for i, c in pairs(carrotfarm) do
          if c.row == r and not c.picked then
            carrotnear = i
            break
          end
        end
        if carrotnear then break end
      end
    end
  end

  husbunnear = screen == "living" and not husbunawake and overlaps(
    {x=x + hit.ox, y= y + hit.oy, w=hit.w, h=hit.h},
    husbunzone
  )

  bunwifenear = screen == "living" and player == "husbun" and not basketreturned and carrotinbasket >= maxcarrotinbasket and overlaps(
    {x=x + hit.ox, y= y + hit.oy, w=hit.w, h=hit.h},
    bunwifezone
  )

  cooknear = screen == "kitchen" and player =="bunwife" and basketfullstool and overlaps(
    {x=x + hit.ox, y= y + hit.oy, w=hit.w, h=hit.h}, cookzone
  )


  local bw, bh = basketimg:getDimensions()
  basketnear = basketplaced and basketspot.screen == screen and overlaps(
    {x=x+hit.ox, y=y+hit.oy, w=hit.w, h=hit.h},
    {x=basketspot.x - 20, y=basketspot.y -20, w=bw*2.5+40, h=bh*2.5+60}
  )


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

function drawbunwife()
    if player == "husbun" then
    if y >= bunwifestand.y then drawstandingbunwife() end
    -- nuu basket
    local sheet, frames, fw , fh = husbunsheet, husbunFrames, hbframeW, hbframeH
    if carrying()  then
      -- empty basket
      sheet, frames, fw, fh= husbunbasketsheet,husbunbasketFrames,  hbbframeW, hbbframeH
      -- got carrots :3
      if carrotinbasket >= maxcarrotinbasket then
        sheet, frames, fw, fh = husbunbasketfsheet, husbunbasketfFrames , hbbffW, hbbffH
      end
    end
    love.graphics.draw(sheet, frames[direction][frame], x, y, 0, 3, 3, fw / 2, fh / 2)
    if y < bunwifestand.y then drawstandingbunwife()end
    return end

    if basketreturned and not basketfullstool then
    love.graphics.draw(bunwifefullbasketsheet, bunwifefullbasketFrames[direction][frame],
        x, y, 0,3,3, bwfframeW/2, bwfframeH/2)

    elseif basketpickedup then
    -- she angy + carry
    love.graphics.draw(bunwifeAngyBasketSheet, bunwifeAngybasketFrames[direction][frame],
        x, y, 0, 3, 3, bwabframeW / 2, bwabframeH / 2)

    -- bunwife angy state >:(
    elseif pantryopen  and not basketfullstool then
    love.graphics.draw(bunwifeAngySheet, bunwifeAngyFrames[direction][frame],
      x, y, 0, 3, 3, bwaframeW / 2, bwaframeH / 2)
    else
    -- bunwife pakhii state <33
    love.graphics.draw(bunwifeSheet, bunwifeFrames[direction][frame],
      x, y, 0, 3, 3, bwframeW / 2, bwframeH / 2)
    end
end

  function drawhusbun()
    drawstandingbunwife()
    love.graphics.draw(husbunbasketsheet, husbunbasketFrames[direction][frame],
  x,y,0,3,3,hbbframeW/2, hbbframeH/2
  )end

   function drawstandingbunwife()
    if screen == "living" then
      love.graphics.draw(bunwifeaStandingimg,
      bunwifestand.x, bunwifestand.y, 0, 3, 3, BwasW / 2, bwasH /2)
   end
  end

  function carrying()
  return basketpickedup or (basketgiven and not basketplaced)
end


function drawplacedbasket()
  if basketplaced and basketspot.screen == screen then
    love.graphics.draw(basketimg, basketspot.x ,basketspot.y, 0, 2.5, 2.5)
  end
end

function drawcarrots()
  for i,c in pairs(carrotfarm) do
    if not c.picked then
      local img = carrotimg
      if c.rotten then img = rcarrotimg end
      local cw, ch =img:getDimensions()
      love.graphics.draw(img,c.x, c.y, 0, 2.5, 2.5, cw/2, ch)
    end
  end
end

function hint()
  if screen == "kitchen" then
    if pantrynear and not pantryopen then return "OPEN" ,"E" end
    if pantryopen and stoolnear and not basketpickedup and not basketgiven
    and not basketplaced and not basketreturned then return "TAKE","E" end
    if kldoornear then return "DOOR","E" end
    if basketreturned and stoolnear and not  basketfullstool then return "PLACE","E" end
    if cooknear then return "COOK" ,"E" end
  elseif screen == 'living' then
    if husbunnear and basketpickedup then return "AWAKE", "E" end
    if lkdoornear then return "DOOR", "E"end
    if lgdoornear then return "DOOR", "E"end
    if bunwifenear then return "GIVE", "E" end
  elseif screen == "garden" then
    if carrotnear then return "PICK", "E"end
    if gldoornear then return "DOOR", "E" end
  end

  -- if carrying() then return "PUT DOWN", "Q" end
  -- if basketnear and not carrying() then return "TAKE", "E" end
  return nil
end

function drawhint(label , key)
  local text = "["..key.."] " .. label
  local w = font:getWidth(text) + 16
  local location = 400 - w / 2

  love.graphics.setColor(0, 0, 0, 0.75)
  love.graphics.rectangle('fill', location, 562, w, 32)
  love.graphics.setColor(1,1,1)
  love.graphics.print(text, location +8, 570)
end

function drawcounter()
  local text = carrotinbasket .. "/" .. maxcarrotinbasket
  local iw, ih = carroticon:getDimensions()
  local s = 2.5
  local w = iw*s + font:getWidth(text) + 28

  love.graphics.setColor(0,0,0,0.75)
  love.graphics.rectangle("fill",10,10,w,32)
  love.graphics.setColor(1,1,1)
  love.graphics.draw(carroticon, 18, 26 -ih*s/2, 0, s,s)
  love.graphics.print(text, 18 + iw*s + 8, 18)
end

function goal()
  if not pantryopen then return "Check the pantry" end
  if not basketpickedup and not basketgiven and not basketreturned then return "Take the basket" end
  if screen == "kitchen" and basketpickedup then return "Find Husbun" end
  if (screen == "living" or screen == "garden") and basketpickedup then return "WAKE HUSBUN UP >:(" end
  if basketgiven and carrotinbasket < maxcarrotinbasket and (screen== "living" or screen == "kitchen") then return "Go to the garden" end
  if basketgiven and carrotinbasket < maxcarrotinbasket and screen== "garden" then return "Pick 10 carrots" end
  if basketgiven and carrotinbasket >= maxcarrotinbasket then return "Return the basket" end
  if basketreturned and not basketfullstool then return "Put basket on stool" end
  if basketfullstool then return "Cook!" end
  return nil
end

function  drawgoal()
  local text = goal()
  if text then
    local w = font:getWidth(text) + 24
    local gx = 800 - w- 10
    love.graphics.setColor(0,0,0,0.75)
    love.graphics.rectangle("fill", gx, 10, w, 32)
    love.graphics.setColor(1,1,1)
    love.graphics.print(text, gx + 12, 18)
  end
end


function love.draw()
  love.graphics.setColor(1,1,1)
-- intro
  if screen == "intro" then
    love.graphics.printf(string.sub(introlines[introindex], 1, introShown),100,250,600, "center")

    -- kitchen
    elseif screen == "kitchen" then
      love.graphics.draw(kitchenbackground, 0, 0, 0, 2.5, 2.5) -- for that undertale vibe

    -- pantry state
    if pantryopen then
      love.graphics.draw(pantryopenimg, 40, 0, 0, 2.5, 2.5)
    elseif pantrynear  then
      -- love.graphics.draw(pantrynearimg, 40, 0, 0, 2.5, 2.5)
    end

    -- basket on the lonely stool
    if not basketpickedup and not basketgiven and not basketplaced and not basketreturned then
      love.graphics.draw(basketimg, basketstool.x, basketstool.y, 0, 2.5, 2.5)
    end

    -- full basket on stool
    if basketfullstool then love.graphics.draw(basketfullimg, basketstool.x, basketstool.y , 0, 2.5, 2.5) end
    drawplacedbasket()
    drawbunwife()


    -- living room
    elseif screen == "living" then
      love.graphics.draw(livingbackground, 0, 0, 0, 2.5, 2.5)
      if not husbunawake then
      love.graphics.draw(husbuneppyimg, husbuneppy.x, husbuneppy.y, 0 , 3 ,3) end

      if husbunspot then
      love.graphics.draw(husbunsheet, husbunFrames[husbunspot.direction][1],
          husbunspot.x, husbunspot.y, 0,3,3, hbframeW /2, hbframeH/2) end

      drawplacedbasket()
      drawbunwife()


  -- garden
  elseif screen == "garden" then
    love.graphics.draw(gardenbackground,  0, 0, 0, 2.5, 2.5)
    drawcarrots()
    drawplacedbasket()
    drawbunwife()
  end


 -- outro
  if screen == "outro" then
    love.graphics.printf(string.sub(outrolines[outroindex],1,outroShown),100, 250, 600, "center" )
  end


-- -- walls hitbox
--   if showDebug and (screen == "kitchen" or screen == "living" or screen =='garden') then
--   love.graphics.setColor(1, 0, 0, 0.4)
--   for i, wall in ipairs(walls) do
--       love.graphics.rectangle("fill", wall.x, wall.y, wall.w, wall.h)
--   end
--   love.graphics.setColor(1, 1, 1)
--   end

  -- hint and goal

  if screen == "kitchen" or screen =="living" or screen== "garden" then
    local label, key = hint()
    if label then drawhint(label, key) end
    drawgoal()
  end

  -- carrot counter
  if screen == "garden" and player == "husbun" and carrying() then drawcounter() end

  -- bunwife's hitbox
  --love.graphics.setColor(0, 1, 0, 0.5)
  --love.graphics.rectangle("fill", x + hit.ox, y + hit.oy, hit.w, hit.h)

  --love.graphics.setColor(1,1,1)
end

function love.keypressed(key)
if key == "escape" then
      love.event.quit()
  end
  -- --show walls
  -- if key == "f1" then
  --  showDebug = not showDebug
  -- end

  -- pantryopen
  if screen == "kitchen" and key == "e" and pantrynear and not pantryopen then
    pantryopen = true
    table.insert(kitchenwalls, pantrywall)
    if hitswall(x,y) then
      y = pantrywall.y + pantrywall.h - hit.oy + 1
    end
  end
  -- basket pickup
    if screen == "kitchen" and key == "e" and pantryopen and stoolnear
    and basketpickedup == false and not basketgiven and not basketplaced
    and not basketreturned  then
    basketpickedup = true
  end
  -- intro skip and close
if screen == "intro" and key == "space" then
    if introShown < #introlines[introindex] then
      introTimer = 999
    elseif introindex < #introlines then
      introindex = introindex + 1
      introTimer = 0
      introShown = 0
    else
      screen = "kitchen"
      x, y = 730, 330
      direction = DOWN
      frame = 1
    end
  end
  -- k2l
  if screen == "kitchen" and key == "e" and kldoornear then
    screen = 'living'
    walls = livingwalls
    x, y = 120, 330
    direction = RIGHT
    frame = 1
  end
  -- l2k
    if screen == "living" and key == "e" and lkdoornear then
    screen = "kitchen"
    walls = kitchenwalls
    x,y = 730,330
    direction = LEFT
    frame = 1
  end

-- l2g
  if screen == "living" and key == "e" and lgdoornear then
    screen = "garden"
    walls = gardenwalls
    x, y = 414, 232
    direction = DOWN
    frame =1

  end

  -- g2l
  if screen == "garden" and key == "e" and gldoornear then
    screen = "living"
    walls = livingwalls
    x, y = 432, 160
    direction = DOWN
    frame =1
  end

  -- wake husbun & give basket
   if screen == "living" and key == "e" and husbunnear and basketpickedup then
  husbunawake = true
  basketpickedup = false
  basketgiven = true
  for i ,w in ipairs(eepyBunwalls) do
    for j = #livingwalls, 1, -1 do
      if livingwalls[j] == w then table.remove(livingwalls, j) end
    end
  end
  table.insert(livingwalls, bunwifestandhitbox)
  player = "husbun"
    x, y = husbunstand.x, husbunstand.y
    direction= husbunDIRECTION
    frame=1
    while hitswall(x,y) and y < 540  do y = y +1 end
  end

  -- giveing  bunwife the basket after collecting carrots :3
    if screen == "living" and key == "e" and bunwifenear then
    husbunspot = {x=x, y=y, direction = DOWN}
    basketreturned = true
    basketgiven = false
    basketpickedup = false
    -- she can walk again!!
    for j = #livingwalls, 1,-1 do
      if livingwalls[j] == bunwifestandhitbox then table.remove(livingwalls, j) end
    end
    table.insert(livingwalls, {x =x-48, y=y-39, w=48, h=87})
    player = "bunwife"
    x,y = bunwifestand.x , bunwifestand.y
    direction = DOWN
    frame=1
    while hitswall(x,y) and y<540 do y = y+1
    end
  end

  -- pick up  a carrot
  if key == "e" and carrotnear then
    carrotfarm[carrotnear].picked = true
    carrotinbasket = carrotinbasket+1
    carrotnear = nil
  end
  -- placing the full basket on the stool
  if screen == "kitchen" and key == "e" and  basketreturned and stoolnear and not basketfullstool then basketfullstool = true end


  --cook
  if screen == "kitchen" and key == "e" and cooknear then
    screen = "outro"
    outroindex = 1
    outroShown = 0
    outrotimer = 0
  end

  -- outro skip
  if screen == "outro" and key == "space" then
    if outroShown < #outrolines[outroindex] then
      outrotimer = 999
    elseif outroindex < #outrolines then
      outroindex = outroindex + 1
      outrotimer = 0
      outroShown = 0
    end
  end


--     -- put down basket
--   if key == "q" and carrying() then
--     local bw, bh = basketimg:getDimensions()
--     basketspot = {x= x-bw*1.25, y=y+40- bh*2.5, screen = screen}
--     basketplaced = true
--     basketpickedup= false
--   end

--   -- pick up placed basket
--   if key == "e" and basketnear and not carrying() then
--     basketplaced = false
--     basketpickedup = true
--   end
end
