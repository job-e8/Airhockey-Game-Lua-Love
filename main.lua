local Rink = require("rink")
local Player = require("player")
local Puck = require("puck")
local Goal = require("goal")
local Font = require("font")

local titleImage
local gameState = "menu"
local buttons = {}

function love.load()
    love.graphics.setDefaultFilter("nearest", "nearest")

    Rink.load()
    Font.load()
    Goal.load()

    titleImage = love.graphics.newImage("assets/Titlescreen.png")

    players = {
        Player.new("assets/pusherplayer1fix.png", "w","s","a","d", 0.25),
        Player.new("assets/pusherplayer2fix.png", "up","down","left","right", 0.75)
    }

    puck = Puck.new("assets/puckfix.png")

    createMenuButtons()
end

function createMenuButtons()
    local centerX = love.graphics.getWidth() / 2

    buttons = {
        {
            text = "Singleplayer",
            x = centerX - 1100 / 2,
            y = 550,
            width = 1100,
            height = 200,
            action = function()
                startGame()
            end
        },
        {
            text = "Multiplayer",
            x = centerX - 1100 / 2,
            y = 805,
            width = 1100,
            height = 200,
            action = function()
                love.event.quit()
            end
        },
        {
            text = "Exit",
            x = 1650,
            y = 20,
            width = 250,
            height = 250,
            action = function()
                love.event.quit()
            end
        },
        {
            text = "Settings",
            x = 30,
            y = 30,
            width = 200,
            height = 200,
            action = function()
                love.event.quit()
            end
        }
    }
end

function startGame()
    gameState = "playing"

    Goal.score = {0,0}
    Goal.matchEnded = false
    Goal.winner = nil

    Goal.startCountdown()
end

function returnToMenu()
    gameState = "menu"
end

function love.update(dt)
    if gameState == "menu" then
        return
    end

    Goal.update(dt, puck, players)

    if Goal.matchEnded or Goal.countdownActive then
        return
    end

    for i, player in ipairs(players) do
        Player.update(player, dt, i)
    end

    Puck.update(puck, dt, players)
    Goal.check(puck)
end

function love.draw()
    if gameState == "menu" then
        drawMenu()
        return
    end

    Rink.draw()

    for _, player in ipairs(players) do
        Player.draw(player)
    end

    Puck.draw(puck)
    Goal.draw()
end

function drawMenu()
    love.graphics.draw(titleImage, 0, 0)

    local mx, my = love.mouse.getPosition()

    for _, button in ipairs(buttons) do
        local hovered =
            mx > button.x and
            mx < button.x + button.width and
            my > button.y and
            my < button.y + button.height

        if hovered then
            love.graphics.setColor(1,1,1,0.12)
            love.graphics.rectangle("fill", button.x, button.y, button.width, button.height)
        end

        love.graphics.setColor(1,1,1)
    end
end

function love.mousepressed(x, y, button)
    if gameState ~= "menu" then return end
    if button ~= 1 then return end

    for _, btn in ipairs(buttons) do
        if x > btn.x and x < btn.x + btn.width and
           y > btn.y and y < btn.y + btn.height then
            btn.action()
        end
    end
end
