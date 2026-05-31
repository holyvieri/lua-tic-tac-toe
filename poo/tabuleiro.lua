function JogoDaVelha:mostrar()
    print("\n")
    print(self.board[1] .. " | " .. self.board[2] .. " | " .. self.board[3])
    print("---------")
    print(self.board[4] .. " | " .. self.board[5] .. " | " .. self.board[6])
    print("---------")
    print(self.board[7] .. " | " .. self.board[8] .. " | " .. self.board[9])
    print("\n")
end

function JogoDaVelha:mostrarDisponiveis()
    for i = 1, 9 do
        if self.board[i] ~= "X" and self.board[i] ~= "O" then
            io.write(self.board[i] .. " ")
        end
    end
    print("\n")
end