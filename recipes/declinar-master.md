# Declinar um master para outros formatos (After Effects)

**Quando usar:** há um master aprovado e é preciso levá-lo a outro formato (9x16, 4x5, 16x9, mupi, LED).

**Não usar:** se o master ainda não está aprovado. Cada alteração teria de ser repetida em todas as versões.

**Provado em:** Usado em trabalhos reais: recorte, relayout proporcional e retalho multiformato (nov. e dez. 2026).

## Antes de começar
- Lista de formatos com medidas exatas, fps, codec e duração de cada um.
- Este formato precisa de safe zones? Se sim, ir buscar os números oficiais atuais da plataforma.
- Procurar no projeto uma declinação já feita à mão e copiar-lhe as convenções: pasta, sufixo do nome, cor da label, área de trabalho.
- Ver que precomps são partilhadas entre formatos. Duplicar uma precomp partilhada antes de a mudar.

## Escolher o método
| Situação | Método |
|---|---|
| Mesma largura, altura diferente (9x16 → 4x5) | A. Recorte |
| Mesma proporção, outro tamanho | Pôr o master dentro da comp nova e escalar |
| Proporções muito diferentes (16x9 → 9x16) | B. Relayout proporcional |
| Muitos formatos de retalho com produto, logo e texto | C. Elemento a elemento |

## A. Recorte
1. Duplicar a comp e dar-lhe o sufixo do formato.
2. Redimensionar com âncora ao centro. O desvio é (altura antiga − altura nova) / 2.
3. Reposicionar o logo de canto: costuma ser colocado à mão em cada formato.
4. Copiar a área de trabalho do master, porque é ela que define a duração do export.
5. Renderizar as duas versões nos mesmos tempos e comparar.

## B. Relayout proporcional
1. Duplicar cada comp e mudar-lhe o tamanho.
2. Em todas as camadas sem parent, e em todas as keyframes: nova posição = centro novo + s × (posição − centro antigo). Multiplicar também a escala e as tangentes por s.
3. **Multiplicar por s a velocidade do easing das keyframes de posição e escala.** Sem isto, o movimento passa do ponto final.
4. As camadas com parent seguem sozinhas: não lhes mexer.
5. Trocar sólidos de fundo por sólidos do tamanho novo.
6. Partir linhas de texto longas antes de escalar.
7. No master novo, repor âncora e posição de cada comp no centro. As camadas copiadas trazem a âncora do formato antigo.

## C. Elemento a elemento
1. Medir a caixa de cada elemento (logo, título, produto, assinatura) na comp.
2. Para cada formato, definir onde fica e que tamanho tem.
3. Nova posição = destino + k × (posição − canto superior esquerdo da caixa).
4. Se o packshot opaco for mais estreito do que o ecrã, estender o fundo com uma cópia esticada da sua margem.

## Armadilhas
- **Contas primeiro:** somar as alturas de logo, título, produto e assinatura e comparar com a zona segura. Se não couber, mover o herói em vez de encolher o texto.
- **Elemento preso num vídeo já renderizado:** mover a camada inteira só durante o troço necessário e esconder a mudança num movimento rápido. Voltar à posição original antes de uma passagem que tenha de alinhar.
- **O logo choca com um detalhe do fundo:** mover o fundo a mesma distância, em vez de mexer outra vez no logo.
- **Cenas controladas por expressões:** alterar os valores dentro da expressão, não a posição das camadas.
- **Zoom para dentro de uma letra ou objeto:** num formato mais alto, a escala final tem de ser bastante maior ou aparecem falhas nas margens.
- **Camadas desligadas no master** ficam desligadas na versão nova.
- **H.264 e medidas ímpares:** o After Effects arredonda para par. Para a medida exata, exportar em ProRes ou perguntar ao cliente.

## Verificar
- Contact sheet do master e da versão, nos mesmos tempos, lado a lado.
- Texto e logo dentro da zona segura, medidos em frames e não a olho.
- Nada cortado nas entradas e saídas.
- Tamanho real do ficheiro exportado (ffprobe), fps e duração.

## Ver também
- [checklist-creativex.md](checklist-creativex.md), se o cliente usar o CreativeX
- [storyboard-para-ae.md](storyboard-para-ae.md), para preparar o master de raiz para declinações
