---
name: estudar-video-hacking
description: Extrai, analisa e adapta técnicas demonstradas em vídeos do YouTube para os 4 ambientes controlados do laboratório do usuário, conectando ofensiva controlada e defesa (Blue Team). Use quando o usuário enviar um link ou assunto de vídeo de hacking/segurança para estudar.
---

# Objetivo
Transformar demonstrações de vídeos de cibersegurança/hacking em estudo técnico estruturado e seguro dentro do laboratório local e autorizado do usuário.

# Fluxo de Execução
1. **Obtenção do Conteúdo:** Se houver ferramenta/MCP de YouTube disponível, extraia a transcrição (com timestamps) e os metadados do vídeo. Caso não haja transcrição disponível ou o MCP não esteja ativo, trabalhe com o resumo/trechos fornecidos pelo usuário e sinalize o que não foi possível ler diretamente.
2. **Análise Técnica da Demonstração:**
   - Identifique o objetivo da técnica, o vetor/protocolo ou falha explorada e as premissas do ambiente demonstrado.
   - Ignore ou substitua partes focadas em evasão de antivírus/EDR ou alvos externos não autorizados por conceitos arquiteturais e **Proofs of Concept (PoCs) benignos e não destrutivos**.
3. **Adaptação para o Laboratório do Usuário:**
   - Mostre como reproduzir o conceito de forma controlada partindo da **VM Kali Linux** contra a **VM Windows 11**, **VM Ubuntu Server** ou **Homelab (Ubuntu Server + Docker)**.
   - Destaque parâmetros essenciais, requisitos de rede e possíveis diferenças entre o vídeo e o ambiente local.
4. **Visão Blue Team (Detecção e Mitigação):**
   - Liste os artefatos, logs (Sysmon, Event Viewer, `auditd`, `/var/log`, logs de container/reverse proxy) e indicadores esperados nos alvos.
   - Aponte medidas concretas de hardening, configuração ou correção de código.
5. **Encerramento e Registro:**
   - Pergunte se o usuário quer salvar um resumo técnico em `materiais/` (via skill `gerar-material-estudo`) ou arquivar a sessão em `logs-conversas/` (via skill `registrar-conversa`).