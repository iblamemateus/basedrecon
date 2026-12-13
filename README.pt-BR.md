<div align="center">
  <img src="basedrecon_logo.png" alt="Logo do BasedRecon" width="420">
  <h3>Kit modular de OSINT, mapeamento de superfície de ataque e perícia digital</h3>
  <p>
    <img src="https://img.shields.io/badge/Ruby-3.x-CC342D?style=flat-square&amp;logo=ruby&amp;logoColor=white" alt="Ruby 3.x">
    <img src="https://img.shields.io/badge/Version-1.0.2-00C853?style=flat-square" alt="Versão 1.0.2">
    <img src="https://img.shields.io/badge/Modules-16%20OSINT%20%2F%20Forensics-1F2937?style=flat-square" alt="16 módulos de OSINT e perícia digital">
    <img src="https://img.shields.io/badge/Interface-Visual%20HUD%20%2B%20BSRConsole-00C853?style=flat-square" alt="Visual HUD e BSRConsole">
  </p>
  <p>
    <a href="README.md">🇺🇸 English</a> |
    <a href="README.pt-BR.md">🇧🇷 Português (BR)</a>
  </p>
</div>

---

## Visão geral

**BasedRecon** é um kit de ferramentas de OSINT e perícia digital escrito em Ruby para analistas e pesquisadores de segurança. Seus **16 módulos** cobrem identidade, registros empresariais, infraestrutura de rede, inspeção web e metadados de arquivos locais.

Use o **Visual HUD** para navegar pelos menus ou abra o **BSRConsole** para usar a linha de comando interativa.

<!-- HUD principal: use o nome do novo print com apelidos na tela e sem IP local e, em seguida, descomente este bloco.
<p align="center">
  <img src="images/MAIN-HUD-FILENAME.png" alt="Visual HUD do BasedRecon com o menu principal" width="880">
</p>
-->

## Relatórios HTML interativos

O **Massive Complete Recon** pode exibir resultados em um relatório HTML interativo com exportação para PDF. O servidor do relatório roda localmente em `127.0.0.1:4444`.

<!-- Descomente após trocar o print atual do relatório por uma demonstração com dados fictícios ou sem informações sensíveis.
<p align="center">
  <img src="images/report.png" alt="Relatório HTML local do BasedRecon com dados de demonstração" width="880">
</p>
-->

## Galeria de módulos

O Visual HUD agrupa os módulos por categoria para você ir direto às ferramentas de que precisa.

<!-- Coloque apenas os novos prints, sem dados de terceiros nem informações sensíveis, em images/readme/ e envie os PNGs no mesmo commit dos dois READMEs. -->
<table align="center">
  <tr>
    <td align="center" width="50%"><img src="images/example01.png" alt="Print 1 da galeria do BasedRecon" width="440"></td>
    <td align="center" width="50%"><img src="images/example02.png" alt="Print 2 da galeria do BasedRecon" width="440"></td>
  </tr>
  <tr>
    <td align="center" width="50%"><img src="images/example03.png" alt="Print 3 da galeria do BasedRecon" width="440"></td>
    <td align="center" width="50%"><img src="images/example04.png" alt="Print 4 da galeria do BasedRecon" width="440"></td>
  </tr>
  <tr>
    <td align="center" width="50%"><img src="images/example05.png" alt="Print 5 da galeria do BasedRecon" width="440"></td>
    <td align="center" width="50%"><img src="images/example06.png" alt="Print 6 da galeria do BasedRecon" width="440"></td>
  </tr>
  <tr>
    <td align="center" width="50%"><img src="images/example07.png" alt="Print 7 da galeria do BasedRecon" width="440"></td>
    <td align="center" width="50%"><img src="images/example08.png" alt="Print 8 da galeria do BasedRecon" width="440"></td>
  </tr>
</table>

---

## Instalação e dependências

### Requisitos básicos

- **Ruby** 3.0 ou posterior e **Bundler** (`gem install bundler`)
- **Linux**, **macOS** ou **Windows**
- Conexão com a internet para a instalação e para os recursos que consultam fontes online

### Instalação

```bash
git clone https://github.com/iblamemateus/basedrecon.git
cd basedrecon
ruby install.rb
```

### Dependências externas

| Dependência | Finalidade |
| :--- | :--- |
| `exiftool` | Lê metadados de arquivos locais compatíveis no módulo **File Metadata**. |
| `nmap` | Integração opcional para inspeção de rede. |
| `holehe` | Integração opcional para o módulo Email Footprint. Um resultado isolado não confirma quem é o dono de uma conta nem se ela é usada. |

Se o ExifTool não estiver disponível após a instalação, instale-o pelo gerenciador de pacotes. O pacote se chama `libimage-exiftool-perl` no Debian e no Ubuntu, `perl-image-exiftool` no Arch, `exiftool` no Homebrew e `OliverBetz.ExifTool` no WinGet.

---

## Módulos

### 1. OSINT de pessoas e perfis

| Módulo | Descrição |
| :--- | :--- |
| **Username Recon** | Procura nomes de usuário iguais em plataformas públicas. Uma coincidência não confirma que dois perfis pertencem à mesma pessoa. |
| **Email Footprint** | Resume indícios de fontes públicas e notificações de vazamentos. Os resultados podem estar incompletos ou incorretos. |
| **Phone Lookup** | Resume informações públicas sobre números de telefone, operadoras e regiões. |
| **GitHub Leaker** | Examina metadados de autoria em atividades públicas do GitHub. |

