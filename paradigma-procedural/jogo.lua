dofile("tabuleiro.lua")
dofile("regras.lua")

-- o escopo global funciona como um "quadro negro público" que fica visível para o programa inteiro
board = {
    "1","2","3",
    "4","5","6",
    "7","8","9"
}

player = "X"

function mostrarDisponiveis()
    --for variavel = inicio, fim, [passo] do. O passo padrão é somar 1 a cada repetição
    for i = 1, 9 do
        --operador ~= significa "diferente de"
        if board[i] ~= "X" and board[i] ~= "O" then
            --O operador .. (dois pontos seguidos) é o operador de concatenação (juntar textos)
            io.write(board[i] .. " ")
            --Todo bloco de controle (if, for, while) deve ser fechado com a palavra "end" no final do bloco
        end
    end
    print("\n")
end

function iniciarJogo()

    local i = 1
    while i <= 9 do

        mostrar()

        if player == "X" then
            print("Player 1 (X) escolha uma posicao (1-9):")
        else
            print("Player 2 (O) escolha uma posicao (1-9):")
        end

        move = tonumber(io.read())

        if move == nil then
            print("Caractere invalido!")
            print("Escolha uma posicao entre 1-9")
            -- Não avança o 'i', repete a rodada

        elseif move < 1 or move > 9 then
            print("Posicao invalida!")
            mostrarDisponiveis()
            -- Não avança o 'i', repete a rodada

        elseif board[move] == "X" or board[move] == "O" then
            print("Essa posicao ja foi usada!")
            print("Voce pode escolher agora:")
            mostrarDisponiveis()
            -- Não avança o 'i', repete a rodada

        else
            board[move] = player
            
            -- Só avança para a próxima rodada se a jogada for válida!
            i = i + 1
            
            if ganhou() then
                mostrar()
                if player == "X" then
                    print("Player 1 (X) ganhou!")
                else
                    print("Player 2 (O) ganhou!")
                end
                -- a palavra reservada return interrompe a execução de uma função imediatamente
                return
            end

            if player == "X" then
                player = "O"
            else
                player = "X"
            end
        end
    end

    print("Deu velha!")
end