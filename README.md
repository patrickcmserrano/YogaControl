# 🧘 YogaControl

**YogaControl** é uma suíte de ferramentas leves e integradas para usuários de laptops Lenovo ThinkPad Yoga (e outros modelos ThinkPad) que buscam controle absoluto sobre energia, temperatura e consumo de dados no Linux.

Este projeto nasceu da necessidade de gerenciar o comportamento térmico agressivo em dispositivos finos, permitindo alternar instantaneamente entre silêncio total, produtividade fria e performance máxima.

## 🚀 Funcionalidades

-   **⚡ Perfis de Energia Inteligentes:**
    -   `Performance`: Libera o Intel Turbo Boost e 100% do clock.
    -   `Equilibrado`: Trava em ~1.8GHz com Turbo desativado (Perfeito para usar no colo).
    -   `Economia`: Trava em 800MHz para máxima bateria e zero ruído.
-   **🌪️ Controle de Ventoinha (Fan):** Níveis customizáveis (Zero, Médio, Máximo e Automático) via driver `thinkpad_acpi`.
-   **🔒 Modo 4G (Data Saver):** Bloqueio instantâneo de serviços pesados (Docker, Waydroid, Upgrades) para proteger planos de dados móveis.
-   **🎨 Integração Nativa KDE Plasma:** 
    -   Dashboard visual via `yad`.
    -   Ações de clique direito (Desktop Actions) diretamente na barra de tarefas.
    -   Suporte a KRunner (Alt+Space).

## 🛠️ Requisitos do Sistema

-   **Hardware:** Lenovo ThinkPad (testado em Yoga 6/7/9).
-   **OS:** Linux (Otimizado para KDE Plasma em Ubuntu/Debian/Fedora).
-   **Dependências:** `yad`, `kdialog`, `power-profiles-daemon`, `network-manager`.

## 📦 Instalação e Configuração

1.  **Clonar o repositório:**
    ```bash
    git clone https://github.com/seu-usuario/YogaControl.git ~/scripts
    cd ~/scripts
    chmod +x *.sh
    ```

2.  **Configurar Driver de Ventoinha:**
    É necessário habilitar o controle manual no módulo do kernel:
    ```bash
    echo "options thinkpad_acpi fan_control=1" | sudo tee /etc/modprobe.d/thinkpad_acpi.conf
    sudo modprobe -r thinkpad_acpi && sudo modprobe thinkpad_acpi
    ```

3.  **Segurança (Sudo sem senha):**
    Para execução instantânea sem pop-ups de senha, adicione a regra ao sudoers:
    ```bash
    sudo ./setup_sudoers.sh
    ```

## 🔐 Segurança e Boas Práticas

-   **Sudoers:** O projeto utiliza o princípio do privilégio mínimo. Apenas os scripts de hardware são liberados no `sudoers.d`, garantindo que o resto do sistema continue protegido.
-   **Data Protection:** O modo 4G não apenas avisa o sistema que a rede é limitada, mas atua na causa raiz (Docker/Waydroid), prevenindo picos de consumo inesperados.

## 🌍 Generalização

Embora otimizado para ThinkPads, o YogaControl pode ser adaptado:
-   **CPU:** Funciona em qualquer Intel via `intel_pstate`. Para CPUs AMD, os caminhos em `/sys/devices/system/cpu/` podem variar.
-   **Ventoinha:** O controle de fan é específico para o driver `thinkpad_acpi`. Modelos Dell ou HP exigirão alteração nos caminhos dos comandos de ventoinha.

---
Desenvolvido para transformar seu ThinkPad em uma ferramenta de precisão. 💻🔥
