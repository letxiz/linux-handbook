# Manutenção Automatizada

Automação para manutenção reduz tempo de intervenção manual e aumenta confiabilidade.

## Tarefas comuns para automatizar
- Atualização do sistema e patches
- Limpeza de caches e arquivos temporários
- Reinício programado de serviços (quando necessário)
- Ajustes de permissões e correções de propriedade
- Rotação e limpeza de logs

## Exemplos de comandos
- Atualizar e aplicar upgrades:
```bash
sudo apt update && sudo apt upgrade -y
```
- Limpar pacotes órfãos (Debian/Ubuntu): `sudo apt autoremove -y`
- Rotacionar logs: configurar `logrotate` ou scripts próprios

## Recomendações
- Agende janelas de manutenção e notifique usuários
- Teste atualizações em ambiente de staging antes de promover a produção
- Use travas quando executar mudanças que não devem rodar em paralelo
- Mantenha logs e relatórios das ações executadas
