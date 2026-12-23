# Encontrar e cortar palavras em filmagens

**Quando usar:** é preciso encontrar uma palavra ou frase em vários clips e montá-la numa sequência.

**Não usar:** para legendar um vídeo inteiro. Aí basta a transcrição.

**Provado em:** Usado num reel de entrevistas (nov. 2026).

## Antes de começar
- Palavra exata, formato, fps e duração máxima do vídeo.
- Copiar os clips para a pasta do trabalho. Nunca editar nem mover os originais.
- Fazer as contas: tempo do fecho com logo + número de clips × duração média. Dizer logo se não couber. *(por testar)*

## Passos
1. **Extrair o áudio** de cada clip e normalizar o volume. Clips de câmaras diferentes podem ter 20 dB de diferença.
2. **Transcrever com tempos por palavra.** Na cloud funciona o sherpa-onnx, com modelos descarregados das releases do GitHub: o Parakeet dá os tempos, o Whisper turbo confirma o português.
3. **Confirmar cada ocorrência** com o Whisper numa janela curta à volta da palavra. Se só um modelo a ouviu, marcar como "confirmar" em vez de a deitar fora.
4. **Encontrar o início** pela energia do som, não pelo tempo da transcrição, que costuma vir adiantado 0,1 a 0,25 s.
5. **Encontrar o fim** avançando o corte em passos de 60 ms e voltando a transcrever, até começar a aparecer a palavra seguinte. Ficar no passo anterior.
6. **Montar no After Effects** por ordem, com uma cor para as confirmadas e outra para as duvidosas.
7. **Acabamentos**, se forem pedidos: estabilizar, igualar a cor entre clips, equilibrar o volume.

## Armadilhas
- **Palavras parecidas** ("olá" e "olha") confundem os modelos. Exigir a confirmação do passo 3.
- **O Whisper inventa repetições** em clips muito curtos. Dar-lhe um pouco de margem à volta da palavra.
- **Barras pretas gravadas no ficheiro:** medir a área útil antes de calcular a escala.
- **Estabilizar:** fazer uma precomp do troço usado, com meio segundo de margem de cada lado, para não analisar o clip inteiro.
- **Igualar a cor:** medir a mesma peça de roupa ou parede em todos os clips. Confirmar depois a pele e os cinzentos.
- **Congelar o último frame:** escolher um clip em que a pessoa fique quase parada depois da palavra.

## Verificar
- Voltar a transcrever **cada corte final**: tem de sair só a palavra pedida.
- Ver o primeiro e o último frame de cada corte: sem piscar de olhos nem boca a meio, sempre que haja alternativa. *(por testar)*
- Volume medido por clip. O Claude não ouve: o motion designer faz a escuta final.

## Ver também
- [estabilizar-e-igualar-cor.md](estabilizar-e-igualar-cor.md), para os acabamentos
- Skill: huashu-motion, para compor música que acerte nos cortes
