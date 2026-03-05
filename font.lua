local Font = {}

Font.letters = {}
Font.spacing = 6

function Font.load()

    local chars = {
        "p","l","a","y","e","r","s","c","o","d","b","u","n",
        "0","1","2","3","4","5"
    }

    for _, c in ipairs(chars) do
        Font.letters[c] = love.graphics.newImage("assets/" .. c .. ".png")
    end
end

function Font.getWidth(text, scale)

    local width = 0

    for i = 1, #text do
        local char = text:sub(i,i):lower()

        if Font.letters[char] then
            width = width + Font.letters[char]:getWidth() * scale + Font.spacing
        elseif char == " " or char == "-" then
            width = width + 20 * scale
        end
    end

    return width
end

function Font.draw(text, x, y, scale)

    local offsetX = x

    for i = 1, #text do
        local char = text:sub(i,i):lower()

        if Font.letters[char] then

            love.graphics.draw(
                Font.letters[char],
                offsetX,
                y,
                0,
                scale,
                scale
            )

            offsetX = offsetX + Font.letters[char]:getWidth() * scale + Font.spacing

        elseif char == "-" then
            love.graphics.print("-", offsetX, y)
            offsetX = offsetX + 20 * scale

        elseif char == " " then
            offsetX = offsetX + 20 * scale
        end
    end
end

return Font
