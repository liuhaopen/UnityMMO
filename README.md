# UnityMMO
Muitas coisas são difíceis de testar em projetos de trabalho (como ECS), por isso criei este projeto. Pretendo usar meu tempo livre para criar um jogo 3D-MMO do zero. Embora eu já tenha tido contato com a maioria das funcionalidades, quero tentar abordagens diferentes, senão não tem graça. O front-end é desenvolvido principalmente em Lua. O back-end usa Skynet.
Design detalhado e progresso em: [Wiki](https://github.com/liuhaopen/UnityMMO/wiki "Wiki")

# Como Usar
Clone este projeto: git clone https://github.com/liuhaopen/UnityMMO.git --recurse
Front-end:
Após o download, o diretório inteiro é um diretório de projeto Unity. Abra com o Unity e execute a cena main.unity para entrar na tela de login do jogo.
Nota: Como os recursos do jogo são muito grandes e mudam frequentemente (os recursos de cada versão são salvos na pasta .git, tornando o clone demorado), eles são colocados em um gerenciamento de projeto separado. Você pode baixar os arquivos em [UnityMMO-Resource](https://github.com/liuhaopen/UnityMMO-Resource/tree/master/Assets/AssetBundleRes "UnityMMO-Resource") e copiar a pasta Assets/AssetBundleRes e seus arquivos meta para o diretório Assets deste projeto (Nota: alguns plugins não foram carregados devido a direitos autorais, veja os links de compra na download-page).
Back-end:
Projeto de referência: [SkynetMMO](https://github.com/liuhaopen/SkynetMMO "SkynetMMO")

# Status e Pré-requisitos
```
Versão do Unity: 2019.4.28f1
Plataformas    : 
cliente para Windows Android IOS;  
servidor apenas para Linux;
```

# GIFs Recentes
21.06.28: Decidi não usar as Entities do Unity, principalmente porque é difícil fazer hotfix e não é fácil de usar, então implementei outro conjunto de [ecs](https://github.com/liuhaopen/ecs "ecs") em Lua. Mais tarde, também moverei a lógica de combate e cena para Lua, tornando-o um projeto prático.
20.03.08: Separei o código do servidor em outro projeto git.
19.07.03: Implementação preliminar de busca automática de caminho para falar com NPCs e lutar contra monstros:
![image](https://github.com/liuhaopen/ReadmeResources/blob/master/UnityMMO/auto_talk_and_fight.gif)
19.07.10: Adicionado uma cena de dungeon:
![image](https://github.com/liuhaopen/ReadmeResources/blob/master/UnityMMO/change_scene.gif)
19.07.31: Conclusão preliminar do sistema de mochila e GM.
19.08.11: Conclusão preliminar do sistema de habilidades baseado em componentes de ação, veja Server/lualib/Action e FightMgr, Hurt e PickTarget.lua.
19.08.13: Fluxo de ressurreição concluído.
19.08.28: Testando frequentemente no celular recentemente, fiz uma otimização: operação de câmera, pré-carregamento de recursos, pool de objetos e uso do plugin AutoLOD para gerar modelos simplificados de dois níveis para cada nó da cena (na verdade, muitos modelos podem ser substituídos por um plano quando estão muito distantes, ou seja, feitos como billboards sempre voltados para a câmera, mas como não tenho recursos de arte, deixei assim). As árvores foram reduzidas em dezenas de milhares de triângulos. O bake de luz foi alterado para usar Distance ShadowMask, sombras em tempo real de perto e mapas de textura de longe. Por enquanto, roda suavemente no meu celular ruim.
19.09.07: Back-end adicionou buffs: fogo, veneno, congelamento, atordoamento, roubo de vida, redução de atributos (defesa, ataque, etc.), silêncio. Veja BuffActions.lua. O front-end atualmente só adicionou efeitos de roubo de vida e atordoamento.
19.09.18: Adicionada ferramenta de gerenciamento de formato de imagem para várias plataformas, usando diferentes profundidades para imagens de diferentes propósitos, por exemplo, imagens na pasta ui usam ETC2_RGBA8 na plataforma Android, imagens de modelo usam ETC_RGB8, etc., e no iOS usam formatos da série ASTC. Detalhes no menu do editor Unity: TextureFormatter.
19.10.21: Recentemente ocupado com o trabalho e querendo preparar algo grande, então o progresso será lento no próximo mês. Vou trabalhar um pouco na interface do usuário.