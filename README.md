
# Keyfinder Build Script (Ubuntu 24.04+)

Este repositório contém um script simples e automatizado para compilar e instalar:

- **libkeyfinder** — biblioteca utilizada para detecção de tonalidade  
- **keyfinder-cli** — ferramenta em linha de comando baseada na KeyFinder original

O script foi criado para simplificar o processo de compilação e instalação do libkeyfinder e do keyfinder-cli, oferecendo um método automatizado e acessível para usuários menos experientes ou que desejam evitar etapas manuais.

---

## ✔ Compatibilidade

- Ubuntu **24.04** (testado)
- Ubuntu 20.04 / 22.04 (deve funcionar)
- Qualquer distro baseada em Debian com CMake >= 3.16

---

## 📦 Dependências instaladas automaticamente

O script instala:

- build-essential  
- cmake  
- ffmpeg  
- libfftw3-dev  
- git  

---

## 🚀 Como usar o script

1. Baixe o arquivo:

```bash
wget https://raw.githubusercontent.com/seu-repo/build-keyfinder/main/build-keyfinder.sh
````

2. Dê permissão de execução:

```bash
chmod +x build-keyfinder.sh
```

3. Execute:

```bash
./build-keyfinder.sh
```

---

## 📂 O que o script faz

* Clona ou atualiza o repositório do **libkeyfinder**
* Clona ou atualiza o repositório do **keyfinder-cli**
* Apaga builds antigos
* Configura CMake com `-DCMAKE_INSTALL_PREFIX=/usr/local`
* Compila usando todos os núcleos da CPU
* Instala ambos os projetos em `/usr/local`
* Executa automaticamente o `sudo ldconfig`
* Exibe instruções finais de teste

---

## 🧪 Testando a instalação

Após rodar o script:

```bash
keyfinder-cli --help
```

Saída esperada:

```
Usage: keyfinder-cli [options] <input-audio-file>
```

---

## 🧹 Limpando instalações anteriores (opcional)

Se você instalou a versão anterior no `~/.local`, limpe com:

```bash
rm -f ~/.local/bin/keyfinder-cli
rm -f ~/.local/lib/libkeyfinder.so*
rm -rf ~/.local/include/keyfinder
rm -f ~/.local/lib/pkgconfig/libkeyfinder.pc
```

---

## 📜 Licença

Este script é disponibilizado sob licença MIT.
Os projetos originais são licenciados pelos respectivos autores.

---

## 🤝 Créditos

- **libkeyfinder** — https://github.com/mixxxdj/libkeyfinder  
- **keyfinder-cli** — https://github.com/evanpurkhiser/keyfinder-cli  
- Discussão original que motivou este script:  
  https://github.com/evanpurkhiser/keyfinder-cli/issues/5

Este script apenas automatiza o processo de compilação para facilitar o uso.