### 2. Inteligência sobre empresas e marcas

| Módulo | Descrição |
| :--- | :--- |
| **CNPJ Corporate (BR)** | Consulta dados cadastrais e a situação de empresas brasileiras. |
| **Corporate Identity** | Resume registros de domínios e de autenticação de e-mail. |
| **Admin Panel Search** | Verifica a exposição de painéis administrativos na web durante uma avaliação autorizada. |
| **ORG Dorks Generator** | Ajuda a organizar consultas para analisar informações públicas sobre uma organização. |
| **CMS & WAF Technology Inspector** | Resume as tecnologias web identificáveis e os cabeçalhos de segurança. |
| **Massive Complete Recon** | Reúne os resultados da avaliação em um relatório HTML local. |

### 3. Reconhecimento de rede e infraestrutura

| Módulo | Descrição |
| :--- | :--- |
| **Domain & Subdomains** | Resume registros DNS e nomes de hosts relacionados para revisão de inventário. |
| **Shodan Host Recon** | Resume informações públicas sobre infraestrutura e serviços. |
| **IP Geolocation & ASN** | Consulta a localização aproximada de endereços IP e informações sobre quem administra a rede. |
| **BSSID / MAC Inspector** | Usa prefixos de endereços de hardware para identificar fabricantes e resumir características dos endereços. |
| **Fast Web Vuln Scanner** | Sinaliza possíveis problemas de segurança na web para revisão. Os resultados exigem validação independente. |

### 4. Metadados e perícia de arquivos

| Módulo | Descrição |
| :--- | :--- |
| **File Metadata** | Lê metadados embutidos em arquivos locais, como dimensões da imagem, software, dados do dispositivo ou campos de GPS, quando disponíveis. |

### 5. Utilitários e configuração

| Utilitário | Descrição |
| :--- | :--- |
| **API Key Manager** | Gerencia credenciais opcionais para as integrações compatíveis. |

---

## Documentação dos módulos

Consulte [`docs/`](docs/README.md) para ver notas sobre os módulos, entradas compatíveis e detalhes de configuração.

## Uso

### Modo Visual HUD (padrão)

```bash
ruby bin/basedrecon
```

| Opção | Descrição |
| :--- | :--- |
| *(nenhuma)* | Abre o Visual HUD. |
| `-c`, `--console` | Abre o BSRConsole. |
| `-h`, `--help` | Mostra a ajuda de uso. |
| `-v`, `--version` | Exibe a versão atual. |

### Exemplo: inspecionar uma imagem local

1. Crie uma imagem em branco ou use uma foto sua e salve uma cópia como `demo.png` na pasta do projeto.
2. Abra o Visual HUD e selecione **Metadata & File Forensics**, depois **File Metadata**.
3. Digite `./demo.png`. Confira quais campos aparecem. Uma imagem de demonstração pode mostrar seu formato e suas dimensões sem conter dados de GPS.

Um arquivo pode conter datas, nomes de dispositivos ou coordenadas de GPS que não aparecem na imagem. Revise a saída antes de compartilhá-la.

---

## Console interativo (`BSRConsole`)

O **BSRConsole** é um shell leve para navegar pelas ferramentas no terminal. O formato de saída é o mesmo em todos os módulos, dá contexto aos resultados e diferencia avisos de erros.

<!-- Use apenas os novos prints do console em images/readme/. Não reutilize os prints antigos. -->
<p align="center">
  <img src="images/console01.png" alt="Print 1 do BSRConsole" width="880">
</p>

<p align="center">
  <img src="images/console02.png" alt="Print 2 do BSRConsole" width="880">
</p>

<p align="center">
  <img src="images/console03.png" alt="Console interativo do BasedRecon com um exemplo do Email Footprint" width="880">
</p>

### Como abrir

```bash
ruby bin/basedrecon --console
```

### Navegação no console

| Comando | Descrição |
| :--- | :--- |
| `modules` | Lista os módulos disponíveis. |
| `options` | Mostra os dados de entrada do módulo selecionado. |
| `menu` | Volta ao Visual HUD. |
| `back` | Sai do módulo selecionado. |
| `clear` | Limpa a tela do terminal. |
| `exit` / `quit` | Fecha o BasedRecon. |

---

## Aviso legal

O BasedRecon se destina a **fins educacionais, avaliações de segurança autorizadas e pesquisa defensiva**. Trabalhe apenas com arquivos e sistemas que você possui ou tem autorização para avaliar. Confira os resultados antes de tirar conclusões e remova informações pessoais antes de compartilhar prints ou relatórios. Você é responsável pelo uso da ferramenta e pelo cumprimento das leis aplicáveis.

## Autor

<div align="center">
  <p>
    <code>Autor: <b><a href="https://github.com/iblamemateus">Matheus Vasconcelos</a></b> (@iblamemateus)</code><br>
    <code>IG: <b><a href="https://www.instagram.com/teusmann/">@teusmann</a></b></code>
  </p>
  <sub>Além da superfície. A fundo na inteligência.</sub>
</div>
