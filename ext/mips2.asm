.data
vrai_str: .asciiz "vrai"
faux_str: .asciiz "faux"
msg_modulo_zero: .asciiz "ERREUR: Division par zéro\n"
erreur_div_zero: .asciiz "ERREUR: Division par zéro\n"
.text
main:
# Appel fonction : fonc
# Évaluation du paramètre 2
li $v0 , 42    #mettre la valeur 42 dans le registre $v0
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 1
li $v0 , 3    #mettre la valeur 3 dans le registre $v0
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Sauvegarde de $ra
addi $sp, $sp, -4
sw $ra, 0($sp)
jal fonc_2
# Restauration de $ra
lw $ra, 0($sp)
addi $sp, $sp, 4
# Nettoyage des paramètres de la pile
addi $sp, $sp, 8
move $a0, $v0   
li $v0, 1
syscall

# Appel fonction : fonc
# Évaluation du paramètre 3
li $v0 , 0    #mettre la valeur 0 dans le registre $v0
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 2
li $v0 , 0    # Stocker la valeur booléenne dans $v0
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 1
li $v0 , 15    #mettre la valeur 15 dans le registre $v0
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Sauvegarde de $ra
addi $sp, $sp, -4
sw $ra, 0($sp)
jal fonc_3
# Restauration de $ra
lw $ra, 0($sp)
addi $sp, $sp, 4
# Nettoyage des paramètres de la pile
addi $sp, $sp, 12
move $a0, $v0  
beq $a0, $zero, faux_label_etiquetteUnique2
la $a0, vrai_str
j print_bool_etiquetteUnique3
faux_label_etiquetteUnique2:
la $a0, faux_str
print_bool_etiquetteUnique3:
li $v0, 4
syscall

li $v0, 10
syscall

# ----- Fonction : fonc_2 -----
fonc_2:
# Début de la fonction fonc#2
	addi $sp, $sp, -8
	sw $ra, 4($sp)
	sw $s7, 0($sp)
	move $s7, $sp
	addi $sp, $sp, -24   # Réserver variables locales
	lw $v0, 12($s7)   # Paramètre var1
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 2    #mettre la valeur 2 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	addi $sp, $sp, 24   # Libération zone variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

	addi $sp, $sp, 24   # Libération variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

# ----- Fonction : fonc_3 -----
fonc_3:
# Début de la fonction fonc#3
	addi $sp, $sp, -8
	sw $ra, 4($sp)
	sw $s7, 0($sp)
	move $s7, $sp
	addi $sp, $sp, -36   # Réserver variables locales
	lw $v0, 16($s7)   # Paramètre var4
	addi $sp, $sp, 36   # Libération zone variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

	addi $sp, $sp, 36   # Libération variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

