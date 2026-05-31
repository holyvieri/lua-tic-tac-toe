-- verifica todas as combinações de vitória
function ganhou()

    if board[1] == board[2] and board[2] == board[3] then return true end
    if board[4] == board[5] and board[5] == board[6] then return true end
    if board[7] == board[8] and board[8] == board[9] then return true end

    if board[1] == board[4] and board[4] == board[7] then return true end
    if board[2] == board[5] and board[5] == board[8] then return true end
    if board[3] == board[6] and board[6] == board[9] then return true end

    if board[1] == board[5] and board[5] == board[9] then return true end
    if board[3] == board[5] and board[5] == board[7] then return true end

    return false
end