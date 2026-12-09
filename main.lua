

function love.load()
  ball = {}
  ball.img = love.graphics.newImage("sprites/ball.png")
  ball.img:setFilter("nearest", "nearest")

  sprite = { image = love.graphics.newImage("sprites/sprite.png"), quads = {}, fps = 1, time = 0 }
  sprite.image:setFilter("nearest", "nearest")
  for i = 0, 3 do
    sprite.quads[i + 1] = love.graphics.newQuad(i * 32, 0, 32, 32, sprite.image)
  end

  cursor = {}
  cursor.x,cursor.y = love.mouse.getPosition()
  cursor.rad = 10;

  -- ball = {}
  ball.x = 800
  ball.y = 300
  ball.rad = 40

  target = 0
  thr = 1

  life = 3;

  sped = 400
  points = 0;
  GameOver = 0;

end

function love.update(dt)

  sprite.time = sprite.time + dt
  sped= sped + (5000/sped) *dt;
  if sped > 1000 then
    sped = 1000
  end
  cursor.x,cursor.y = love.mouse.getPosition()
  -- ball.x = cursor.x
  -- ball.y = cursor.y
  -- cursor.x = min(cursor.x,500-10)
  if cursor.x > 500-cursor.rad then
    cursor.x = 500-cursor.rad
  end
  if cursor.x < 10+cursor.rad then
    cursor.x = 10+cursor.rad
  end
  if cursor.y < cursor.rad then
    cursor.y = cursor.rad
  end
  if cursor.y > 600-cursor.rad then
    cursor.y = 600-cursor.rad
  end


  if ball.x < ball.rad then
    ball.x = ball.rad
  end
  if ball.x < 10+ball.rad then
    ball.x = 10+ball.rad
  end
  if ball.y < ball.rad then
    ball.rad = ball.rad
  end
  if ball.y > 600-ball.rad then
    ball.y = 600-ball.rad
  end

  if thr == 1 then
    thr = 0
    target = love.math.random(ball.rad,600-ball.rad)
  end
  if thr == 0 then
    dx = 30-ball.x
    dy = target-ball.y
    stp = sped*dt
    dis = math.sqrt(dx*dx + dy+dy)
    if dis > 0 then
      if dis < stp then
        ball.x = ball.rad
        ball.y = target
      else
        ball.x = ball.x + (dx/dis)*stp
        ball.y = ball.y + (dy/dis)*stp
      end
    end


  end


  if ball.x < ball.rad then
    ball.x = ball.rad
  end
  if ball.y < ball.rad then
    ball.y = ball.rad
  end
  if ball.y > 600-ball.rad then
    ball.y = 600-ball.rad
  end
  if ball.x-ball.rad <= 10 then
    ball.x = 800;
    ball.y = 300;
    life = life - 1
  end
  if life == 0 then
    GameOver = 1
  end



end
function love.mousepressed(x, y, button, istouch, presses)
  local dx = ball.x - cursor.x
  local dy = ball.y - cursor.y
  local dist = math.sqrt(dx*dx + dy*dy)

  if button == 1 and dist < ball.rad + cursor.rad and thr == 0 then
    points = points +1;
    if math.fmod(points, 25) == 0 and points > 1 then
      if life < 3 then
        life = life +1
      end
      -- used = 1

    end
    thr = 1
    ball.x = 800;
    ball.y = 300;
  end
  if GameOver == 1 then
      local dx = cursor.x - 370
      local dy = cursor.y - 240
      local dist = math.sqrt(dx*dx + dy*dy)
      if dist < cursor.rad+30 then
        ball = {}
          ball.img = love.graphics.newImage("sprites/ball.png")
          ball.img:setFilter("nearest", "nearest")
          sprite = { image = love.graphics.newImage("sprites/sprite.png"), quads = {}, fps = 1, time = 0 }
          sprite.image:setFilter("nearest", "nearest")
          for i = 0, 3 do
            sprite.quads[i + 1] = love.graphics.newQuad(i * 32, 0, 32, 32, sprite.image)
          end

          cursor = {}
          cursor.x,cursor.y = love.mouse.getPosition()
          cursor.rad = 10;

          -- ball = {}
          ball.x = 800
          ball.y = 300
          ball.rad = 40

          target = 0
          thr = 1

          life = 3;

          sped = 400
          points = 0;
          GameOver = 0;
      end
  end

end

function love.draw()

  if GameOver == 1 then
    local dif = 50
    love.graphics.print("G",50,dif,math.rad(2),4)
    dif = dif+42
    love.graphics.print("A",50,dif,math.rad(10),4)
    dif = dif+42
    love.graphics.print("M",50,dif,0,4)
    dif = dif+42
    love.graphics.print("E",50+15,dif+75,math.rad(185),4)
    dif = dif+42
    love.graphics.print("O",50,dif,0,4)
    dif = dif+42
    love.graphics.print("V",50+40,dif+75,math.rad(180+10),4)
    dif = dif+42
    love.graphics.print("E",50,dif,0,4)
    dif = dif+42
    love.graphics.print("R",50,dif,0,4)
    dif = dif+42
    love.graphics.print("!",50+50,dif+25,math.rad(90),4)
    love.graphics.print("Press       To Restart",190,210,0,4)
    love.graphics.circle("fill",370,240,30)
    love.graphics.print("Your Score was "..points,190,270,0,4)
    love.graphics.draw(ball.img, 325, 190, 0, 3, 3)


  else
        love.graphics.print("Score "..points , 510,520,0,4)
    love.graphics.draw(sprite.image, sprite.quads[4-life], 690, 10, 0, 4, 4)

    print(points .. life)
    love.graphics.circle("fill",cursor.x,cursor.y,cursor.rad)
    love.graphics.circle("fill",ball.x,ball.y,ball.rad)

    love.graphics.rectangle("line",500,0,1,10000)
    love.graphics.setColor(1,0,0)
    love.graphics.rectangle("fill",0,0,10,10000)
    love.graphics.setColor(1,1,1)

      love.graphics.rectangle("line",799,0,1,10000)

      love.graphics.rectangle("line",0,0,10000,1)
      love.graphics.rectangle("line",0,599,10000,1)
    love.graphics.draw(ball.img, ball.x-55, ball.y-65, 0, 4, 4)
  end
end
