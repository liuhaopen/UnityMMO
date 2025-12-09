--前3位是模块号，后四位为该模块的递增错误码
local ConfigErrorCode = {
	[0] = [[Sem erro]],
	[1] = [[Erro desconhecido]],
	[2000001] = [[A tarefa não pode ser concluída pelo cliente]],
	[2000002] = [[O jogador não tem esta tarefa]],
	[2000003] = [[Configuração de tarefa não encontrada]],
}

return ConfigErrorCode