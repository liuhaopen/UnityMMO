# Fonte dos Arquivos de Recurso
Primeiro, baixe os arquivos em [UnityMMO-Resource](https://github.com/liuhaopen/UnityMMO-Resource/tree/master/Assets/AssetBundleRes "UnityMMO-Resource") e copie a pasta Assets/AssetBundleRes e seus arquivos meta para este diretório.

# Regra de Nomeação de ID de Recurso
Os IDs de tipo de Personagem, Monstro e NPC são todos de 4 dígitos: o dígito do milhar representa o tipo de nó da cena, onde 1 é personagem, 2 é monstro, 3 é NPC.
O dígito da centena do ID do tipo de Personagem representa o gênero: 1 masculino, 2 feminino, 3 "shemale" (brincadeira), e os dígitos da dezena e unidade são usados para skins, então 1203 representa a 3ª skin da personagem feminina.
Os outros dígitos dos IDs de tipo de Monstro e NPC são usados apenas para distinguir monstros ou NPCs diferentes, como 2001 para um monstro, 3001 para um NPC, ou seja, 999 monstros e NPCs diferentes estão reservados.
Os IDs de habilidade são todos de 6 dígitos:
Os primeiros quatro dígitos representam o ID do tipo de nó de cena afiliado, e os dois últimos dígitos são incrementais. Por exemplo, 120001: o 1200 inicial representa a personagem feminina, e o 01 final representa uma habilidade dela; ou 200105: o 2001 inicial representa um monstro, e o 05 final representa uma habilidade dele.
