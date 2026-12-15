# Legacy Astralis W11

Barra de status e *rice* para **Windows 11**, inspirada no tema **Legacy Astralis**.
A interface é montada com [YASB](https://github.com/amnweb/yasb), o gerenciamento
de janelas fica por conta do [GlazeWM](https://github.com/glzr-io/glazewm) e as
cores acompanham o wallpaper atual através do
[pywal16](https://github.com/eylles/pywal16).

> **Status:** beta. A configuração funciona, mas alguns widgets estão comentados
> e o projeto ainda pode mudar bastante. Use como base e adapte ao seu setup.

<img width="1917" height="1078" alt="Captura de tela 2026-12-15 022847" src="https://github.com/user-attachments/assets/f3fff47f-2ace-4373-bb5e-ae87d2167d5a" />
<img width="1917" height="1078" alt="Captura de tela 2026-12-15 030934" src="https://github.com/user-attachments/assets/678fe785-b584-4395-a792-555783165c32" />
<img width="1913" height="1073" alt="Captura de tela 2026-12-15 025301" src="https://github.com/user-attachments/assets/0354d245-01cc-496d-9b23-6b33e52b66e5" />
<img width="1906" height="1065" alt="Captura de tela 2026-12-15 024920" src="https://github.com/user-attachments/assets/c14fb39c-fd0d-4a21-9743-86fe21a6ed65" />
<img width="1916" height="1078" alt="Captura de tela 2026-12-15 024907" src="https://github.com/user-attachments/assets/eb6de6c7-4e5d-42ca-b412-60a2d533a2f7" />
<img width="1916" height="1078" alt="Captura de tela 2026-12-15 024853" src="https://github.com/user-attachments/assets/abf012c7-76ee-4439-86e8-12314fab7469" />
<img width="1917" height="1078" alt="Captura de tela 2026-12-15 024839" src="https://github.com/user-attachments/assets/b04da29f-638f-4ca8-a8d3-8ff6835e4d93" />
<img width="1897" height="1078" alt="Captura de tela 2026-12-15 024821" src="https://github.com/user-attachments/assets/932dadec-e8cf-483f-9082-9d017c145bfd" />


---

## Sumário

- [O que está incluído](#o-que-está-incluído)
- [Estrutura do repositório](#estrutura-do-repositório)
- [Requisitos](#requisitos)
- [Instalação](#instalação)
- [Como o tema muda de cor](#como-o-tema-muda-de-cor)
- [As pastas `pywal/` e `wal/`](#as-pastas-pywal-e-wal)
- [Barra: layout e widgets](#barra-layout-e-widgets)
- [Atalhos](#atalhos)
- [Personalização](#personalização)
- [Solução de problemas](#solução-de-problemas)
- [Créditos e licença](#créditos-e-licença)

---

## O que está incluído

- Barra inferior de largura total, com 31 px de altura e estilo adaptativo.
- Widgets de workspaces, taskbar, janela ativa, relógio, brilho, mídia,
  systray, volume, bateria, notificações, Bluetooth, microfone,
  planos de energia, central de controle e menu de energia.
- Galeria de wallpapers que regenera a paleta automaticamente ao trocar a imagem.
- Tiling window manager com 9 workspaces, gaps de 18 px, bordas e cantos
  arredondados nas janelas.
- Paleta de cores dinâmica: o wallpaper vira o tema da barra.
- Atalhos globais para mídia, brilho, notificações, busca de apps e wallpapers.

---

## Estrutura do repositório

```text
rice-bar-windows11/
├── config.yaml                            # Configuração principal do YASB
├── style.css                              # Estilos da barra (YASB)
├── yasb_colors.css                        # Paleta de destaque gerada pelo YASB
├── GlazeWM/
│   └── config.yaml                        # Configuração do tiling window manager
├── pywal/
│   └── update-wallpaper.ps1               # Script auxiliar para regenerar a paleta
├── wal/
│   ├── colorschemes/
│   │   ├── dark/                          # Esquemas de cores escuros (vazio)
│   │   └── light/                         # Esquemas de cores claros (vazio)
│   └── templates/                         # Templates personalizados do wal (vazio)
├── como-usar-wal-pywal.txt                 # Guia de uso do wal/pywal
├── atalhos-da-barra-Legacy Astralis-win.txt    # Atalhos da barra YASB
├── atalhos-glazewm.txt                    # Atalhos do GlazeWM
├── LICENSE
└── README.md
```

| Arquivo / pasta | Para que serve |
| --- | --- |
| `config.yaml` | Define a barra, os widgets, menus, callbacks e keybindings do YASB. |
| `style.css` | CSS da barra. Importa a paleta do pywal e define cores, fontes e espaçamentos. |
| `yasb_colors.css` | Paleta de destaque gerada pelo YASB a partir da cor de destaque do Windows. Não é importada por padrão. |
| `GlazeWM/config.yaml` | Regras de tiling, gaps, efeitos de janela, workspaces e atalhos do GlazeWM. |
| `pywal/` | Automação do pywal (script PowerShell). Veja a seção dedicada abaixo. |
| `wal/` | Espelho de `%USERPROFILE%\.config\wal`, onde ficam temas e templates personalizados do pywal. Veja a seção dedicada abaixo. |
| `atalhos-*.txt` | Documentação rápida dos atalhos da barra e do gerenciador de janelas. |
| `como-usar-wal-pywal.txt` | Guia prático de instalação, comandos, temas e solução de problemas do wal/pywal. |

---

## Requisitos

| Software | Versão testada | Função |
| --- | --- | --- |
| Windows 11 | 22H2 ou superior | Sistema operacional |
| [YASB](https://github.com/amnweb/yasb) | 2.0.9 | Barra de status |
| [GlazeWM](https://github.com/glzr-io/glazewm) | 3.10.1 | Tiling window manager |
| [pywal16](https://github.com/eylles/pywal16) | 3.8.15 | Geração da paleta a partir do wallpaper |
| JetBrainsMono Nerd Font (`JetBrainsMono NFP`) | — | Ícones e fontes monoespaçadas |
| Segoe UI Variable / Segoe Fluent Icons | — | Já incluídas no Windows 11 |

> Sem a Nerd Font os ícones aparecem como quadrados ou caracteres estranhos.
> Instale a fonte e reinicie o YASB.

---

## Instalação

### 1. Instale o Scoop, o YASB e o GlazeWM

O [Scoop](https://scoop.sh/) é um gerenciador de pacotes para Windows que
instala os programas por usuário, sem precisar de administrador. Abra um
**PowerShell normal** (não como administrador) e rode:

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression
```

Se o Scoop já estiver instalado, pule esta parte. Depois adicione o bucket
`extras` e instale o YASB e o GlazeWM:

```powershell
scoop bucket add extras
scoop update
scoop install yasb glazewm
```

Os dois pacotes ficam no bucket `extras` (versões testadas: YASB 2.0.9 e
GlazeWM 3.10.1). Para atualizar depois:

```powershell
scoop update yasb glazewm
```

> Se o Scoop reclamar de estar rodando como administrador, feche o terminal e
> abra um PowerShell comum. O Scoop é feito para instalação por usuário.

### 2. Clone o repositório

```powershell
git clone https://github.com/lucasdias0259/bar-Legacy Astralis-w11-beta01.git
cd bar-Legacy Astralis-w11-beta01
```

### 3. Configure o YASB

O YASB lê a configuração de `%USERPROFILE%\.config\yasb\`.

```powershell
New-Item -ItemType Directory -Force "$env:USERPROFILE\.config\yasb" | Out-Null

Copy-Item .\config.yaml        "$env:USERPROFILE\.config\yasb\config.yaml" -Force
Copy-Item .\style.css          "$env:USERPROFILE\.config\yasb\styles.css" -Force
Copy-Item .\yasb_colors.css    "$env:USERPROFILE\.config\yasb\yasb_colors.css" -Force
```

> **Atenção ao nome do CSS:** o YASB v2.0.9 carrega `styles.css`, mas neste
> repositório o arquivo está como `style.css`. O comando acima já copia com o
> nome correto. Se o seu YASB usar outro nome, ajuste o destino.

Inicie a barra:

```powershell
yasb
```

### 4. Configure o GlazeWM

A configuração padrão fica em `%USERPROFILE%\.glzr\glazewm\config.yaml`.

```powershell
New-Item -ItemType Directory -Force "$env:USERPROFILE\.glzr\glazewm" | Out-Null
Copy-Item .\GlazeWM\config.yaml "$env:USERPROFILE\.glzr\glazewm\config.yaml" -Force

glazewm start
```

### 5. Instale o pywal16

Instale o pywal16 (o comando é `wal`):

```powershell
pip install --user pywal16
```

Se `wal` não for encontrado, adicione a pasta `Scripts` do Python ao `PATH` ou
rode `python -m pip install --user pywal16`.

Edite o caminho do wallpaper no script e execute:

```powershell
notepad .\pywal\update-wallpaper.ps1
powershell -ExecutionPolicy Bypass -File .\pywal\update-wallpaper.ps1
```

> Também é possível trocar o wallpaper pela própria galeria da barra
> (`Alt + F10`). Nesse caso o YASB executa o comando do `run_after` e a paleta
> é atualizada automaticamente.

### 6. Verifique

Com a barra e o GlazeWM rodando:

- a barra deve aparecer na parte inferior da tela;
- `Alt + F1` deve abrir o menu de mídia;
- `Alt + Q` deve abrir a busca de aplicativos;
- `Alt + 1` … `Alt + 9` devem trocar de workspace.

---

## Como o tema muda de cor

O fluxo é este:

```text
wallpaper
   │
   ▼
wal -i <imagem>            (pywal16 gera a paleta)
   │
   ▼
%USERPROFILE%\.cache\wal\colors.css
   │
   ▼
@import no styles.css      (linha 1: ../../.cache/wal/colors.css)
   │
   ▼
variáveis --color0 ... --color15
   │
   ▼
style.css  ->  --background, --accent, --text, --border ...
   │
   ▼
barra do YASB
```

O `style.css` começa com:

```css
@import "../../.cache/wal/colors.css";
```

Esse caminho relativo funciona porque o arquivo é copiado para
`%USERPROFILE%\.config\yasb\styles.css`: subindo duas pastas chega-se a
`%USERPROFILE%`, e então a `.cache\wal\colors.css`.

O CSS converte a paleta do pywal em variáveis de tema:

```css
--background: var(--color0);
--background2: var(--color1);
--accent: var(--color2);
--text: var(--color4);
--border: var(--color8);
```

Para mudar a paleta manualmente, edite os valores em `style.css` ou gere outra
paleta com o pywal. Se `watch_stylesheet` estiver ativo no `config.yaml`, o YASB
recarrega o CSS sozinho.

---

## As pastas `pywal/` e `wal/`

Essas duas pastas foram adicionadas para integrar o pywal ao projeto e são
fáceis de confundir, mas têm funções diferentes.

> Para comandos, fluxos de uso e solução de problemas, veja o guia dedicado:
> [`como-usar-wal-pywal.txt`](./como-usar-wal-pywal.txt).

### `pywal/` — automação

Contém apenas o script `update-wallpaper.ps1`, que é um atalho para regenerar a
paleta a partir de um wallpaper fixo.

```powershell
$wallpaper = "$env:USERPROFILE\OneDrive\Imagens\custom wallpapers\ign_unsplash41.png"

wal -i $wallpaper -n
```

- **`-i`**: imagem de origem usada para extrair as cores.
- **`-n`**: não tenta definir o wallpaper no sistema (o Windows não é gerenciado
  pelo pywal); apenas gera a paleta.

O caminho do wallpaper está fixo no script. **Edite essa linha** para apontar
para a sua imagem. O script não instala o pywal; ele apenas chama o comando
`wal` que você instala com `pip install pywal16`.

A galeria de wallpapers do YASB usa um comando equivalente, definido no
`config.yaml`:

```yaml
run_after:
  - 'wal -s -t -e -q -n -i {image}'
```

| Flag | Efeito |
| --- | --- |
| `-s` | Não altera as cores do terminal. |
| `-t` | Não altera as cores do TTY. |
| `-e` | Não recarrega aplicativos GTK/xrdb/i3/sway/polybar. |
| `-q` | Modo silencioso. |
| `-n` | Não define o wallpaper, apenas gera a paleta. |
| `-i {image}` | Usa a imagem escolhida na galeria. |

### `wal/` — temas e templates personalizados

Esta pasta é um espelho de `%USERPROFILE%\.config\wal`, o diretório de
configuração do pywal16. Ela **não** guarda a paleta gerada (isso fica em
`%USERPROFILE%\.cache\wal`).

```text
wal/
├── colorschemes/
│   ├── dark/     # esquemas escuros salvos
│   └── light/    # esquemas claros salvos
└── templates/    # templates que o pywal renderiza a cada execução
```

| Subpasta | O que guarda |
| --- | --- |
| `colorschemes/dark/` | Temas escuros salvos com `wal -p nome` ou criados à mão. |
| `colorschemes/light/` | Temas claros salvos (`wal -l -p nome`). |
| `templates/` | Arquivos de template personalizados. O pywal renderiza cada um para `%USERPROFILE%\.cache\wal\` a cada troca de wallpaper. |

No estado atual do repositório essas subpastas estão **vazias**: são apenas
placeholders. O pywal funciona sem elas. Se você criar temas ou templates
próprios, copie o conteúdo para o diretório real:

```powershell
Copy-Item .\wal\* "$env:USERPROFILE\.config\wal\" -Recurse -Force
```

Exemplos de uso:

```powershell
# Salvar a paleta atual como um tema escuro
wal -p meu-tema

# Gerar uma paleta clara
wal -i .\wallpaper.jpg -l -p meu-tema-claro

# Listar temas disponíveis
wal --theme

# Usar um tema salvo
wal --theme meu-tema
```

O pywal16 também gera `%USERPROFILE%\.cache\wal\colors-yasb.css`, uma variante
pronta para o YASB. O `style.css` deste projeto usa `colors.css`; se quiser usar
a outra variante, troque o `@import`.

---

## Barra: layout e widgets

A barra `primary-bar` ocupa a largura total, fica na parte inferior e tem 31 px
de altura.

### Esquerda

| Widget | Função |
| --- | --- |
| `win_button` | Botão com o menu Iniciar. |
| `windows_workspaces` | Workspaces nativos do Windows. |
| `taskbar` | Taskbar de aplicativos. |
| `window_switcher` | Seletor de janelas com prévia. |

### Centro

| Widget | Função |
| --- | --- |
| `active_window` | Título da janela ativa. |
| `clock` | Relógio, data, timer e calendário. |
| `brightness` | Brilho da tela e menu de ajuste. |

### Direita

| Widget | Função |
| --- | --- |
| `lines` | Separador visual. |
| `systray` | Ícones da bandeja do sistema. |
| `media_lite` | Controle de mídia com capa e menu. |
| `Legacy Astralis-grouper` | Agrupa os widgets compactos (veja abaixo). |
| `control_center` | Central de controle (rede, som, etc.). |
| `power_menu` | Desligar, reiniciar, suspender. |

O `Legacy Astralis-grouper` contém:

```yaml
widgets:
  - showkeyboard
  - wallpapers
  - quick_launch
  - volume
  - battery
  - bluetooth
  - microphone
  - power_plan
  - notifications
```

> No `config.yaml` alguns desses widgets aparecem comentados na lista da
> direita, mas continuam ativos porque estão dentro do `Legacy Astralis-grouper`.

### Widgets opcionais

O `config.yaml` também declara widgets que não estão na barra no momento, como
`glazewm_workspaces`, `glazewm_tiling_direction`, `glazewm_binding_mode` e `wm`.
Eles podem ser adicionados à lista `left`, `center` ou `right` quando você quiser
usar a integração com o GlazeWM na barra.

---

## Atalhos

A documentação completa está nos dois arquivos de texto:

- [`atalhos-da-barra-Legacy Astralis-win.txt`](./atalhos-da-barra-Legacy Astralis-win.txt) — atalhos e cliques da barra YASB.
- [`atalhos-glazewm.txt`](./atalhos-glazewm.txt) — atalhos do GlazeWM.

Resumo rápido da barra:

| Atalho | Ação |
| --- | --- |
| `Alt + F10` | Abrir/fechar a galeria de wallpapers |
| `Alt + F1` | Abrir/fechar o menu de mídia |
| `Alt + F7` | Play / pause |
| `Alt + F9` | Abrir a fonte da mídia atual |
| `Alt + F4` / `Alt + F5` | Diminuir / aumentar o brilho |
| `Alt + F6` | Abrir/fechar o menu de brilho |
| `Alt + Q` / `Ctrl + Alt + Espaço` / `Win + Alt + Espaço` | Abrir/fechar o Quick Launch |
| `Alt + N` | Abrir/fechar notificações |
| `Alt + W` | Abrir/fechar o seletor de janelas |

Resumo rápido do GlazeWM:

| Atalho | Ação |
| --- | --- |
| `Alt + H/J/K/L` ou setas | Focar janela |
| `Alt + Shift + H/J/K/L` ou setas | Mover janela |
| `Alt + 1` … `Alt + 9` | Focar workspace |
| `Alt + Shift + 1` … `Alt + 9` | Mover janela para o workspace |
| `Alt + R` | Entrar no modo de redimensionamento |
| `Alt + Espaço` | Alternar tiling → flutuante → fullscreen |
| `Alt + Enter` | Abrir o CMD |
| `Alt + Shift + R` | Recarregar a configuração do GlazeWM |

---

## Personalização

### Trocar o wallpaper padrão da galeria

No `config.yaml`, procure `wallpapers` e ajuste `image_path`:

```yaml
image_path: "C:/Users/SEU_USUARIO/Imagens/wallpapers"
```

### Trocar o wallpaper do script do pywal

Edite a primeira linha de `pywal/update-wallpaper.ps1`:

```powershell
$wallpaper = "$env:USERPROFILE\Imagens\wallpapers\meu-wallpaper.png"
```

### Mudar as cores

- Para uma paleta automática, troque o wallpaper e rode `wal -i <imagem>`.
- Para ajustar manualmente, edite as variáveis no topo do `style.css`.
- Para usar a cor de destaque do Windows, importe o `yasb_colors.css` no topo do
  `styles.css`:

```css
@import "yasb_colors.css";
```

### Mudar tamanho, posição ou transparência da barra

No `config.yaml`, seção `bars.primary-bar`:

```yaml
dimensions:
  width: "100%"
  height: 31
padding:
  top: 0
  left: 0
  bottom: 0
  right: 0
```

Para deixar a barra flutuante, altere `width` (por exemplo, `"60%"`) e use
`alignment.align: center`. O `blur_effect` da barra está desativado no momento.

### Ajustar os planos de energia

O `power_plan` usa nomes de planos em polonês no `class_map`:

```yaml
class_map:
  "Zrównoważony": "pl-balanced"
  "Wysoka wydajność": "pl-performance"
  "Oszczędzanie energii": "pl-saver"
  "Najwyższa wydajność": "pl-ultimate"
```

Se o seu Windows estiver em português, troque pelas strings equivalentes
(“Equilibrado”, “Alto desempenho”, “Economia de energia”, etc.).

### Recarregar as configurações

- **YASB:** com `watch_config: true` e `watch_stylesheet: true`, ele recarrega
  sozinho ao salvar os arquivos. Também é possível reiniciar o `yasb`.
- **GlazeWM:** `Alt + Shift + R` ou `glazewm start`.

---

## Solução de problemas

| Problema | O que verificar |
| --- | --- |
| A barra não aparece | Confirme que o `yasb` está rodando e veja `%USERPROFILE%\.config\yasb\yasb.log`. |
| A barra aparece sem estilo | O YASB v2.0.9 carrega `styles.css`; confirme que o arquivo foi copiado com esse nome. |
| Ícones viram quadrados | Instale a fonte `JetBrainsMono NFP` (Nerd Font) e reinicie o YASB. |
| As cores não mudam | Verifique se `%USERPROFILE%\.cache\wal\colors.css` existe e se o primeiro `@import` do `styles.css` aponta para ele. |
| `wal` não é reconhecido | Instale com `pip install --user pywal16` e adicione a pasta `Scripts` do Python ao `PATH`. |
| A galeria atualiza o wallpaper, mas não a paleta | Veja se o comando `run_after` do widget `wallpapers` está sendo executado e se o `wal` está no `PATH`. |
| Atalhos do GlazeWM não funcionam | Confirme que o GlazeWM está rodando e recarregue com `Alt + Shift + R`. |
| O caminho do wallpaper está errado | Ajuste `image_path` no `config.yaml` e `$wallpaper` em `pywal/update-wallpaper.ps1`. |
| A barra do Windows e a do YASB se sobrepõem | Ajuste a posição/altura em `bars.primary-bar` ou esconda a barra nativa do Windows. |

---

## Créditos e licença

- Tema inspirado no **Legacy Astralis**.
- Barra: [YASB](https://github.com/amnweb/yasb).
- Tiling: [GlazeWM](https://github.com/glzr-io/glazewm).
- Paleta dinâmica: [pywal16](https://github.com/eylles/pywal16).

Distribuído sob a licença **MIT**. Veja [`LICENSE`](./LICENSE).
