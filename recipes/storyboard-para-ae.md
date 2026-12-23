# Do storyboard a um projeto editável de After Effects

**Quando usar:** o storyboard tem arte final em vetor (.ai, .svg) e o resultado deve ser um projeto que o motion designer continua a editar.

**Não usar:** se o storyboard é só um esboço. Faltam os style frames, que são feitos pelo motion designer ou por um designer.

**Provado em:** Usado num filme completo a partir de um storyboard vetorial (nov. 2026) e numa animação em loop a partir de SVG (dez. 2026).

## Antes de começar
- Ficheiro vetorial, fontes instaladas, duração de cada segmento, formato e fps.
- O som: música, efeitos, ou nenhum. Quem o fornece?
- Vai haver declinações? Se sim, pôr textos e produto num só sítio e marcar safe zones como guias.
- **Escolher um troço de teste:** o mais difícil, não o primeiro. Construir só esse e pedir aprovação antes do resto.

## Passos
1. **Mostrar os frames** ao motion designer e confirmar que são os atuais.
2. **Extrair do vetor** formas, cores e textos (fonte, tamanho, posição, rotação). Um .ai guardado com compatibilidade PDF lê-se como PDF.
3. **Planear as ligações entre cenas** antes de animar: o que passa de uma para a outra e em que frame.
4. **Gerar o projeto inteiro em código**, num ficheiro JSON, e importá-lo pelo After Effects MCP. Para mudar algo estrutural, corrigir o gerador e reimportar.
5. **Completar no After Effects** o que o importador não cria: track mattes, modos de mistura, animadores de texto, adjustment layers, modos de máscara e opções de câmara.
6. **Converter vetores importados em shape layers**, para o projeto não depender de ficheiros externos.
7. Rever em contact sheets, corrigir, repetir.

Depois de o motion designer começar a editar o projeto, **nunca reimportar por cima**: a partir daí, só alterações pontuais.

## Qualidade do movimento
- Nada de animações básicas: cada entrada tem antecipação, chegada e um movimento secundário.
- Movimento constante, mas com um só ponto de leitura de cada vez.
- As passagens entre cenas levam um elemento de uma para a outra. Um corte sem ligação parece forçado.
- Explosões, quedas e colisões: simular a física em código e gravar o resultado em keyframes. À mão raramente convence.
- Controlos principais numa camada CTRL, para o motion designer ajustar sem abrir expressões.

## Armadilhas do importador (versão 0.3.2)
- Um só path e um só fill por grupo de shapes: o segundo substitui o primeiro. Usar uma camada por forma.
- Buracos nas letras: path interior num subgrupo e fill em even-odd.
- Definir sempre a posição das shape layers. Por omissão ficam no centro da comp.
- O parent é compensado no tempo 0. Nunca ligar a uma camada que tenha escala 0 nesse frame.
- Duas keyframes de posição iguais precisam de hold na primeira, ou a camada deriva.
- Máscaras de recorte do Illustrator perdem-se na extração.
- Grupos de shapes demasiado encaixados fazem a importação falhar. Dividir em várias camadas.
- Usar um nome de ficheiro novo em cada versão do JSON.

## Verificar
- Cada frame do storyboard ao lado do frame renderizado no tempo correspondente.
- Os 10 frames à volta de cada passagem de cena, um a um. *(por testar)*
- Fontes em falta ou substituídas.
- O motion designer guarda o .aep. O Claude nunca o guarda.

## Ver também
- [caixa-3d-ae.md](caixa-3d-ae.md), se houver embalagens em 3D
- [declinar-master.md](declinar-master.md), depois de aprovado
- Skills: motion-design (easing) e rossark-motion-skill (movimento secundário)
