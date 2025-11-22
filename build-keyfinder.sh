#!/usr/bin/env bash

set -e

# ===========================================
# VARIÁVEIS
# ===========================================
INSTALL_PREFIX="/usr/local"

# ===========================================
# FUNÇÃO PARA COMPILAR UM PROJETO CMAKE
# ===========================================
build_project() {
    local REPO_NAME="$1"
    local REPO_URL="$2"

    # Clonar repositório se não existir
    if [ ! -d "$REPO_NAME" ]; then
        echo ">> Clonando $REPO_NAME..."
        git clone "$REPO_URL"
    fi

    cd "$REPO_NAME"

    echo ">> Limpando build antigo..."
    rm -rf build

    echo ">> Configurando CMake..."
    cmake -DCMAKE_INSTALL_PREFIX="$INSTALL_PREFIX" -S . -B build

    echo ">> Compilando $REPO_NAME..."
    cmake --build build --parallel

    echo ">> Instalando $REPO_NAME..."
    sudo cmake --install build

    cd ..
}

# ===========================================
# INSTALAR DEPENDÊNCIAS NECESSÁRIAS
# ===========================================
echo ">> Instalando pacotes necessários..."
sudo apt update
sudo apt install -y build-essential cmake ffmpeg libfftw3-dev git

# ===========================================
# COMPILAR LIBKEYFINDER
# ===========================================
build_project "libkeyfinder" "https://github.com/mixxxdj/libkeyfinder.git"

# ===========================================
# COMPILAR KEYFINDER-CLI
# ===========================================
build_project "keyfinder-cli" "https://github.com/evanpurkhiser/keyfinder-cli.git"

# ===========================================
# ATUALIZAR CACHE DE BIBLIOTECAS
# ===========================================
echo ">> Atualizando ldconfig..."
sudo ldconfig

# ===========================================
# TESTE FINAL
# ===========================================
echo
echo "==========================================="
echo " INSTALAÇÃO CONCLUÍDA"
echo "==========================================="
echo
echo "Teste o programa com:"
echo "  keyfinder-cli --help"
echo
