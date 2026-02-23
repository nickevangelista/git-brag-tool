brag() {
    # 1. Pega a data de hoje no formato DD.MM.YYYY
    HOJE=$(date +"%d.%m.%Y")
    
    # 2. Define o caminho da pasta e o nome do arquivo dinâmico
    DIRETORIO="caminho_do_diretorio"
    OBSIDIAN_FILE="$DIRETORIO/projeto - $HOJE.md"
    
    # 3. Garante que o arquivo do dia existe (cria se não existir)
    mkdir -p "$DIRETORIO"
    touch "$OBSIDIAN_FILE"
    
    # 4. Adiciona a mensagem do commit como título
    git log -1 --pretty=format:"### %s%n" >> "$OBSIDIAN_FILE"
    
    # 5. Abre o bloco de código diff no Markdown
    echo '```diff' >> "$OBSIDIAN_FILE"
    
    # 6. Pega as mudanças exatas do último commit
    git show HEAD --format="" >> "$OBSIDIAN_FILE"
    
    # 7. Fecha o bloco de código e adiciona um divisor para organização
    echo '```' >> "$OBSIDIAN_FILE"
    echo -e "\n---\n" >> "$OBSIDIAN_FILE"
    
    echo "✅ Alterações salvas em: projeto - $HOJE.md"
}
