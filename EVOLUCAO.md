[Mira e Movimento — Alvo em Ação](README_PT.md) · [English](EVOLUTION.md)

# Entre a bola e o alvo

*Evolução da obra · FABX Art*

> Se você ainda vai participar da experiência, pode guardar esta leitura para depois. Aqui se revela o segredo do jogo.

Quem pinta a bola preta sabe exatamente onde a deixou. Por que, então, teria de procurá-la?

## Um ponto de sentido

Na proposta apresentada ao Sesc, a pintura é um território vivo. Cada participante inventa um mundo com os materiais que tem à mão. Pode começar por uma linha de carvão, uma mancha de tinta, uma trama de lápis de cor. Em algum momento, escolhe um lugar para a bola preta.

Ao pintar a bola, a pessoa também escolhe para onde irá, mais tarde, conduzir o próprio gesto. Aquele pequeno círculo ganha uma função no futuro da imagem. É o alvo, um ponto de sentido dentro do universo que acaba de criar.

Entre o momento de pintar e o de jogar, a imagem passa pelo computador. É nessa passagem que a bola e o alvo podem se separar.

## Duas esferas, dois gestos

Em julho de 2025, os primeiros estudos com BoofCV partiam de um problema concreto. A bola podia aparecer em qualquer lugar, cercada de cores, texturas e outros traços. Como encontrá-la a cada novo desenho?

Nos testes com a lupa, o movimento passou do mouse para as mãos diante de dois sensores ultrassônicos. Um Arduino envia as distâncias ao Processing. Uma mão conduz o movimento horizontal, a outra, o vertical. Na tela, uma segunda esfera, luminosa, atravessa a pintura digitalizada.

A bola preta permanece onde a mão a desenhou. A esfera de luz acompanha essa mesma mão no ar, com um pequeno atraso. Sob a lente, os traços se alargam e se curvam. Conforme o gesto ganha movimento, ouve-se um sopro. Por um instante, parece que a pintura respira no ritmo de quem a percorre.

Quando a lupa alcança o alvo, um clarão, uma explosão sonora e uma dispersão de partículas devolvem o gesto ao participante. O lugar desse acontecimento é que trouxe a surpresa.

## Onde a imagem responde

Nas oficinas, havia desenhos em que as duas esferas se encontravam logo na primeira tentativa. A luz chegava à bola preta e a pintura respondia ali mesmo.

Em outros, a lupa passava sobre a bola e nada explodia. Mais adiante, ao atravessar um pequeno borrão colorido, vinha a explosão.

O programa procura regiões escuras na imagem convertida em tons de cinza. Para escolher entre elas, compara as proporções e o tamanho dos retângulos que envolvem seus contornos. Uma mancha irregular pode satisfazer esses critérios. A bola, se estiver ligada a outro traço, pode ficar de fora. Até uma área clara dentro do retângulo escolhido pode disparar os efeitos.

Assim, quem pintou e quem programou podiam se surpreender diante da mesma imagem. A bola continuava à vista. O alvo se revelava pelo acontecimento.

## A volta ao papel

Foi nesse ponto que o percurso previsto para a oficina ganhou uma volta a mais. Participantes retomavam a pintura, intensificavam uma cor, alteravam uma forma ou reconstruíam uma região inteira. Depois, digitalizavam o trabalho outra vez e voltavam aos sensores.

A cada tentativa, uma escolha. O que vale a pena mudar na pintura? Quanto do desenho se deseja preservar para fazer a máquina reconhecer a bola? E se o lugar mais interessante para a explosão for justamente aquele que surgiu por acaso?

Nas conversas posteriores sobre a oficina, a busca pelo alvo abriu questões sobre sentido, frustração, persistência e mudança de estratégia. Uma delas atravessa o processo inteiro. Quando a resposta esperada não vem, o que fazemos com a liberdade de tentar de outro jeito?

Há uma forma muito concreta de retroalimentação nesse percurso. Um acontecimento de luz e som, que dura um instante na tela, pode deixar uma marca permanente no papel.

## Por que o erro ficou

FABX Art decidiu preservar a imprecisão do reconhecimento. Corrigir o detector para que ele sempre privilegiasse a bola poderia apagar justamente a descoberta que fazia as pessoas voltarem a pintar.

Durante a brincadeira, os critérios ficam em segredo. Há tempo para descobrir com as mãos, os olhos e a escuta. Depois, o código aberto permite refazer o percurso por dentro e investigar por que aquele borrão, naquela pintura, se tornou o alvo.

[Como o programa escolhe o alvo](TECNICO.md) · [Explorar o código em Processing](ponto_preto_11_com_som_explosao/)

[Como digitalizar e carregar outra pintura](TECNICO.md#como-usar-outra-pintura)

---

*Memória do processo a partir da proposta enviada ao Sesc, dos registros de desenvolvimento de 2025, das conversas sobre as oficinas em 2026 e do relato de FABX Art sobre a experiência com o público no Sesc Pompeia e no Sesc Campinas. As perguntas são reflexões sobre a obra.*
