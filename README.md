# Guardião Ativo: Central de Resposta a Incidentes Automatizada

<p align="center">
  <img src="https://img.shields.io/badge/Security-Blue%20Team-blue?style=for-the-badge&logo=shield" alt="Blue Team" />
  <img src="https://img.shields.io/badge/OS-Linux%20Hardening-orange?style=for-the-badge&logo=linux" alt="Linux Hardening" />
  <img src="https://img.shields.io/badge/Automation-Bash%20Shell-green?style=for-the-badge&logo=gnu-bash" alt="Bash" />
</p>

Este repositório documenta a implementação do **Projeto 2** da minha jornada em Segurança Defensiva (**Blue Team**). Desenvolvi e implantei um pipeline de **Defesa Ativa (Active Defense)** e **Resposta a Incidentes (Incident Response)** em uma VPS Linux em ambiente de produção.

O sistema monitora tentativas de intrusão, aplica regras rígidas de banimento dinâmico a nível de firewall via `Fail2Ban` e consolida a telemetria em um log de auditoria isolado e protegido usando as melhores práticas de *hardening* e o princípio do privilégio mínimo.

---

## Arquitetura do Sistema

```text
┌───────────────────────────┐
│ Ataque de Força Bruta SSH │
└─────────────┬─────────────┘
              │ (Varredura de conexões inválidas)
              ▼
┌───────────────────────────┐
│  /var/log/auth.log        │
└─────────────┬─────────────┘
              │
              ▼
┌───────────────────────────┐     (Gera Regra)     ┌────────────────────────────┐
│   Fail2Ban (Detector)     ├─────────────────────>│ UFW/IPTables (Firewall)    │
└─────────────┬─────────────┘                      │ Bloqueio dinâmico por 24h  │
              │                                    └────────────────────────────┘
              │ (Dispara script sob evento)
              ▼
┌───────────────────────────────────────────────────────────────────────┐
│ /var/log/blueteam/auditoria.log                                               │
│ [🚨 ALERT] O IP x.x.x.x foi banido na jail [sshd] por múltiplas falhas.       │
└───────────────────────────────────────────────────────────────────────────────┘
