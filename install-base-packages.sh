#!/usr/bin/env bash
#
# install-base-packages.sh
# Instalação dos pacotes base da estação de trabalho Debian com KDE Plasma.
#
# Etapas:
#   1. Ambiente Gráfico e Sessões (plasma-desktop, sddm)
#   2. Gerenciamento de Arquivos  (dolphin)
#   3. Terminal                   (konsole)
#   4. Editor de Texto            (kate)
#   5. Navegação Web              (firefox-esr, chromium e localizações)
#
# Uso:
#   sudo ./install-base-packages.sh
#
# O script pode ser executado mais de uma vez com segurança.

set -Eeuo pipefail

# ---------------------------------------------------------------------------
# Pacotes
# ---------------------------------------------------------------------------

PACOTES_AMBIENTE_GRAFICO=(plasma-desktop sddm)
PACOTES_ARQUIVOS=(dolphin)
PACOTES_TERMINAL=(konsole)
PACOTES_EDITOR=(kate)
PACOTES_NAVEGADORES=(
    firefox-esr
    firefox-esr-l10n-pt-br
    webext-ublock-origin-firefox
    chromium
    chromium-l10n
)

# ---------------------------------------------------------------------------
# Funções auxiliares
# ---------------------------------------------------------------------------

info()  { printf '\n\033[1;34m==>\033[0m %s\n' "$*"; }
ok()    { printf '\033[1;32m  ✓\033[0m %s\n' "$*"; }
aviso() { printf '\033[1;33m  !\033[0m %s\n' "$*"; }
erro()  { printf '\033[1;31mErro:\033[0m %s\n' "$*" >&2; exit 1; }

trap 'erro "falha na linha $LINENO. As etapas seguintes não foram executadas."' ERR

verificar_requisitos() {
    [[ $EUID -eq 0 ]] || erro "execute com sudo: sudo $0"

    [[ -r /etc/os-release ]] || erro "não foi possível identificar o sistema."
    # shellcheck source=/dev/null
    . /etc/os-release
    [[ ${ID:-} == "debian" ]] || erro "este script é destinado ao Debian (detectado: ${ID:-desconhecido})."

    ok "Sistema: ${PRETTY_NAME:-Debian}"
}

instalar() {
    local descricao=$1
    shift
    info "$descricao"
    DEBIAN_FRONTEND=noninteractive apt-get install -y "$@"
    ok "Instalado: $*"
}

# ---------------------------------------------------------------------------
# Execução
# ---------------------------------------------------------------------------

verificar_requisitos

info "Atualizando a lista de pacotes"
apt-get update
ok "Lista de pacotes atualizada"

instalar "Ambiente Gráfico e Sessões"  "${PACOTES_AMBIENTE_GRAFICO[@]}"
instalar "Gerenciamento de Arquivos"   "${PACOTES_ARQUIVOS[@]}"
instalar "Terminal"                    "${PACOTES_TERMINAL[@]}"
instalar "Editor de Texto"             "${PACOTES_EDITOR[@]}"
instalar "Navegação Web"               "${PACOTES_NAVEGADORES[@]}"

info "Concluído"

if ! systemctl is-active --quiet sddm; then
    aviso "Reinicie o sistema para iniciar o SDDM e a sessão do KDE Plasma."
    read -r -p "Reiniciar agora? [s/N] " resposta
    if [[ ${resposta,,} == s* ]]; then
        reboot
    else
        aviso "Reinicie depois com: sudo reboot"
    fi
fi
