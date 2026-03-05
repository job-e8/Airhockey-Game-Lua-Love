local Rink = require("rink")

local Player = {}

function Player.new(image, up, down, left, right, xPercent)

    local sprite = love.graphics.newImage(image)
    local scale = 0.5

    return {
        sprite = sprite,
        scale = scale,
        radius = 28 * scale,
        x = Rink.playfield.x + Rink.playfield.width * xPercent,
        y = Rink.playfield.y + Rink.playfield.height / 2,
        vx = 0,
        vy = 0,
        speed = 16000,
        friction = 0.92,
        up = up,
        down = down,
        left = left,
        right = right
    }
end

function Player.update(player, dt, index)

    local ax, ay = 0, 0

    if love.keyboard.isDown(player.up) then ay = ay - player.speed end
    if love.keyboard.isDown(player.down) then ay = ay + player.speed end
    if love.keyboard.isDown(player.left) then ax = ax - player.speed end
    if love.keyboard.isDown(player.right) then ax = ax + player.speed end

    player.vx = (player.vx + ax * dt) * player.friction
    player.vy = (player.vy + ay * dt) * player.friction

    player.x = player.x + player.vx * dt
    player.y = player.y + player.vy * dt

    local centerX = Rink.playfield.x + Rink.playfield.width / 2
    local gap = 145 * Rink.scale
    local area = Rink.playerArea

    if index == 1 then
        player.x = math.max(area.x + player.radius,
            math.min(centerX - gap/2 - player.radius, player.x))
    else
        player.x = math.max(centerX + gap/2 + player.radius,
            math.min(area.x + area.width - player.radius, player.x))
    end

    player.y = math.max(area.y + player.radius,
        math.min(area.y + area.height - player.radius, player.y))
end

function Player.draw(player)
    love.graphics.draw(
        player.sprite,
        player.x,
        player.y,
        0,
        player.scale,
        player.scale,
        player.sprite:getWidth()/2,
        player.sprite:getHeight()/2
    )
end

function Player.reset(player, xPercent)

    player.x = Rink.playfield.x + Rink.playfield.width * xPercent
    player.y = Rink.playfield.y + Rink.playfield.height / 2

    player.vx = 0
    player.vy = 0
end

return Player
