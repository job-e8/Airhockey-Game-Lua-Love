local Rink = require("rink")
local Font = require("font")
local Player = require("player")

local Goal = {}

Goal.score = {0, 0}
Goal.maxScore = 5

Goal.matchEnded = false
Goal.winner = nil
Goal.winTimer = 0
Goal.winDuration = 5

Goal.countdownActive = false
Goal.countdownTimer = 0
Goal.countdownIndex = 1
Goal.fadeAlpha = 1

function Goal.load()
    Goal.countSprites = {
        love.graphics.newImage("assets/Race3.png"),
        love.graphics.newImage("assets/Race2.png"),
        love.graphics.newImage("assets/Race1.png"),
        love.graphics.newImage("assets/Racego.png")
    }

    Goal.playerOneWin = love.graphics.newImage("assets/playeronevictory.png")
    Goal.playerTwoWin = love.graphics.newImage("assets/playertwovictory.png")
end

function Goal.startCountdown()
    Goal.countdownActive = true
    Goal.countdownTimer = 0
    Goal.countdownIndex = 1
    Goal.fadeAlpha = 1
end

function Goal.startWin(playerNumber)
    Goal.matchEnded = true
    Goal.winner = playerNumber
    Goal.winTimer = 0
end

function Goal.check(puck)
    if Goal.countdownActive or Goal.matchEnded then return end

    local pf = Rink.playfield

    if puck.x < pf.x - puck.radius then
        Goal.score[2] = Goal.score[2] + 1
        Goal.resetPuck(puck)
    end

    if puck.x > pf.x + pf.width + puck.radius then
        Goal.score[1] = Goal.score[1] + 1
        Goal.resetPuck(puck)
    end

    if Goal.score[1] >= Goal.maxScore then
        Goal.startWin(1)
    elseif Goal.score[2] >= Goal.maxScore then
        Goal.startWin(2)
    end
end

function Goal.update(dt, puck, players)
    if Goal.matchEnded then
        Goal.winTimer = Goal.winTimer + dt

        if Goal.winTimer >= Goal.winDuration then
            Goal.matchEnded = false
            Goal.score = {0,0}
            returnToMenu()
        end

        return
    end

    if Goal.countdownActive then
        Goal.countdownTimer = Goal.countdownTimer + dt

        if Goal.countdownTimer >= 1 then
            Goal.countdownTimer = 0
            Goal.countdownIndex = Goal.countdownIndex + 1

            if Goal.countdownIndex == 4 then
                Goal.resetRound(puck, players)
            end

            if Goal.countdownIndex > 4 then
                Goal.countdownActive = false
                Goal.countdownIndex = 1
            end
        end

        if Goal.countdownIndex == 4 then
            Goal.fadeAlpha = Goal.fadeAlpha - dt * 2
            if Goal.fadeAlpha < 0 then
                Goal.fadeAlpha = 0
            end
        end
    end
end

function Goal.resetPuck(puck)
    local pf = Rink.playfield
    puck.x = pf.x + pf.width / 2
    puck.y = pf.y + pf.height / 2
    puck.vx = 0
    puck.vy = 0
end

function Goal.resetRound(puck, players)
    Goal.resetPuck(puck)
    Player.reset(players[1], 0.25)
    Player.reset(players[2], 0.75)
end

function Goal.draw()
    if Goal.matchEnded then
        local sprite = Goal.winner == 1 and Goal.playerOneWin or Goal.playerTwoWin

        local centerX = Rink.playfield.x + Rink.playfield.width / 2
        local centerY = Rink.playfield.y + Rink.playfield.height / 2

        local t = Goal.winTimer
        local scale = 3 + math.sin(t * 6) * 0.05
        local alpha = math.min(1, t * 2)

        love.graphics.setColor(1,1,1,alpha)

        love.graphics.draw(
            sprite,
            centerX,
            centerY,
            0,
            scale,
            scale,
            sprite:getWidth()/2,
            sprite:getHeight()/2
        )

        love.graphics.setColor(1,1,1,1)
        return
    end

    local scale = 0.6

    local leftText  = "Red  "  .. string.format("%02d", Goal.score[1])
    local rightText = "Blue  " .. string.format("%02d", Goal.score[2])

    local leftCenterX  = Rink.playfield.x + Rink.playfield.width / 4
    local rightCenterX = Rink.playfield.x + Rink.playfield.width * 3 / 4
    local y = Rink.y - 55

    local leftWidth  = Font.getWidth(leftText, scale)
    local rightWidth = Font.getWidth(rightText, scale)

    Font.draw(leftText,  leftCenterX - leftWidth / 2, y, scale)
    Font.draw(rightText, rightCenterX - rightWidth / 2, y, scale)

    if Goal.countdownActive then
        local sprite = Goal.countSprites[Goal.countdownIndex]

        local centerX = Rink.playfield.x + Rink.playfield.width / 2
        local centerY = Rink.playfield.y + Rink.playfield.height / 2 - 50

        local popScale = 1 + (1 - Goal.countdownTimer) * 0.5

        love.graphics.setColor(1,1,1,Goal.fadeAlpha)

        love.graphics.draw(
            sprite,
            centerX,
            centerY,
            0,
            popScale,
            popScale,
            sprite:getWidth()/2,
            sprite:getHeight()/2
        )

        love.graphics.setColor(1,1,1,1)
    end
end

return Goal
