# Transformar linhas num produto 3D (Blender)

**Quando usar:** linhas gráficas da cena (um campo, um traçado, uma fita) devem ganhar forma e tornar-se o produto.

**Não usar:** se o produto só precisa de aparecer. Um plano de entrada simples custa muito menos.

**Provado em:** Usado numa previz de produto, no Blender 5.2 (dez. 2026).

## Antes de começar
- Modelo 3D do produto e fotografias de referência do mesmo ângulo.
- Perguntar: câmara contínua ou vários ângulos durante o traçado?
- Cores exatas da marca em hex.
- Guardar o .blend com versão (`_v001`, `_v002`) e os renders por pasta de etapa.

## Passos
1. **Preparar a cor:** view transform em Standard e dither a 0, para o hex da marca sair exato.
2. **Criar os contornos do produto:** cortar a malha em planos horizontais e num corte de perfil, e guardar cada contorno como curva com o mesmo número de pontos.
3. **Ligar cada linha a um contorno:** alinhar o ponto inicial e a direção pela menor distância, para as linhas não se cruzarem.
4. **Animar a passagem com Geometry Nodes:** cada ponto vai da linha ao contorno com um pequeno atraso ao longo dela, um arco de altura e uma ligeira rotação.
5. **Trocar no mesmo frame** a linha original pela linha animada.
6. **Materializar a superfície** com uma máscara que sobe pelo objeto, com uma faixa luminosa fina na frente. As linhas afinam até desaparecer.
7. **Chegada do produto:** molas amortecidas na rotação e na escala do conjunto. Sem deformar o produto.
8. Mostrar uma preview antes do render final.

## Movimento e câmara
- Variar início, duração, direção e easing de cada linha. Nunca todas ao mesmo tempo.
- Em multicâmara, cortar com a câmara em movimento e levar o mesmo elemento de um plano para o outro.
- O produto nasce dos elementos da cena; não aparece do nada.

## Armadilhas
- **Modelos gerados por IA:** a silhueta costuma estar certa, os detalhes não. Comparar com a fotografia e refazer as zonas que o cliente vai olhar de perto.
- **Todos os materiais do produto** precisam da máscara de aparição, ou surgem antes do tempo.
- **Bump e escala:** num objeto muito ampliado, a distância do bump tem de ser multiplicada pela mesma escala.
- **Fundo colorido tinge o produto:** iluminar com cinzento neutro e deixar a cor da marca só para a câmara.
- **Vídeo codificado dentro do Blender:** a cena de montagem começa em AgX. Mudar para Standard ou os brancos saem cinzentos.
- Guardar uma cópia da malha antes de cada alteração destrutiva.

## Verificar
- Render ortográfico do produto ao lado da fotografia de referência.
- Frame a frame na troca entre linha e contorno e na subida da máscara.
- Cor do fundo e dos brancos medida no MP4 final, não só no PNG.
- Rever pela câmara do filme, que é o que o cliente vê.

## Ver também
- Skills: pack blender-skills, a começar pelo blender-director
- Skill: sfx-kit, para os efeitos sonoros
