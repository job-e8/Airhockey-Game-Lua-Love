local Rink = {}

function Rink.load()

    Rink.background = love.graphics.newImage("assets/airhockeyfix.png")
    Rink.goalSprite = love.graphics.newImage("assets/airhockeygoal.png")

    love.window.setMode(0, 0, { fullscreen = true })

    Rink.windowWidth = love.graphics.getWidth()
    Rink.windowHeight = love.graphics.getHeight()

    local bgWidth = Rink.background:getWidth()
    local bgHeight = Rink.background:getHeight()

    local scaleX = Rink.windowWidth / bgWidth
    local scaleY = Rink.windowHeight / bgHeight

    Rink.scale = math.min(scaleX, scaleY)

    Rink.width = bgWidth * Rink.scale
    Rink.height = bgHeight * Rink.scale

    Rink.x = (Rink.windowWidth - Rink.width) / 2
    Rink.y = (Rink.windowHeight - Rink.height) / 2

    Rink.playfield = {
        x = Rink.x,
        y = Rink.y,
        width = Rink.width,
        height = Rink.height
    }

    local playerBorder = 130 * Rink.scale

    Rink.playerArea = {
        x = Rink.x + playerBorder,
        y = Rink.y + playerBorder,
        width = Rink.width - playerBorder * 2,
        height = Rink.height - playerBorder * 2
    }

    Rink.goalWidth = Rink.goalSprite:getWidth() * Rink.scale
    Rink.goalHeight = Rink.goalSprite:getHeight() * Rink.scale

    local goalY = Rink.playfield.y + Rink.playfield.height / 2 - Rink.goalHeight / 2

    Rink.leftGoal = {
        x = Rink.playfield.x,
        y = goalY
    }

    Rink.rightGoal = {
        x = Rink.playfield.x + Rink.playfield.width - Rink.goalWidth,
        y = goalY
    }
end

function Rink.draw()

    love.graphics.draw(Rink.background, Rink.x, Rink.y, 0, Rink.scale, Rink.scale)

    love.graphics.draw(
        Rink.goalSprite,
        Rink.leftGoal.x,
        Rink.leftGoal.y,
        0,
        Rink.scale,
        Rink.scale
    )

    love.graphics.draw(
        Rink.goalSprite,
        Rink.rightGoal.x + Rink.goalWidth,
        Rink.rightGoal.y,
        0,
        -Rink.scale,
        Rink.scale
    )
end

return Rink
