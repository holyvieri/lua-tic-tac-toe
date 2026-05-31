dofile("jogo.lua")
-- Executa o construtor da classe, gerando um objeto de jogo limpo na memória
local meuJogo = JogoDaVelha:new()
-- Executa o loop do jogo baseado nas configurações do objeto criado 
meuJogo:iniciarJogo()