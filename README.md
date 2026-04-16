# ThinkPad Yoga Hardware Scripts 🚀

Repositório de scripts para controle de hardware, energia e economia de dados.

## 🔋 Energia e Performance (CPU)
*   `sudo ./toggle_energy.sh`: Alterna entre **Economia (800MHz)** e **Performance (3.7GHz)**.
*   `sudo ./energy_mid.sh`: Ativa o modo **Equilibrado (1.8GHz)**, ideal para o dia a dia e uso no colo.

## ❄️ Resfriamento (Cooling)
*   `sudo ./fan-toggle.sh`: Alterna a ventoinha entre modo **Automático** e **Máxima Velocidade**.
*   `sudo ./set_max_cooling.sh`: Script de configuração inicial para habilitar o controle da ventoinha.

## 🌐 Conectividade e Dados
*   `sudo ./lock_data.sh`: Para o Docker e o Waydroid para economizar internet 4G/5G.

## 🖥️ Sistema e Tela
*   `./rotate_screen.sh`: Rotaciona a tela para modo tablet/normal.
*   `./brave_monitor.sh`: Monitor de consumo do navegador Brave.

---
**Dica:** Sempre execute scripts que alteram o hardware com `sudo`.
