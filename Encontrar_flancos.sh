#!/bin/bash

# --- Configurações de Caminhos ---
GENOMA_REF="/home/lucas/Projeto_RNAses/Genoma_de_referência_C.canephora/GCA_036785865.1_ASM3678586v1_genomic.fna"
RESULTADO="flancos_extraidos.fasta"

# --- Configurações das Coordenadas ---
SCAFFOLD="CM071914.1"          # Nome do scaffold/cromossomo no FASTA
COORD_INICIO=6770018           # Posição inicial do alinhamento no genoma
TAMANHO_SEQ=21                 # Tamanho da sequência query (CIGAR 21M)
FITA="-"                       # Fita do alinhamento: "+" ou "-"
FLANCOS=100                    # Número de nucleotídeos a extrair em cada direção

# --- Cálculo das Regiões ---
COORD_FIM=$((COORD_INICIO + TAMANHO_SEQ - 1))

if [ "$FITA" = "+" ]; then
    # Fita forward: montante = antes do início, jusante = depois do fim
    INICIO_MONTANTE=$((COORD_INICIO - FLANCOS))
    FIM_MONTANTE=$((COORD_INICIO - 1))
    INICIO_JUSANTE=$((COORD_FIM + 1))
    FIM_JUSANTE=$((COORD_FIM + FLANCOS))
else
    # Fita reversa: montante biológico = depois do fim, jusante = antes do início
    INICIO_MONTANTE=$((COORD_FIM + 1))
    FIM_MONTANTE=$((COORD_FIM + FLANCOS))
    INICIO_JUSANTE=$((COORD_INICIO - FLANCOS))
    FIM_JUSANTE=$((COORD_INICIO - 1))
fi

# --- Passo 1: Indexação ---
if [ ! -f "${GENOMA_REF}.fai" ]; then
    echo "Indexando o genoma de referência..."
    samtools faidx $GENOMA_REF
else
    echo "Índice do genoma já encontrado."
fi

# --- Passo 2: Extração a Montante ---
echo "Extraindo $FLANCOS nucleotídeos a montante da sequência (fita $FITA)..."
samtools faidx $GENOMA_REF \
    ${SCAFFOLD}:${INICIO_MONTANTE}-${FIM_MONTANTE} \
    > $RESULTADO

# --- Passo 3: Extração a Jusante ---
echo "Extraindo $FLANCOS nucleotídeos a jusante da sequência (fita $FITA)..."
samtools faidx $GENOMA_REF \
    ${SCAFFOLD}:${INICIO_JUSANTE}-${FIM_JUSANTE} \
    >> $RESULTADO

# --- Passo 4: Exibição no Terminal ---
echo "Processo concluído. O arquivo gerado foi: $RESULTADO"
echo ""
echo "======================================================="
echo " RESULTADOS: FLANCOS EXTRAÍDOS"
echo "======================================================="
awk '/^>/ {
    if (seq != "") print seq;
    printf "\n%-20s %s\n%-20s ", "REGIÃO:", $0, "SEQUÊNCIA:";
    seq = ""
} !/^>/ {
    seq = seq $0
} END {
    if (seq != "") print seq
}' $RESULTADO
echo ""
echo "======================================================="
