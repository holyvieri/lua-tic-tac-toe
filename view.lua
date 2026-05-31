local view = {}

local crossSprite = nil
local naughtSprite = nil

function view.loadAssets()
    crossSprite = love.graphics.newImage("sprites/cross.png")
    naughtSprite = love.graphics.newImage("sprites/naught.png")
end

function view.drawGame(grid)
    local width = love.graphics.getWidth()
    local height = love.graphics.getHeight()
    local cellW = width / 3
    local cellH = height / 3

    -- Fundo branco
    love.graphics.clear(1, 1, 1)

    -- Desenha as linhas da grade em preto
    love.graphics.setColor(0, 0, 0)
    for i = 1, 2 do
        love.graphics.rectangle("fill", i * cellW - 5, 0, 10, height)
        love.graphics.rectangle("fill", 0, i * cellH - 5, width, 10)
    end
    love.graphics.setColor(1, 1, 1) -- Reseta cor global

    -- Varre a matriz 3x3 desenhando os sprites onde precisa
    for r = 1, 3 do
        for c = 1, 3 do
            local symbol = grid[r][c]
            local drawX = (c - 1) * cellW + (cellW - crossSprite:getWidth()) / 2
            local drawY = (r - 1) * cellH + (cellH - crossSprite:getHeight()) / 2

            if symbol == 'X' then
                love.graphics.draw(crossSprite, drawX, drawY)
            elseif symbol == 'O' then
                love.graphics.draw(naughtSprite, drawX, drawY)
            end
        end
    end
end

return view