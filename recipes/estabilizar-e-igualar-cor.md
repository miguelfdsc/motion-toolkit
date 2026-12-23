# Estabilizar e igualar a cor entre clips (After Effects)

**Quando usar:** vários clips, de câmaras ou horas diferentes, têm de parecer da mesma filmagem.

**Não usar:** para criar um look. Primeiro iguala-se, o look vem depois e por cima de tudo.

**Provado em:** Usado em entrevistas (nov. 2026) e numa série de clips gerados por IA (dez. 2026).

## Antes de começar
- Montagem fechada: estabilizar e corrigir só o que vai ser usado.
- Escolher **um clip de referência** com o motion designer.
- Saber o que não deve mudar (um nascer do sol, uma luz de ambiente).

## Estabilizar
1. Fazer uma precomp de cada troço, no tamanho e fps do clip original.
2. Aparar a camada interior ao troço usado, com meio segundo de margem de cada lado.
3. Aplicar o Warp Stabilizer **pelo menu**, com a precomp aberta. Por script, o efeito é criado mas não analisa.
4. Deixar a precomp aberta até a análise acabar. Só depois passar à seguinte.
5. Com pessoas a andar ou a passar portas, usar o método Position, Scale, Rotation em vez de Subspace Warp.

## Igualar a cor
1. Medir em cada clip os **mesmos materiais**: uma parede, uma peça de roupa, a pele.
2. Comparar em Lab com o clip de referência.
3. Corrigir com Levels (Individual Controls), **só no gamma de cada canal**. Pretos e brancos ficam no sítio.
4. Gamma do canal = ln(valor medido / 255) ÷ ln(valor pretendido / 255).
5. Com vários materiais, procurar o melhor compromisso entre todos em vez de acertar um só.
6. Em cenas com luz própria, corrigir só em parte (cerca de dois terços) para não perder o ambiente.

## Armadilhas
- **Acertar só a parede** pode pôr castanhos os cinzentos e as gangas. Verificar sempre um cinzento neutro.
- **Dois planos seguidos da mesma cena:** corrigir os dois ou nenhum.
- **Clips provisórios** que vão ser substituídos: não perder tempo com eles.
- **Trocar um ficheiro no disco:** se a camada ficar vazia, substituir o footage pelo mesmo caminho em vez de recarregar.
- O zoom da estabilização corta as margens. Confirmar cabeças e texto.

## Verificar
- Contact sheet com um frame de cada clip, lado a lado com a referência.
- Voltar a medir nos frames renderizados, não confiar só nas contas.
- Pele natural em todos os clips.
- Ver a sequência a andar, para apanhar saltos de cor nos cortes.

## Ver também
- [cortar-palavras.md](cortar-palavras.md), para a montagem que vem antes
