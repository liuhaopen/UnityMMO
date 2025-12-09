--Cat_Todo : 因为通常需要用的数据量只占很少部分,所以最好就拆分文件存放(按任务大类拆,大类里还可再按id分段拆)
--[[
id:任务id
taskType:任务类型 1主线 2支线 3日常 4公会
name:任务名
condition:触发条件
condition.type:条件类型 1等级 2已完成任务 3从npc领取 4进入某区域 5获得某道具 6打死某怪
condition.value:触发条件,根据触发类型而不同
subTasks:每个任务都由几个子任务组成
subType:具体每条子任务的类型 1对话 2打怪 3采集 4完成副本 5收集掉落物 6玩家自制道具 7护送 8探索某区域 9破坏某场景物品 10捕鱼 
who:谁,0为自己,其它为NPC类型id
flag:详见 TaskConst.DialogBtnFlag
--]]
local config = {
	[1] = {
		id = 1, taskType = 1, name = [[1. Ajudar o Garoto do Moinho a expulsar monstros]], condition = {
			{conditionType = 1, conditionValue = 1},
		}, nextTaskID = 2,
		subTasks = {
			{
				subType = 1, sceneID=1001, contentID = 3001, content = {
					{who=3001, chat=[[Minha casa foi ocupada por monstros, você pode me ajudar a expulsá-los?]], flag=1},
					{who=0, chat=[[Claro, mas o que você pode me dar em troca?]], flag=1}, 
					{who=3001, chat=[[Estou disposto a oferecer toda a minha integridade...]], flag=2},
				},
			},
			{
				subType = 2, sceneID=1001, contentID=2000, maxProgress=10
			},
			{
				subType = 1, sceneID=1001, contentID = 3001, content = {
					{who=0, chat=[[Expulsei todos os monstros, me dê minha integridade logo]], flag=1},
					{who=3001, chat=[[Vá pegar ali no chão...]], flag=3},
				},
			},
		},
	},
	[2] = {
		id = 2, taskType = 1, name = [[2. Ajudar a Mulher-Gato a expulsar monstros]], condition = {
			{conditionType = 1, conditionValue = 1},
		}, nextTaskID = 3,
		subTasks = {
			{
				subType = 1, sceneID=1001, contentID = 3002, content = {
					{who=3002, chat=[[Fui intimidada por aqueles monstros, pode me ajudar a dar uma lição neles?]], flag=1},
					{who=0, chat=[[Vendo que você é tão charmosa, tudo bem]], flag=1}, 
					{who=3002, chat=[[Gosto de você assim, direto...]], flag=2},
				},
			},
			{
				subType = 2, sceneID=1001, contentID=2002, maxProgress=20
			},
			{
				subType = 1, sceneID=1001, contentID = 3002, content = {
					{who=0, chat=[[Eu dei um jeito neles, me dê um beijo]], flag=1},
					{who=3002, chat=[[Tem certeza? Sou travesti]], flag=3},
				},
			},
		},
	},
	[3] = {
		id = 3, taskType = 1, name = [[3. Ajudar o Espadachim Errante]], condition = {
			{conditionType = 1, conditionValue = 1},
		}, nextTaskID = 4,
		subTasks = {
			{
				subType = 1, sceneID=1001, contentID = 3000, content = {
					{who=3000, chat=[[Embora eu seja um espadachim, prometi ao meu mestre não usar mais a espada?]], flag=1},
					{who=0, chat=[[Diga, quem te bateu?]], flag=1}, 
					{who=3000, chat=[[Uuu, foi o Fantasma Sem Cabeça]], flag=2},
				},
			},
			{
				subType = 2, sceneID=1001, sceneID=1001, contentID=2004, maxProgress=30
			},
			{
				subType = 1, sceneID=1001, contentID = 3000, content = {
					{who=0, chat=[[Eles não ousarão te bater mais]], flag=1},
					{who=3000, chat=[[Por favor, aceite minha reverência]], flag=3},
				},
			},
		},
	},
	[4] = {
		id = 4, taskType = 1, name = [[4. Ajudar a Bela]], condition = {
			{conditionType = 1, conditionValue = 1},
		}, nextTaskID = 5,
		subTasks = {
			{
				subType = 1, sceneID=1001, contentID = 3002, content = {
					{who=3002, chat=[[Fui intimidada por aqueles monstros, pode me ajudar a dar uma lição neles?]], flag=1},
					{who=0, chat=[[Vendo que você é tão charmosa, tudo bem]], flag=1}, 
					{who=3002, chat=[[Gosto de você assim, direto...]], flag=2},
				},
			},
			{
				subType = 2, sceneID=1001, contentID=2000, maxProgress=5
			},
			{
				subType = 1, sceneID=1001, contentID = 3002, content = {
					{who=0, chat=[[Eu dei um jeito neles, me dê um beijo]], flag=1},
					{who=3002, chat=[[Tem certeza? Sou travesti]], flag=3},
				},
			},
		},
	},
	[5] = {
		id = 5, taskType = 1, name = [[5. Ajudar o Garoto do Moinho a expulsar monstros]], condition = {
			{conditionType = 1, conditionValue = 1},
		}, nextTaskID = 6,
		subTasks = {
			{
				subType = 1, sceneID=1001, contentID = 3001, content = {
					{who=3001, chat=[[Minha casa foi ocupada por monstros, você pode me ajudar a expulsá-los?]], flag=1},
					{who=0, chat=[[Claro, mas o que você pode me dar em troca?]], flag=1}, 
					{who=3001, chat=[[Estou disposto a oferecer toda a minha integridade...]], flag=2},
				},
			},
			{
				subType = 2, sceneID=1001, contentID=2002, maxProgress=10
			},
			{
				subType = 1, sceneID=1001, contentID = 3001, content = {
					{who=0, chat=[[Expulsei todos os monstros, me dê minha integridade logo]], flag=1},
					{who=3001, chat=[[Vá pegar ali no chão...]], flag=3},
				},
			},
		},
	},
	[6] = {
		id = 6, taskType = 1, name = [[6. Ajudar o Espadachim Errante]], condition = {
			{conditionType = 1, conditionValue = 1},
		}, nextTaskID = 7,
		subTasks = {
			{
				subType = 1, sceneID=1001, contentID = 3000, content = {
					{who=3000, chat=[[Embora eu seja um espadachim, prometi ao meu mestre não usar mais a espada?]], flag=1},
					{who=0, chat=[[Diga, quem te bateu?]], flag=1}, 
					{who=3000, chat=[[Uuu, foi o Fantasma Sem Cabeça]], flag=2},
				},
			},
			{
				subType = 2, sceneID=1001, sceneID=1001, contentID=2004, maxProgress=5
			},
			{
				subType = 1, sceneID=1001, contentID = 3000, content = {
					{who=0, chat=[[Eles não ousarão te bater mais]], flag=1},
					{who=3000, chat=[[Por favor, aceite minha reverência]], flag=3},
				},
			},
		},
	},
	[7] = {
		id = 7, taskType = 1, name = [[7. Ajudar o Garoto do Moinho a expulsar monstros]], condition = {
			{conditionType = 1, conditionValue = 1},
		}, nextTaskID = 8,
		subTasks = {
			{
				subType = 1, sceneID=1001, contentID = 3001, content = {
					{who=3001, chat=[[Minha casa foi ocupada por monstros, você pode me ajudar a expulsá-los?]], flag=1},
					{who=0, chat=[[Claro, mas o que você pode me dar em troca?]], flag=1}, 
					{who=3001, chat=[[Estou disposto a oferecer toda a minha integridade...]], flag=2},
				},
			},
			{
				subType = 2, sceneID=1001, contentID=2000, maxProgress=10
			},
			{
				subType = 1, sceneID=1001, contentID = 3001, content = {
					{who=0, chat=[[Expulsei todos os monstros, me dê minha integridade logo]], flag=1},
					{who=3001, chat=[[Vá pegar ali no chão...]], flag=3},
				},
			},
		},
	},
	[8] = {
		id = 8, taskType = 1, name = [[8. Ajudar a Bela]], condition = {
			{conditionType = 1, conditionValue = 1},
		}, nextTaskID = 9,
		subTasks = {
			{
				subType = 1, sceneID=1001, contentID = 3002, content = {
					{who=3002, chat=[[Fui intimidada por aqueles monstros, pode me ajudar a dar uma lição neles?]], flag=1},
					{who=0, chat=[[Vendo que você é tão charmosa, tudo bem]], flag=1}, 
					{who=3002, chat=[[Gosto de você assim, direto...]], flag=2},
				},
			},
			{
				subType = 2, sceneID=1001, contentID=2002, maxProgress=25
			},
			{
				subType = 1, sceneID=1001, contentID = 3002, content = {
					{who=0, chat=[[Eu dei um jeito neles, me dê um beijo]], flag=1},
					{who=3002, chat=[[Tem certeza? Sou travesti]], flag=3},
				},
			},
		},
	},
	[9] = {
		id = 9, taskType = 1, name = [[9. Ajudar o Garoto do Moinho a expulsar monstros]], condition = {
			{conditionType = 1, conditionValue = 1},
		}, nextTaskID = 10,
		subTasks = {
			{
				subType = 1, sceneID=1001, contentID = 3001, content = {
					{who=3001, chat=[[Minha casa foi ocupada por monstros, você pode me ajudar a expulsá-los?]], flag=1},
					{who=0, chat=[[Claro, mas o que você pode me dar em troca?]], flag=1}, 
					{who=3001, chat=[[Estou disposto a oferecer toda a minha integridade...]], flag=2},
				},
			},
			{
				subType = 2, sceneID=1001, contentID=2000, maxProgress=10
			},
			{
				subType = 1, sceneID=1001, contentID = 3001, content = {
					{who=0, chat=[[Expulsei todos os monstros, me dê minha integridade logo]], flag=1},
					{who=3001, chat=[[Vá pegar ali no chão...]], flag=3},
				},
			},
		},
	},
	[10] = {
		id = 10, taskType = 1, name = [[10. Ajudar a Mulher-Gato a expulsar monstros]], condition = {
			{conditionType = 1, conditionValue = 1},
		}, nextTaskID = 11,
		subTasks = {
			{
				subType = 1, sceneID=1001, contentID = 3002, content = {
					{who=3002, chat=[[Fui intimidada por aqueles monstros, pode me ajudar a dar uma lição neles?]], flag=1},
					{who=0, chat=[[Vendo que você é tão charmosa, tudo bem]], flag=1}, 
					{who=3002, chat=[[Gosto de você assim, direto...]], flag=2},
				},
			},
			{
				subType = 2, sceneID=1001, contentID=2004, maxProgress=20
			},
			{
				subType = 1, sceneID=1001, contentID = 3002, content = {
					{who=0, chat=[[Eu dei um jeito neles, me dê um beijo]], flag=1},
					{who=3002, chat=[[Tem certeza? Sou travesti]], flag=3},
				},
			},
		},
	},
	[11] = {
		id = 11, taskType = 1, name = [[11. Ajudar o Espadachim Errante]], condition = {
			{conditionType = 1, conditionValue = 1},
		}, nextTaskID = 12,
		subTasks = {
			{
				subType = 1, sceneID=1001, contentID = 3000, content = {
					{who=3000, chat=[[Embora eu seja um espadachim, prometi ao meu mestre não usar mais a espada?]], flag=1},
					{who=0, chat=[[Diga, quem te bateu?]], flag=1}, 
					{who=3000, chat=[[Uuu, foi o Fantasma Sem Cabeça]], flag=2},
				},
			},
			{
				subType = 2, sceneID=1001, sceneID=1001, contentID=2004, maxProgress=30
			},
			{
				subType = 1, sceneID=1001, contentID = 3000, content = {
					{who=0, chat=[[Eles não ousarão te bater mais]], flag=1},
					{who=3000, chat=[[Por favor, aceite minha reverência]], flag=3},
				},
			},
		},
	},
	[12] = {
		id = 12, taskType = 1, name = [[12. Ajudar o Garoto do Moinho a expulsar monstros]], condition = {
			{conditionType = 1, conditionValue = 1},
		}, nextTaskID = 13,
		subTasks = {
			{
				subType = 1, sceneID=1001, contentID = 3001, content = {
					{who=3001, chat=[[Minha casa foi ocupada por monstros, você pode me ajudar a expulsá-los?]], flag=1},
					{who=0, chat=[[Claro, mas o que você pode me dar em troca?]], flag=1}, 
					{who=3001, chat=[[Estou disposto a oferecer toda a minha integridade...]], flag=2},
				},
			},
			{
				subType = 2, sceneID=1001, contentID=2000, maxProgress=10
			},
			{
				subType = 1, sceneID=1001, contentID = 3001, content = {
					{who=0, chat=[[Expulsei todos os monstros, me dê minha integridade logo]], flag=1},
					{who=3001, chat=[[Vá pegar ali no chão...]], flag=3},
				},
			},
		},
	},
	[13] = {
		id = 13, taskType = 1, name = [[13. Ajudar a Mulher-Gato a expulsar monstros]], condition = {
			{conditionType = 1, conditionValue = 1},
		}, nextTaskID = 14,
		subTasks = {
			{
				subType = 1, sceneID=1001, contentID = 3002, content = {
					{who=3002, chat=[[Fui intimidada por aqueles monstros, pode me ajudar a dar uma lição neles?]], flag=1},
					{who=0, chat=[[Vendo que você é tão charmosa, tudo bem]], flag=1}, 
					{who=3002, chat=[[Gosto de você assim, direto...]], flag=2},
				},
			},
			{
				subType = 2, sceneID=1001, contentID=2002, maxProgress=20
			},
			{
				subType = 1, sceneID=1001, contentID = 3002, content = {
					{who=0, chat=[[Eu dei um jeito neles, me dê um beijo]], flag=1},
					{who=3002, chat=[[Tem certeza? Sou travesti]], flag=3},
				},
			},
		},
	},
	[14] = {
		id = 14, taskType = 1, name = [[14. Ajudar o Espadachim Errante]], condition = {
			{conditionType = 1, conditionValue = 1},
		}, nextTaskID = 15,
		subTasks = {
			{
				subType = 1, sceneID=1001, contentID = 3000, content = {
					{who=3000, chat=[[Embora eu seja um espadachim, prometi ao meu mestre não usar mais a espada?]], flag=1},
					{who=0, chat=[[Diga, quem te bateu?]], flag=1}, 
					{who=3000, chat=[[Uuu, foi o Fantasma Sem Cabeça]], flag=2},
				},
			},
			{
				subType = 2, sceneID=1001, sceneID=1001, contentID=2004, maxProgress=30
			},
			{
				subType = 1, sceneID=1001, contentID = 3000, content = {
					{who=0, chat=[[Eles não ousarão te bater mais]], flag=1},
					{who=3000, chat=[[Por favor, aceite minha reverência]], flag=3},
				},
			},
		},
	},
	[999] = {
		id = 999, taskType = 1, name = [[Ajudar Xiao Bai a colher flores]], condition = {
			{conditionType = 1, conditionValue = 1}, {conditionType = 2, conditionValue = 1},
		}, nextTaskID = 3,
		subTasks = {
			{
				subType = 1, sceneID=1001, contentID = 3002, content = {
					{who=3002, chat=[[Pode colher uma flor para mim?]]},
					{who=0, chat=[[Sem problemas, mas você pode se casar comigo?]]}, 
					{who=3002, chat=[[Colha primeiro para eu ver]]},
				},
			},
			{
				subType = 3, sceneID=1001, sceneID=1001, contentID=4000, maxProgress=1
			},
			{
				subType = 1, sceneID=1001, contentID = 3002, content = {
					{who=0, chat=[[Vamos nos casar]]},
					{who=3002, chat=[[Vamos, acabei de engravidar do seu filho...]]},
					{who=0, chat=[[...parece que nos conhecemos hoje]]},
				},
			},
		},
	},
}

return config