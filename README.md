<div align="center">

# 🔴🟣 GOLEM UNIFICADO 🟣🔴

### 🎬🗣️🤖 Studio, TTS e Bot do Golem num aplicativo só

**Sem navegador. Sem gambiarra. Com a cara do Golem: vermelho, roxo e preto.**

![Versão atual](https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2FPhadc5%2Fgolem-unificado%2Fmain%2Fatualizacao.json&query=%24.version&label=vers%C3%A3o%20atual&color=dc2626&style=for-the-badge)
![Plataforma](https://img.shields.io/badge/plataforma-Windows-7c3aed?style=for-the-badge)
![Atualização](https://img.shields.io/badge/atualiza%C3%A7%C3%A3o-autom%C3%A1tica-16a34a?style=for-the-badge)

<sub>🔄 O selo de versão acima lê direto do `atualizacao.json` deste repositório: quando sai versão nova, ele mostra a nova sozinho, sem precisar editar esta página.</sub>

### ✍️ criado por **Pedrão_PH**

<img src="imagens/golem-unificado.svg" alt="Golem Unificado" width="920">

<sub>📸 A cara do Golem Unificado, do jeito que ele abre no computador.</sub>

</div>

---

## 📌 Índice

- [🆕 Novidades da versão atual](#-novidades-da-versão-atual)
- [🎯 O que é](#-o-que-é)
- [✨ Recursos](#-recursos)
- [⬇️ Como instalar](#️-como-instalar)
- [🔄 Como funciona a atualização automática](#-como-funciona-a-atualização-automática)
- [🛡️ Aviso do Windows na primeira instalação](#️-aviso-do-windows-na-primeira-instalação-smartscreen)
- [❓ Perguntas frequentes](#-perguntas-frequentes)
- [✍️ Crédito](#️-crédito)

---

<!-- AUTO:NOVIDADES:INICIO -->
## 🆕 Novidades da versão atual — 0.5.12

> 🤖 Esta seção se atualiza sozinha: um robô lê o `atualizacao.json` deste repositório de hora em hora (e na hora em que sai versão nova) e reescreve as novidades aqui. A versão de hoje é a do selo no topo.

### ✨ O que chegou na 0.5.12 — agora no GitHub, igualzinho aos outros

- 🔴🟣 **Golem Unificado no GitHub**: página própria, selo de versão automático e robô que atualiza as novidades sozinho, no mesmo padrão do Studio, do TTS e do Bot.
- 🔄 **Atualização automática pelo GitHub**: o aplicativo lê o `atualizacao.json` deste repositório, avisa no meio da tela, baixa conferindo tamanho e SHA-256, aplica e reabre sozinho — sem fechar do nada no meio do uso.
- 🎬 **Golem Studio 0.11.0 dentro** e 🗣️ **Golem TTS 0.5.3 dentro**, cada módulo se atualizando separadamente pelo seu repositório, sem um atrapalhar o outro.
- ⬇️ **Módulo faltando?** Aparece **Instalar** e o aplicativo puxa a versão atual daquele módulo, conferindo tamanho e código de verificação.
- 🤖 **Aba Golem Bot**: Entrar abre o servidor do Discord, direto ao ponto.

### 🔧 O que foi arrumado e bugs corrigidos

- 📷 **Câmera sempre por cima** do compartilhamento de tela/janela no Studio, nunca por baixo.
- ⤡ **Redimensionar de verdade**: alça roxa no canto da fonte e roda do mouse na prévia inteira.
- 🎥 **Câmera do celular liberada** dentro do Unificado (permissão de câmera/microfone/compartilhamento na aba do Studio).
- 🧹 Tela mais limpa: saíram as faixas que ocupavam o topo sem ajudar.
<!-- AUTO:NOVIDADES:FIM -->

---

## 🎯 O que é

O **Golem Unificado** junta os três aplicativos do Golem num só, sem apagar os aplicativos separados:

- 🎬 **Golem Studio** — o estúdio de live próprio do Golem: cenas, fontes, efeitos, gravação e transmissão.
- 🗣️ **Golem TTS** — lê o chat da Twitch e do TikTok em voz alta, com voz diferente por plataforma.
- 🤖 **Golem Bot** — a aba que abre o servidor do Discord direto do aplicativo.

Studio e TTS trabalham juntos como um ecossistema: os alertas do TTS aparecem na tela do Studio, e entrar só no TTS deixa o Studio quieto.

## ✨ Recursos

- 🔄 **Atualização separada de cada módulo**: Studio e TTS se atualizam cada um pelo seu repositório, na sua versão, sem um atrapalhar o outro. Se um atualizar, o aplicativo avisa e oferece atualizar só aquele módulo.
- ⬇️ **Instalar módulo ausente**: se o pacote chegar a um computador sem um dos módulos, aparece **Instalar** e ele puxa a versão atual daquele módulo, conferindo tamanho e código de verificação (SHA-256) antes de instalar.
- 🤖 **Aba Bot direta**: Entrar abre o servidor do Discord. Sem chaves, sem API e sem ligar/desligar bot por aqui.
- 🪟 **Aplicativo de verdade**: janela própria no Windows, bandeja do sistema e motores locais — nada de página no navegador.
- 🔔 **Atualização com aviso**: versão nova avisa no meio da tela, aplica e reabre sozinho, sem fechar do nada no meio da live ou da gravação.

## ⬇️ Como instalar

1. Baixe o pacote da versão atual em [`atualizacoes/`](atualizacoes/) — é o arquivo `.zip.b64`, o mesmo pacote codificado que o aplicativo usa para se atualizar sozinho.
2. Quem já tem o Golem Unificado não precisa baixar nada: ele percebe a versão nova, avisa no meio da tela e se atualiza sozinho.
3. Na primeira abertura, escolha Studio, TTS ou Bot. Se faltar um módulo, toque em **Instalar** no cartão dele.

## 🔄 Como funciona a atualização automática

O aplicativo lê o `atualizacao.json` deste repositório. Quando sai versão nova, ele avisa no meio da tela, baixa o pacote, confere o tamanho e o SHA-256, aplica e reabre sozinho. Studio e TTS também têm os repositórios próprios e se atualizam separadamente, cada um na sua versão.

## 🛡️ Aviso do Windows na primeira instalação (SmartScreen)

Na primeira instalação, o Windows pode mostrar um aviso azul de "editor desconhecido". Isso acontece porque o aplicativo ainda não tem assinatura digital paga — não significa vírus detectado. Para abrir: **Mais informações → Executar assim mesmo**. Só precisa fazer isso na primeira vez; as atualizações dentro do aplicativo não passam por essa tela.

## ❓ Perguntas frequentes

**Preciso desinstalar o Studio ou o TTS separados?**
Não. O Unificado convive com os aplicativos separados, sem excluir nenhum deles.

**E se um módulo estiver faltando?**
Aparece **Instalar** no cartão dele, e o aplicativo puxa a versão atual daquele módulo sozinho.

**A aba Bot liga o bot?**
Não. Entrar só abre o servidor do Discord, nada além disso.

**O aplicativo é grátis?**
Sim — é só eu, Pedrão_PH, que produzo e atualizo.

## ✍️ Crédito

**criado por Pedrão_PH** 🔴🟣

É só eu, Pedrão_PH, que produzo e atualizo. Dúvidas e contato: Discord **Pedrão_PH**.
