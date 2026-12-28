# Preparação e teste

[Início](README_PT.md) · [English](TECHNICAL.md)

1. Trabalhe numa cópia. O ambiente histórico de referência é Ubuntu 22.04 com Processing 4.3.4 em modo Java, P2D, Serial, Sound, BoofCV para Processing e GeoRegression. As versões exatas das bibliotecas ainda precisam ser conferidas no Dell. A compatibilidade com versões posteriores do Processing não foi verificada.
2. Ligue o Arduino com dois sensores ultrassônicos. Abra [o sketch Arduino](Arduino/ultrasonico_funcional_2_sensores_Processing_Arduino/ultrasonico_funcional_2_sensores_Processing_Arduino.ino) na IDE, selecione a placa e a porta e envie o programa. Confira os pinos TRIG/ECHO do sensor X (8/9) e do sensor Y (12/13). A saída ativa é numérica, como `15,22`. As linhas com rótulos estão comentadas. Sem eco, o Arduino envia −1 para aquele eixo. O sketch abre a primeira porta serial a 9600 baud. Feche outros leitores e confira se o Arduino é a primeira porta antes de executar. Envie duas distâncias em centímetros separadas por vírgula, por exemplo `15,22`, seguidas de LF. O primeiro valor controla X e o segundo Y.
3. Abra `ponto_preto_11_com_som_explosao/ponto_preto_11_com_som_explosao.pde`. Mantenha as abas, shaders e imagens juntos. Execute e mova cada mão separadamente entre 5 e 40 cm. Confira os dois eixos, o sopro e a resposta audiovisual ao alcançar o alvo.

## Como usar outra pintura

1. Digitalize ou fotografe o trabalho e salve uma cópia como `my_painting.jpeg`. Prefira o formato vertical 3:4. O programa redimensiona a imagem para 720 × 960 pixels.
2. Na pasta `ponto_preto_11_com_som_explosao`, crie a subpasta `data` se ela ainda não existir. Salve a nova imagem em `data/my_painting.jpeg`. Preserve as três pinturas originais na raiz do sketch.
3. Abra `ponto_preto_11_com_som_explosao.pde`. Em `setup()`, substitua a linha ativa `input = loadImage("bola 2.jpeg");` pela linha abaixo. O exemplo com `//` é apenas um comentário.

```java
input = loadImage("my_painting.jpeg");
```

4. Se usar outro nome, copie exatamente o nome e a extensão do arquivo, respeitando maiúsculas, minúsculas e espaços. Para uma imagem PNG, por exemplo, use `input = loadImage("my_painting.png");`. Salve o PDE e reinicie o sketch para analisar a nova pintura.

Para testar outra pintura sem editar o código novamente, substitua apenas a cópia em `data/my_painting.jpeg` e reinicie. Para voltar à pintura original, restaure a linha com `bola 2.jpeg`.


## Spoiler · Como o alvo é escolhido

O BoofCV converte a imagem em cinza. O sketch separa valores abaixo de 50 e reúne pixels conectados inclusive na diagonal. Para cada contorno externo calcula largura e altura pelos extremos. Entre os retângulos com 0,75 < largura/altura < 1,25, vence o de maior produto largura × altura. Em empate permanece o primeiro. Não há teste de circularidade nem de preenchimento. Um pequeno borrão escuro pode vencer se regiões maiores forem descartadas. Sem candidato válido, não há alvo.

Cada eixo só atualiza seu destino com valores estritamente entre 5 e 40. A posição percorre 10% da diferença por quadro. O centro da lupa dentro do retângulo azul ativa a indicação vermelha, o flash, as partículas e o som de impacto. Ao sair, o som de impacto para.

Os arquivos originais estão listados em `SHA256SUMS`. Para conferir a integridade no Ubuntu, execute `sha256sum -c SHA256SUMS` na raiz da pasta extraída. Esta revisão foi feita por leitura do código, sem teste físico.
