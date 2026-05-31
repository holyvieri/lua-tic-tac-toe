-- Tabela da classe no escopo global 
JogoDaVelha = {}
JogoDaVelha.__index = JogoDaVelha

-- executamos os outros arquivos para eles injetarem seus métodos
dofile("tabuleiro.lua")
dofile("regras.lua")

-- Construtor que cria e inicializa o objeto (instância) do jogo
function JogoDaVelha:new()
    local obj = {
        board = {"1", "2", "3", "4", "5", "6", "7", "8", "9"},
        player = "X",
        turn = 1
    }
    setmetatable(obj, self)
    return obj
end

-- Método principal que controla o andamento das rodadas
function JogoDaVelha:iniciarJogo()
    while self.turn <= 9 do
        self:mostrar() -- injetado pelo arquivo 'tabuleiro'

        print("Player (" .. self.player .. ") escolha uma posicao (1-9):")
        local move = tonumber(io.read())

        if move == nil then
            print("Caractere invalido! Escolha uma posicao entre 1-9.")
        elseif move < 1 or move > 9 then
            print("Posicao invalida!")
            self:mostrarDisponiveis() -- injetado pelo 'tabuleiro'
        elseif self.board[move] == "X" or self.board[move] == "O" then
            print("Essa posicao ja foi usada! Voce pode escolher agora:")
            self:mostrarDisponiveis()
        else
            -- Registra a jogada no tabuleiro do objeto atual
            self.board[move] = self.player
            self.turn = self.turn + 1
            
            -- método injetado pelo arquivo 'regras'
            if self:ganhou() then
                self:mostrar()
                print("Player (" .. self.player .. ") ganhou!")
                return
            end

            -- Alterna o jogador atual do objeto
            if self.player == "X" then
                self.player = "O"
            else
                self.player = "X"
            end
        end
    end

    self:mostrar()
    print("Deu velha!")
end