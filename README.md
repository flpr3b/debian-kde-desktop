# Especificação do Ambiente de Trabalho

## Visão Geral

- **Sistema Operacional:** Debian
- **Ambiente Gráfico:** KDE Plasma

## Componentes e Configurações

### Recuperação do Sistema

- **Ferramenta:** Timeshift
- **Objetivo:** Permitir a restauração do sistema por meio de snapshots em caso de falhas, atualizações malsucedidas ou alterações indevidas.

#### Comandos

- Instalação do pacote: `sudo apt install timeshift`
- Listagem dos dispositivos: `sudo timeshift --list-devices`
- Criação de snapshot com destino e descrição: `sudo timeshift --create --snapshot-device [DEVICE] --comments "[TEXT]"`
- Listagem dos snapshots e seus metadados: `sudo timeshift --list`
- Restauração interativa de um snapshot: `sudo timeshift --restore`
- Restauração de um snapshot específico: `sudo timeshift --restore --snapshot "[NAME]"`
- Exclusão de um snapshot específico: `sudo timeshift --delete --snapshot "[NAME]"`
- Exclusão de todos os snapshots: `sudo timeshift --delete-all`

#### Observações

- Priorizar o UUID ou o caminho persistente do dispositivo de destino.
- Snapshots armazenados no mesmo disco do sistema não oferecem proteção contra falhas físicas do dispositivo.
- A exclusão de um snapshot não compromete a integridade dos demais.
- É destinado à recuperação do sistema, não substituindo uma solução de backup de arquivos pessoais.

### Configurações do Kernel

- **Ferramenta:** Linux Kernel
- **Objetivo:** Gerenciar os recursos de hardware, memória, processos e dispositivos, disponibilizando os mecanismos para o funcionamento do sistema.

#### Comandos

- Editar o arquivo `/etc/default/grub`.
- Adicionar o parâmetro `preempt=full` à variável `GRUB_CMDLINE_LINUX_DEFAULT`, preservando os parâmetros existentes.
- Atualizar o GRUB: `sudo update-grub`
- Reiniciar o sistema: `sudo reboot`

#### Observações

- O modo de preempção voluntary busca equilibrar desempenho e responsividade.
- O modo full prioriza a redução da latência de escalonamento, podendo favorecer ambientes gráficos e aplicações interativas.

### Ambiente Gráfico e Sessões

- **Ferramentas:** KDE Plasma e SDDM
- **Objetivo:** Disponibilizar um ambiente gráfico de trabalho e gerenciar a autenticação e a inicialização das sessões gráficas.

#### Comandos

- Instalação dos pacotes: `sudo apt install plasma-desktop sddm`

#### Observações

- O KDE Plasma é responsável pelo ambiente gráfico de trabalho.
- O SDDM é responsável pelo gerenciamento de login e pela inicialização das sessões gráficas.
- Configurações adicionais poderão ser necessárias para adequar o ambiente às necessidades do usuário.

### Gerenciamento de Arquivos

- **Ferramenta:** Dolphin
- **Objetivo:** Disponibilizar uma interface gráfica para navegação, organização e gerenciamento de arquivos e diretórios.

#### Comandos

- Instalação do pacote: `sudo apt install dolphin`

#### Observações

- Permite acesso a compartilhamentos de rede, dispositivos de armazenamento e sistemas de arquivos remotos.

### Terminal

- **Ferramenta:** Konsole
- **Objetivo:** Disponibilizar um emulador de terminal para execução de comandos em shell.

#### Comandos

- Instalação do pacote: `sudo apt install konsole`

#### Observações

- Configurações adicionais poderão ser necessárias para adequar o terminal às necessidades do usuário.

### Editor de Texto

- **Ferramenta:** Kate
- **Objetivo:** Disponibilizar um editor de texto e código-fonte para desenvolvimento, elaboração de documentações e edição de arquivos de configuração.

#### Comandos

- Instalação do pacote: `sudo apt install kate`

#### Observações

- Suporta realce de sintaxe para diversas linguagens.
- Configurações adicionais poderão ser necessárias para adequar o editor às necessidades do usuário.

### Navegação Web

- **Ferramentas:** Firefox e Chromium
- **Objetivo:** Disponibilizar navegadores para acesso a aplicações web, serviços corporativos e recursos da internet.

#### Comandos

- Instalação dos pacotes: `sudo apt install firefox-esr firefox-esr-l10n-pt-br webext-ublock-origin-firefox chromium chromium-l10n`

#### Observações

- Os pacotes de localização disponibilizam a interface em português.
- O uBlock Origin permite bloquear anúncios, rastreadores e conteúdos indesejados no Firefox.

### Controle de Versão

- **Ferramenta:** Git
- **Objetivo:** Permitir o versionamento de códigos, scripts e arquivos em geral, possibilitando o rastreamento e o gerenciamento de alterações.

#### Comandos

- Instalação do pacote: `sudo apt install git`
- Configuração do nome: `git config --global user.name "[NAME]"`
- Configuração do e-mail: `git config --global user.email "[EMAIL]"`
- Definição da branch inicial: `git config --global init.defaultBranch main`
- Listagem das configurações: `git config --global --list`

#### Observações

- A identidade do usuário é utilizada na criação de commits.
- A branch inicial padrão é master, podendo ser alterada para main utilizando o comando.
- As configurações globais são individuais por usuário.

### Virtualização

- **Ferramentas:** QEMU/KVM, Libvirt, Virtinst e Virt Manager
- **Objetivo:** Disponibilizar recursos para criação, execução e gerenciamento de máquinas virtuais.

#### Comandos

- Instalação dos pacotes: `sudo apt install qemu-system-x86 libvirt-daemon-system virtinst virt-manager`
- Listagem das máquinas virtuais: `sudo virsh -c qemu:///system list --all`
- Listagem das redes virtuais: `sudo virsh -c qemu:///system net-list --all`
- Listagem dos pools de armazenamento: `sudo virsh -c qemu:///system pool-list --all`

#### Observações

- O KVM fornece aceleração de virtualização por hardware.
- O QEMU é responsável pela execução das máquinas virtuais.
- A Libvirt disponibiliza uma camada de gerenciamento dos recursos de virtualização.
- O Virtinst permite a criação de máquinas virtuais por meio da linha de comando.
- O Virt Manager disponibiliza uma interface gráfica para gerenciamento das máquinas virtuais.
- Configurações adicionais poderão ser necessárias para gerenciamento de redes, armazenamento e permissões.

