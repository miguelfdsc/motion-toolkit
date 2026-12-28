# Analisar um vídeo curto

**Quando usar:** perceber porque é que um vídeo funciona (gancho, ritmo, fecho), estudar uma referência ou rever um export antes de entregar.

**Não usar:** para copiar uma animação frame a frame (usar o reanimate) nem para vídeos longos ([instalar-video-vision.md](instalar-video-vision.md)).

**Provado em:** um reel de entrevista em 9:16 (dez. 2026). A proporção foi testada em 16:9, 4:5 e 9:16.

## Passos (na cloud)
1. **Ler o skill:** `bash scripts/get_skill.sh reel-teardown`.
2. **Instalar:** `pip install sherpa-onnx numpy pillow` e descarregar das releases do sherpa-onnx (`asr-models`) o `sherpa-onnx-nemo-parakeet-tdt-0.6b-v3-int8.tar.bz2`.
3. **Medir** com o script deste repositório, não com o do skill:
   `PARAKEET=<pasta do modelo> python scripts/reel_teardown.py <pasta de saída> <vídeo>`
4. **Ver todas as folhas de frames** e comparar com `cuts.txt` e `cuts_check.txt`. Só conta como corte o que se vê nas folhas.
5. **Ver em tamanho real** os momentos importantes: primeiro frame, entrada da headline, cortes e fecho.
6. **Responder:** o que funciona, o que rever por ordem de impacto, sempre com tempos. Sem alterar o vídeo.

## Além do que o skill pede
Ele pensa em retenção. Acrescentar: hierarquia, textos em simultâneo, tempo de leitura, zonas de segurança, peso do fecho e informação que falta no ecrã.

## Armadilhas
- **O script original deforma tudo o que não seja 9:16.**
- **Os cortes falham:** não vê passagens para um plano mais fechado do mesmo enquadramento e conta animações como cortes.
- **Os tempos por palavra** podem vir adiantados 0,1 a 0,25 s.
- **Porque é que um vídeo teve bons resultados** é interpretação, não medição. Dizê-lo.

**Origem:** [krlaribi/reel-teardown](https://github.com/krlaribi/reel-teardown), licença MIT.
