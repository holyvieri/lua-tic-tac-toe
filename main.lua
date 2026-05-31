local boardMod = require("board")
local viewMod = require("view")
local aiMod = require("ai")

local grid -- Vai guardar o nosso tabuleiro
local currentPlayer = 'O' -- O humano começa ('O')
local gameOver = false

function love.load()
    viewMod.loadAssets()
    grid = boardMod.newGrid() -- Pede pro board.lua criar um tabuleiro fresco
end

-- Identifica onde o mouse clicou e transforma em coluna (c) e linha (r)
local function getCellFromClick(x, y)
    local cellW = love.graphics.getWidth() / 3
    local cellH = love.graphics.getHeight() / 3
    return math.floor(y / cellH) + 1, math.floor(x / cellW) + 1
end

function love.mousepressed(x, y, button)
    -- Só funciona se for botão esquerdo, jogo não acabou e for turno do Humano
    if button == 1 and not gameOver and currentPlayer == 'O' then
        local r, c = getCellFromClick(x, y)

        -- Se a célula estiver vazia, o humano faz a jogada
        if grid[r][c] == ' ' then
            grid[r][c] = 'O'
            
            if boardMod.checkWin(grid, 'O') or #boardMod.getEmptyCells(grid) == 0 then
                gameOver = true
            else
                currentPlayer = 'X' -- Passa a vez pra IA
            end
        end
    end
end

function love.update(dt)
    -- Se for o turno da IA e o jogo estiver rolando
    if currentPlayer == 'X' and not gameOver then
        -- A IA pensa e retorna a coordenada perfeita
        local bestMove = aiMod.getBestMove(grid)
        
        if bestMove then
            grid[bestMove.r][bestMove.c] = 'X'
        end

        -- Checa se a IA ganhou com essa jogada ou se empatou
        if boardMod.checkWin(grid, 'X') or #boardMod.getEmptyCells(grid) == 0 then
            gameOver = true
        else
            currentPlayer = 'O' -- Passa a vez pro Humano
        end
    end
end

function love.draw()
    viewMod.drawGame(grid) -- Manda o módulo 'view' pintar a tela usando o nosso grid
    
    if gameOver then
        love.graphics.setColor(1, 0, 0)
        love.graphics.print("FIM DE JOGO!", 10, 10, 0, 3, 3)
        love.graphics.setColor(1, 1, 1)
    end
end