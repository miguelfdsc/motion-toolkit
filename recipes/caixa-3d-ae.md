# Montar uma caixa de packaging em 3D no After Effects

**Quando usar:** embalagens de faces planas (caixas, sleeves) que rodam ou se repetem, num projeto que tem de ficar editável no After Effects.

**Não usar:** para formas curvas, reflexos realistas ou planos muito próximos. Aí é Blender.

**Provado em:** Usado num anel com 30 caixas, no After Effects 26.2 (nov. 2026).

## Antes de começar
- Planificação da embalagem com as faces separadas, na maior resolução disponível.
- Que face tem de se ler, e em que momento.
- Quantas variedades e quantas cópias no ecrã.

## Passos
1. **Extrair as faces.** Se forem smart objects no PSD, exportar o conteúdo original: costuma ter mais resolução do que o PSD achatado.
2. **Dobrar a caixa** em volta do centro, com comprimento L no eixo X e secção S:

| Face | Posição | Rotação |
|---|---|---|
| Frente | 0, 0, −S/2 | nenhuma |
| Topo | 0, −S/2, 0 | X −90 |
| Trás | 0, 0, S/2 | X 180 |
| Base | 0, S/2, 0 | X 90 |
| Tampa esquerda | −L/2, 0, 0 | Y 90 |
| Tampa direita | L/2, 0, 0 | Y −90 |

3. **Dar 2 px a mais na altura das faces**, para não aparecerem frinchas nas arestas.
4. **Uma precomp por variedade.** Na comp principal, usar essa camada em 3D com Collapse Transformations. Mudar uma embalagem passa a atualizar todas as cópias.
5. **Hierarquia de nulls:** controlo geral → conjunto → posição de cada caixa → rotação da caixa sobre si própria.
6. **Sliders numa camada CTRL** para quantidade, raio, velocidade e escala.

## Loop perfeito num anel
- Quantidade × desfasamento entre caixas tem de dar um múltiplo de 360.
- Ao fim do loop, o anel avança um número inteiro de posições, e a rotação própria acumulada tem de coincidir com o desfasamento dessas posições.
- A quantidade deve ser múltipla do número de variedades, para a sequência não se partir.

## Armadilhas
- **Colisões:** caixas quadradas a rodar chocam se o raio interior for pequeno. Aumentar o raio antes de reduzir a escala.
- **Faces laterais escuras** vêm das luzes, não de sombras. Para cor fiel ao packshot, só luz ambiente a 100.
- **Texto num anel** fica direito num lado e invertido no outro. Escolher o lado antes de enquadrar.
- **Câmara criada por script:** definir a posição explicitamente, ou fica fora do eixo.
- **Ao ligar parents,** usar a opção que não compensa a posição e só depois definir os valores.
- Trocar de motor 3D (Classic, Advanced) só depois de testar um frame.

## Verificar
- Um frame de cada face, de frente, comparado com a planificação.
- Primeiro e último frame do loop: têm de coincidir.
- Logo legível no frame em que tem de se ler.
- Nenhuma frincha nas arestas em tamanho final.

## Ver também
- [storyboard-para-ae.md](storyboard-para-ae.md), se a caixa fizer parte de um filme maior
- [linhas-para-produto-blender.md](linhas-para-produto-blender.md), se o plano pedir realismo
