local Rink = require("rink")

local Puck = {}

function Puck.new(image)

    local sprite = love.graphics.newImage(image)
    local scale = 0.4

    return {
        sprite = sprite,
        scale = scale,
        baseScale = scale,
        radius = (sprite:getWidth() * scale) / 2 - 6,
        x = Rink.playfield.x + Rink.playfield.width / 2,
        y = Rink.playfield.y + Rink.playfield.height / 2,
        vx = 0,
        vy = 0,
        friction = 0.995,
        hitTimer = 0,
        rotation = 0
    }
end

function Puck.update(puck, dt, players)

    puck.rotation = puck.rotation + (puck.vx + puck.vy) * 0.0001

    if puck.hitTimer > 0 then
        puck.hitTimer = puck.hitTimer - dt
    end

    puck.x = puck.x + puck.vx * dt
    puck.y = puck.y + puck.vy * dt

    puck.vx = puck.vx * puck.friction
    puck.vy = puck.vy * puck.friction

    for _, player in ipairs(players) do

        local dx = puck.x - player.x
        local dy = puck.y - player.y
        local dist = math.sqrt(dx*dx + dy*dy)

        if dist < puck.radius + player.radius then

            local nx = dx / dist
            local ny = dy / dist

            puck.x = player.x + nx * (puck.radius + player.radius)
            puck.y = player.y + ny * (puck.radius + player.radius)

            local rvx = puck.vx - player.vx
            local rvy = puck.vy - player.vy
            local dot = rvx * nx + rvy * ny

            if dot < 0 then
                local bounce = 0.7
                puck.vx = puck.vx - (1 + bounce) * dot * nx
                puck.vy = puck.vy - (1 + bounce) * dot * ny
            end

            puck.hitTimer = 0.08
        end
    end

    local pf = Rink.playfield
    local goalTop = pf.y + pf.height/2 - Rink.goalHeight/2
    local goalBottom = pf.y + pf.height/2 + Rink.goalHeight/2

    if puck.x - puck.radius <= pf.x then
        if puck.y < goalTop or puck.y > goalBottom then
            puck.x = pf.x + puck.radius
            puck.vx = math.abs(puck.vx)
            puck.hitTimer = 0.08
        end
    end

    if puck.x + puck.radius >= pf.x + pf.width then
        if puck.y < goalTop or puck.y > goalBottom then
            puck.x = pf.x + pf.width - puck.radius
            puck.vx = -math.abs(puck.vx)
            puck.hitTimer = 0.08
        end
    end

    if puck.y - puck.radius <= pf.y then
        puck.y = pf.y + puck.radius
        puck.vy = math.abs(puck.vy)
        puck.hitTimer = 0.08
    end

    if puck.y + puck.radius >= pf.y + pf.height then
        puck.y = pf.y + pf.height - puck.radius
        puck.vy = -math.abs(puck.vy)
        puck.hitTimer = 0.08
    end
end

function Puck.draw(puck)

    local scaleMultiplier = 1

    if puck.hitTimer > 0 then
        scaleMultiplier = 1.25
    end

    love.graphics.draw(
        puck.sprite,
        puck.x,
        puck.y,
        puck.rotation,
        puck.baseScale * scaleMultiplier,
        puck.baseScale * scaleMultiplier,
        puck.sprite:getWidth()/2,
        puck.sprite:getHeight()/2
    )
end

return Puck
