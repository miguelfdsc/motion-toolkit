# Instalar o Claude Video Vision

**Quando usar:** é preciso que o Claude veja um vídeo longo (entrevista, tutorial, evento, YouTube) num PC onde ainda não está instalado, ou não se sabe se está.

**Não usar:** para filmes curtos de motion design, nem para medir easing. Só dá tempos em segundos inteiros, não encontra cortes em motion graphics com fiabilidade e demorou 4 minutos a analisar 40 s na cloud.

**Provado em:** Windows, num PC (28 dez. 2026), com imagem e transcrição local em português. Os tempos por frase e as palavras bateram certo com as legendas.

## Antes de começar
- Instala-se uma vez em cada PC. O repositório leva os ficheiros, mas não os instala.
- Se as ferramentas `video_watch` e `video_analyze` já aparecem no chat, está instalado.

## Passos (Windows, app do Claude)
1. **Instalar o ffmpeg.** No PowerShell: `winget install Gyan.FFmpeg`
2. **Descarregar** [claude-video-vision-1.4.0.mcpb](https://github.com/miguelfdsc/motion-toolkit/raw/main/extensions/claude-video-vision-1.4.0.mcpb).
3. **Instalar a extensão:** abrir o ficheiro com duplo clique ou, na app, Settings → Extensions, e confirmar. Não pede Node instalado à parte.
4. **Fechar a app por completo e voltar a abrir**, para encontrar o ffmpeg.
5. **Testar:** pedir "usa o video_info neste vídeo" com o caminho de um MP4.

A versão da Microsoft Store ignora o `claude_desktop_config.json`: usar sempre a extensão.

## Transcrição local (opcional)
A extensão vem preparada para transcrever no próprio PC. Sem este passo funciona só com imagem (`skip_audio: true`).
1. Descarregar `whisper-bin-x64.zip` do [whisper.cpp v1.9.2](https://github.com/ggml-org/whisper.cpp/releases/tag/v1.9.2) e extrair para `%USERPROFILE%\Tools\whisper`.
2. Juntar ao PATH do Windows a pasta do `whisper-cli.exe`: `%USERPROFILE%\Tools\whisper\Release`.
3. Reiniciar a app. No primeiro uso descarrega o modelo `large-v3-turbo` (1,6 GB).

## Instruções para o Claude
- Usar o caminho completo do ficheiro no PC. A extensão não lê anexos do chat.
- Para transcrever: `video_analyze` com `transcription: true`.
- Começar por `video_info`. Acima de 30 s, correr `video_analyze` só com os filtros precisos.
- Até 2 minutos: `video_watch` com `fps: "auto"`. Acima disso: `segments` e `view_sample`; depois `video_detail` nos momentos que interessam.
- Sem whisper instalado: `skip_audio: true` e `transcription: false`.
- Para tempos ao frame, usar o ffmpeg diretamente.

## Armadilhas
- **"failed to allocate buffer" no whisper:** falta de memória, provavelmente por o disco C: não ter espaço para o ficheiro de paginação. Libertar espaço, fechar o After Effects ou o Blender e repetir.
- **"GPU: none" com uma placa NVIDIA:** é normal, esta versão do whisper só usa o CPU. A versão NVIDIA só compensa em entrevistas longas *(por testar)*.
- **Privacidade:** manter o backend `local` com vídeos de clientes. O `gemini-api` e o `openai` enviam o áudio para fora.
- **Não instalar o plugin original ao mesmo tempo:** duplica as ferramentas e atualiza-se sozinho (`@latest`).
- **Configuração antiga:** se já existir `.claude-video-vision/config.json` na pasta do utilizador, a extensão não lhe mexe. Confirmar o backend.
- **YouTube:** precisa também do `yt-dlp` (`winget install yt-dlp.yt-dlp`).
- **Na cloud:** a extensão não se instala. Usar o ffmpeg e a transcrição de [cortar-palavras.md](cortar-palavras.md).

## Atualizar
Rever a versão nova, voltar a construir o `.mcpb` com essa versão e testar antes de a instalar.

**Origem:** [jordanrendric/claude-video-vision](https://github.com/jordanrendric/claude-video-vision) 1.4.0, licença MIT (incluída no ficheiro).
