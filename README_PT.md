[English](README.md) · **Português**

# Mira e Movimento — Alvo em Ação

**FABX Art**

*Arte interativa, experimentação sensorial e computação criativa*

**Uma pintura pode continuar acontecendo depois de pronta?**

A primeira parte do gesto fica no papel. A segunda acontece no ar.

Em *Mira e Movimento*, cada participante cria uma imagem com tinta, carvão, lápis de cor ou outros materiais gráficos. Entre manchas, linhas e texturas, insere uma bola preta. É o alvo que vai procurar, com o corpo, dentro da própria pintura.

[Ver registro audiovisual 1](https://youtu.be/JVMuFZpLtgI) · [Ver registro audiovisual 2](https://youtu.be/TY2G6_yhFxA)

## Do papel ao espaço

Depois de digitalizar a pintura, o participante volta a mover as mãos, agora diante de dois sensores ultrassônicos. Um gesto conduz a lupa na horizontal. O outro, na vertical. O Arduino mede as distâncias e transmite os dois valores pela porta serial ao Processing, que os transforma em coordenadas na tela.

A lupa luminosa segue as mãos com um pequeno atraso. Sob a lente, shaders GLSL ampliam e deformam os traços. Ao atravessar uma pincelada, a lupa pode fazer ouvir um sopro. O Processing Sound sintetiza esse som em tempo real a partir de ruído branco filtrado, em resposta ao movimento em cada eixo.

Quando o centro da lupa alcança a região que o programa reconheceu como alvo com auxílio da biblioteca de visão computacional BoofCV, um clarão, partículas e uma explosão sonora marcam o encontro.

## Entre o gesto e a resposta

Há o lugar que escolhemos ao pintar, o lugar que procuramos com as mãos e aquele em que a imagem responde. O que acontece entre os três?

Nas oficinas, por vezes a busca terminava no primeiro encontro. Em outras, continuava de volta à mesa. Uma cor ganhava intensidade, uma forma mudava, uma região inteira era repintada. A cada nova digitalização, o corpo retomava a busca numa imagem que já guardava as marcas da experiência anterior.

É nesse percurso de ida e volta que a resposta do computador passa a participar da criação da pintura.

## Oficinas

- Sesc Pompeia — São Paulo, SP, Brasil
- Sesc Campinas — Campinas, SP, Brasil

## Para experimentar e investigar

A versão preservada neste repositório usa Processing 4.3.4 em modo Java, BoofCV, Processing Sound, shaders GLSL e Arduino com dois sensores ultrassônicos.

Se quiser descobrir o jogo pela experiência, deixe os detalhes do reconhecimento para depois. O relato das oficinas e as notas técnicas revelam o segredo do alvo.

- [Evolução da obra e relato das oficinas](EVOLUCAO.md)
- [Montagem, comunicação serial e funcionamento do reconhecimento](TECNICO.md)
- [Código do Processing](ponto_preto_11_com_som_explosao/) · [Código do Arduino](Arduino/)

## Como usar outra pintura

1. Digitalize ou fotografe o trabalho e salve uma cópia como `my_painting.jpeg`. Prefira o formato vertical 3:4. O programa redimensiona a imagem para 720 × 960 pixels.
2. Na pasta `ponto_preto_11_com_som_explosao`, crie a subpasta `data` se ela ainda não existir. Salve a nova imagem em `data/my_painting.jpeg`. Preserve as três pinturas originais na raiz do sketch.
3. Abra `ponto_preto_11_com_som_explosao.pde`. Em `setup()`, substitua a linha ativa `input = loadImage("bola 2.jpeg");` pela linha abaixo. O exemplo com `//` é apenas um comentário.

```java
input = loadImage("my_painting.jpeg");
```

4. Se usar outro nome, copie exatamente o nome e a extensão do arquivo, respeitando maiúsculas, minúsculas e espaços. Para uma imagem PNG, por exemplo, use `input = loadImage("my_painting.png");`. Salve o PDE e reinicie o sketch para analisar a nova pintura.

Para testar outra pintura sem editar o código novamente, substitua apenas a cópia em `data/my_painting.jpeg` e reinicie. Para voltar à pintura original, restaure a linha com `bola 2.jpeg`.

## Autoria e colaboração

Concepção artística, pinturas apresentadas neste repositório, desenvolvimento da experiência interativa e condução das oficinas por FABX Art. O ChatGPT auxiliou na pesquisa, na programação e na elaboração da documentação.

Compartilho o código para que outras pessoas possam estudar como o gesto se transforma em imagem e som. São bem-vindos relatos de novas experiências, perguntas e propostas de outras relações entre corpo, pintura e tecnologia. Ao compartilhar uma variação, identifique as mudanças e preserve os créditos da obra, das imagens e das bibliotecas utilizadas.
