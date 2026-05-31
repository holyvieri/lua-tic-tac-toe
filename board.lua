local board = {}

-- uma função armazenada dentro da tabela
function board.newGrid()
    local grid = {}
    -- Um loop dentro de outro para criar linhas e colunas
    for row = 1, 3 do
        grid[row] = {}
        for col = 1, 3 do
            grid[row][col] = ' ' -- Começa com espaço em branco (vazio)
        end
    end
    return grid
end


function board.getEmptyCells(grid)
    local emptyCells = {}
    for row = 1, 3 do
        for col = 1, 3 do
            if grid[row][col] == ' ' then
                -- table.insert empurrando a coordenada pra lista
                table.insert(emptyCells, {r = row, c = col})
            end
        end
    end
    return emptyCells
end

function board.checkWin(grid, symbol)
    -- Checa linhas e colunas
    for i = 1, 3 do
        if (grid[i][1] == symbol and grid[i][2] == symbol and grid[i][3] == symbol) or
           (grid[1][i] == symbol and grid[2][i] == symbol and grid[3][i] == symbol) then
            return true
        end
    end
    -- Checa as duas diagonais
    if (grid[1][1] == symbol and grid[2][2] == symbol and grid[3][3] == symbol) or
       (grid[1][3] == symbol and grid[2][2] == symbol and grid[3][1] == symbol) then
        return true
    end
    return false
end

-- um módulo no Lua sempre precisa retornar a si mesmo no final
return board