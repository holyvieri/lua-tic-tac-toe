function JogoDaVelha:ganhou()
    -- Cria um atalho local 'b' apontando para o tabuleiro do objeto atual
    local b = self.board

    if b[1] == b[2] and b[2] == b[3] then return true end
    if b[4] == b[5] and b[5] == b[6] then return true end
    if b[7] == b[8] and b[8] == b[9] then return true end

    if b[1] == b[4] and b[4] == b[7] then return true end
    if b[2] == b[5] and b[5] == b[8] then return true end
    if b[3] == b[6] and b[6] == b[9] then return true end

    if b[1] == b[5] and b[5] == b[9] then return true end
    if b[3] == b[5] and b[5] == b[7] then return true end

    return false
end