local ai = {}
local boardLogic = require("board") -- puxa as regras do tabuleiro para a IA usar

-- Função recursiva do Minimax
-- 'depth' (profundidade) diz quantos turnos no futuro a IA está olhando
-- 'isMaximizing' é um booleano: true = turno da IA ('X'), false = turno do humano ('O')
local function minimax(grid, depth, isMaximizing)
    -- 1. Casos base (Fim de jogo)
    if boardLogic.checkWin(grid, 'X') then return 10 - depth end -- IA ganha
    if boardLogic.checkWin(grid, 'O') then return depth - 10 end -- Humano ganha
    if #boardLogic.getEmptyCells(grid) == 0 then return 0 end    -- Deu velha (Empate)

    if isMaximizing then
        -- math.huge é a forma do Lua dizer "Infinito".
        -- -math.huge é o menor número possível. A IA quer aumentar isso.
        local bestScore = -math.huge
        
        -- O ipairs (Integer Pairs) serve para iterar SOBRE ARRAYS passo a passo.
        -- O "_" (underline) ignora o índice (1, 2, 3..). O "cell" guarda a coordenada atual {r=1, c=2}.
        for _, cell in ipairs(boardLogic.getEmptyCells(grid)) do
            grid[cell.r][cell.c] = 'X' -- Simula a jogada da IA
            local score = minimax(grid, depth + 1, false) -- Pula pro futuro (turno do humano)
            grid[cell.r][cell.c] = ' ' -- Desfaz a simulação para não sujar o tabuleiro!
            bestScore = math.max(bestScore, score) -- Guarda o maior ponto
        end
        return bestScore
    else
        -- Turno do Humano. O Humano quer ferrar a IA, então ele quer a menor pontuação possível.
        local bestScore = math.huge
        for _, cell in ipairs(boardLogic.getEmptyCells(grid)) do
            grid[cell.r][cell.c] = 'O' -- Simula a jogada do Humano
            local score = minimax(grid, depth + 1, true)
            grid[cell.r][cell.c] = ' ' -- Desfaz
            bestScore = math.min(bestScore, score) -- Guarda o menor ponto
        end
        return bestScore
    end
end

-- A IA usa o Minimax para escolher a jogada oficial
function ai.getBestMove(grid)
    local bestScore = -math.huge
    local move = nil

    for _, cell in ipairs(boardLogic.getEmptyCells(grid)) do
        grid[cell.r][cell.c] = 'X' -- Finge que jogou
        local score = minimax(grid, 0, false) -- Calcula as consequências
        grid[cell.r][cell.c] = ' ' -- Desfaz a simulação

        if score > bestScore then
            bestScore = score
            move = {r = cell.r, c = cell.c} -- Salva a melhor coordenada
        end
    end
    return move
end

return ai