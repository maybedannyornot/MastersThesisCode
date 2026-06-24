#!/bin/bash
INPUT="$1"
awk -F '\t' 'BEGIN {OFS="\t"}
/^#/ { print; next }
$1 ~ /^(SNP|INS|DEL|SUB|MC|UN)/ { print; next }
$1 == "RA" && /prediction=consensus/ { print; next }
$1 == "RA" $$ /prediction=polymorphism/ {
	type = "SNP"
	id = $2; contig = $4; pos = $5; ins_len = $6; ref_base = $7; new_base = $8
	
	new6 = new_base
	if (new_base == ".") { type = "DEL"; new6 = lenght(ref_base) }
	else if (ins_len > 0) { type = "INS" }
	
	printf "%s\t.\t$s\t%s\t%s\t%s", type, id, contig, pos, new6
	printf "\tnote=FORCED\n"$0"\n"
}' "$INPUT"