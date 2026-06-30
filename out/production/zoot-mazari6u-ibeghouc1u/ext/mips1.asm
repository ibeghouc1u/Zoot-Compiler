.data
etiquetteUnique0: .asciiz "P3\n"
etiquetteUnique1: .asciiz " "
etiquetteUnique2: .asciiz "\n255\n"
etiquetteUnique3: .asciiz " "
etiquetteUnique4: .asciiz " "
etiquetteUnique5: .asciiz "\n"
vrai_str: .asciiz "vrai"
faux_str: .asciiz "faux"
msg_modulo_zero: .asciiz "ERREUR: Division par zéro\n"
erreur_div_zero: .asciiz "ERREUR: Division par zéro\n"
box1colg: .word 0
sph2colb: .word 0
box2colr: .word 0
sph3r: .word 0
pointx: .word 0
box1colb: .word 0
pointy: .word 0
sph2colg: .word 0
pointz: .word 0
shift: .word 0
sph2cz: .word 0
sph2cy: .word 0
sph2cx: .word 0
sph3colr: .word 0
rand: .word 0
sph2colr: .word 0
box2colb: .word 0
box1colr: .word 0
box2colg: .word 0
sph3colg: .word 0
box2maxx: .word 0
box1minz: .word 0
box2maxy: .word 0
sph3colb: .word 0
box2maxz: .word 0
box1minx: .word 0
height: .word 0
box1miny: .word 0
normalx: .word 0
normaly: .word 0
normalz: .word 0
rayorgz: .word 0
rays: .word 0
sph1r: .word 0
sph3cz: .word 0
sph3cy: .word 0
sph1cz: .word 0
sph3cx: .word 0
tmp3: .word 0
sph1cy: .word 0
tmp4: .word 0
sph1cx: .word 0
tmp1: .word 0
tmp2: .word 0
raydirx: .word 0
colorr: .word 0
raydiry: .word 0
raydirz: .word 0
rayorgy: .word 0
rayorgx: .word 0
colorg: .word 0
colorb: .word 0
sph1colr: .word 0
sph2r: .word 0
i: .word 0
box1maxy: .word 0
j: .word 0
box1maxx: .word 0
k: .word 0
coloraccr: .word 0
box1maxz: .word 0
box2minx: .word 0
box2miny: .word 0
box2minz: .word 0
coloraccg: .word 0
sph1colb: .word 0
sph1colg: .word 0
width: .word 0
coloraccb: .word 0
.text
main:
move $s7, $sp
addi $sp, $sp, -276   # Réserver 276 octets pour les variables
li $v0 , 2048    #mettre la valeur 2048 dans le registre $v0
	la $t0, shift   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 1337    #mettre la valeur 1337 dans le registre $v0
	la $t0, rand   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 320    #mettre la valeur 320 dans le registre $v0
	la $t0, width   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 240    #mettre la valeur 240 dans le registre $v0
	la $t0, height   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 10    #mettre la valeur 10 dans le registre $v0
	la $t0, rays   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 3    #mettre la valeur 3 dans le registre $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
	la $t0, box1minx   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 4    #mettre la valeur 4 dans le registre $v0
neg $v0, $v0 
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
	la $t0, box1miny   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 11    #mettre la valeur 11 dans le registre $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
	la $t0, box1minz   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 7    #mettre la valeur 7 dans le registre $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
	la $t0, box1maxx   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 2    #mettre la valeur 2 dans le registre $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
	la $t0, box1maxy   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 13    #mettre la valeur 13 dans le registre $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
	la $t0, box1maxz   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 102    #mettre la valeur 102 dans le registre $v0
	la $t0, box1colr   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 179    #mettre la valeur 179 dans le registre $v0
	la $t0, box1colg   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 255    #mettre la valeur 255 dans le registre $v0
	la $t0, box1colb   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 0    #mettre la valeur 0 dans le registre $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
	la $t0, box2minx   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 2    #mettre la valeur 2 dans le registre $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
	la $t0, box2miny   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 6    #mettre la valeur 6 dans le registre $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
	la $t0, box2minz   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 11    #mettre la valeur 11 dans le registre $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
	la $t0, box2maxx   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 23    #mettre la valeur 23 dans le registre $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 10    #mettre la valeur 10 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	la $t0, box2maxy   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 16    #mettre la valeur 16 dans le registre $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
	la $t0, box2maxz   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 179    #mettre la valeur 179 dans le registre $v0
	la $t0, box2colr   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 179    #mettre la valeur 179 dans le registre $v0
	la $t0, box2colg   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 102    #mettre la valeur 102 dans le registre $v0
	la $t0, box2colb   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 6    #mettre la valeur 6 dans le registre $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
	la $t0, sph1cx   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 0    #mettre la valeur 0 dans le registre $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
	la $t0, sph1cy   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 7    #mettre la valeur 7 dans le registre $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
	la $t0, sph1cz   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 2    #mettre la valeur 2 dans le registre $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
	la $t0, sph1r   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 255    #mettre la valeur 255 dans le registre $v0
	la $t0, sph1colr   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 102    #mettre la valeur 102 dans le registre $v0
	la $t0, sph1colg   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 153    #mettre la valeur 153 dans le registre $v0
	la $t0, sph1colb   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 28    #mettre la valeur 28 dans le registre $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 10    #mettre la valeur 10 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	la $t0, sph2cx   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 11    #mettre la valeur 11 dans le registre $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 10    #mettre la valeur 10 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	la $t0, sph2cy   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 7    #mettre la valeur 7 dans le registre $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
	la $t0, sph2cz   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 9    #mettre la valeur 9 dans le registre $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 10    #mettre la valeur 10 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	la $t0, sph2r   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 255    #mettre la valeur 255 dans le registre $v0
	la $t0, sph2colr   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 255    #mettre la valeur 255 dans le registre $v0
	la $t0, sph2colg   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 77    #mettre la valeur 77 dans le registre $v0
	la $t0, sph2colb   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 5    #mettre la valeur 5 dans le registre $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
	la $t0, sph3cx   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 10    #mettre la valeur 10 dans le registre $v0
neg $v0, $v0 
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
	la $t0, sph3cy   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 7    #mettre la valeur 7 dans le registre $v0
neg $v0, $v0 
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
	la $t0, sph3cz   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 8    #mettre la valeur 8 dans le registre $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
	la $t0, sph3r   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 255    #mettre la valeur 255 dans le registre $v0
	la $t0, sph3colr   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 255    #mettre la valeur 255 dans le registre $v0
	la $t0, sph3colg   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 255    #mettre la valeur 255 dans le registre $v0
	la $t0, sph3colb   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

la $v0, etiquetteUnique0
la $a0, etiquetteUnique0   # Affichage chaîne
li $v0, 4
syscall

lw $v0, width   # Chargement variable globale
move $a0, $v0   # Affichage entier
li $v0, 1
syscall

la $v0, etiquetteUnique1
la $a0, etiquetteUnique1   # Affichage chaîne
li $v0, 4
syscall

lw $v0, height   # Chargement variable globale
move $a0, $v0   # Affichage entier
li $v0, 1
syscall

la $v0, etiquetteUnique2
la $a0, etiquetteUnique2   # Affichage chaîne
li $v0, 4
syscall

li $v0 , 0    #mettre la valeur 0 dans le registre $v0
	la $t0, i   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

debut_boucle_390:
li $v0 , 0    #mettre la valeur 0 dans le registre $v0
	la $t0, j   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

debut_boucle_387:
li $v0 , 0    #mettre la valeur 0 dans le registre $v0
	la $t0, coloraccr   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 0    #mettre la valeur 0 dans le registre $v0
	la $t0, coloraccg   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 0    #mettre la valeur 0 dans le registre $v0
	la $t0, coloraccb   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 0    #mettre la valeur 0 dans le registre $v0
	la $t0, k   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

debut_boucle_378:
li $v0 , 255    #mettre la valeur 255 dans le registre $v0
	la $t0, colorr   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 255    #mettre la valeur 255 dans le registre $v0
	la $t0, colorg   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 255    #mettre la valeur 255 dans le registre $v0
	la $t0, colorb   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 0    #mettre la valeur 0 dans le registre $v0
	la $t0, rayorgx   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 0    #mettre la valeur 0 dans le registre $v0
	la $t0, rayorgy   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 0    #mettre la valeur 0 dans le registre $v0
	la $t0, rayorgz   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, j   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, width   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 2    #mettre la valeur 2 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
	la $t0, raydirx   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, i   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, height   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 2    #mettre la valeur 2 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
	la $t0, raydiry   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 250    #mettre la valeur 250 dans le registre $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
	la $t0, raydirz   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, raydirx   # Chargement variable globale
	la $t0, tmp1   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, raydirz   # Chargement variable globale
	la $t0, tmp3   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, tmp1   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
li $v0 , 866    #mettre la valeur 866 dans le registre $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 1000    #mettre la valeur 1000 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, tmp3   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
li $v0 , 5    #mettre la valeur 5 dans le registre $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 10    #mettre la valeur 10 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	la $t0, raydirx   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, tmp1   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
li $v0 , 5    #mettre la valeur 5 dans le registre $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
neg $v0, $v0 
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 10    #mettre la valeur 10 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, tmp3   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
li $v0 , 866    #mettre la valeur 866 dans le registre $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 1000    #mettre la valeur 1000 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	la $t0, raydirz   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, raydirx   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, raydirz   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	la $t0, raydirx   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, raydiry   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, raydirz   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	la $t0, raydiry   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, raydirz   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, raydirz   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	la $t0, raydirz   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

# Appel fonction : sqrt
# Évaluation du paramètre 1
lw $v0, raydirx   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, raydirx   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, raydiry   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, raydiry   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, raydirz   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, raydirz   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Sauvegarde de $ra
addi $sp, $sp, -4
sw $ra, 0($sp)
jal sqrt_1
# Restauration de $ra
lw $ra, 0($sp)
addi $sp, $sp, 4
# Nettoyage des paramètres de la pile
addi $sp, $sp, 4
	la $t0, tmp1   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, raydirx   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, tmp1   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	la $t0, raydirx   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, raydiry   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, tmp1   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	la $t0, raydiry   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, raydirz   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, tmp1   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	la $t0, raydirz   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

# Appel fonction : trace
# Évaluation du paramètre 1
li $v0 , 0    #mettre la valeur 0 dans le registre $v0
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Sauvegarde de $ra
addi $sp, $sp, -4
sw $ra, 0($sp)
jal trace_1
# Restauration de $ra
lw $ra, 0($sp)
addi $sp, $sp, 4
# Nettoyage des paramètres de la pile
addi $sp, $sp, 4
	la $t0, tmp1   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, coloraccr   # Chargement variable globale
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, colorr   # Chargement variable globale
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	la $t0, coloraccr   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, coloraccg   # Chargement variable globale
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, colorg   # Chargement variable globale
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	la $t0, coloraccg   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, coloraccb   # Chargement variable globale
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, colorb   # Chargement variable globale
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	la $t0, coloraccb   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, k   # Chargement variable globale
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
li $v0 , 1    #mettre la valeur 1 dans le registre $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	la $t0, k   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, k   # Chargement variable globale
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)
lw $v0, rays   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sge $v0, $t1, $v0 
bne $v0, $zero, fin_boucle_378   # Si condition vraie, sortir
j debut_boucle_378
fin_boucle_378:

lw $v0, coloraccr   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, rays   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	la $t0, colorr   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, coloraccg   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, rays   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	la $t0, colorg   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, coloraccb   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, rays   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	la $t0, colorb   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, colorr   # Chargement variable globale
move $a0, $v0   # Affichage entier
li $v0, 1
syscall

la $v0, etiquetteUnique3
la $a0, etiquetteUnique3   # Affichage chaîne
li $v0, 4
syscall

lw $v0, colorg   # Chargement variable globale
move $a0, $v0   # Affichage entier
li $v0, 1
syscall

la $v0, etiquetteUnique4
la $a0, etiquetteUnique4   # Affichage chaîne
li $v0, 4
syscall

lw $v0, colorb   # Chargement variable globale
move $a0, $v0   # Affichage entier
li $v0, 1
syscall

la $v0, etiquetteUnique5
la $a0, etiquetteUnique5   # Affichage chaîne
li $v0, 4
syscall

lw $v0, j   # Chargement variable globale
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
li $v0 , 1    #mettre la valeur 1 dans le registre $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	la $t0, j   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, j   # Chargement variable globale
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)
lw $v0, width   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sge $v0, $t1, $v0 
bne $v0, $zero, fin_boucle_387   # Si condition vraie, sortir
j debut_boucle_387
fin_boucle_387:

lw $v0, i   # Chargement variable globale
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
li $v0 , 1    #mettre la valeur 1 dans le registre $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	la $t0, i   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, i   # Chargement variable globale
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)
lw $v0, height   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sge $v0, $t1, $v0 
bne $v0, $zero, fin_boucle_390   # Si condition vraie, sortir
j debut_boucle_390
fin_boucle_390:

addi $sp, $sp, 276   # Libérer l'espace réservé
li $v0, 10
syscall

# ----- Fonction : sqrt_1 -----
sqrt_1:
# Début de la fonction sqrt#1
	addi $sp, $sp, -8
	sw $ra, 4($sp)
	sw $s7, 0($sp)
	move $s7, $sp
	addi $sp, $sp, -24   # Réserver variables locales
lw $v0, 12($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
li $v0 , 2147483647    #mettre la valeur 2147483647 dans le registre $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4
sgt $v0, $t1, $v0   # Mettre  1 si gauche > droite, sinon 0
beq $v0, $zero, sinon_58   # Si condition fausse, aller à sinon
li $v0 , 2    #mettre la valeur 2 dans le registre $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
# Appel fonction : sqrt
# Évaluation du paramètre 1
lw $v0, 12($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 4    #mettre la valeur 4 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Sauvegarde de $ra
addi $sp, $sp, -4
sw $ra, 0($sp)
jal sqrt_1
# Restauration de $ra
lw $ra, 0($sp)
addi $sp, $sp, 4
# Nettoyage des paramètres de la pile
addi $sp, $sp, 4
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
	addi $sp, $sp, 24   # Libération zone variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

sinon_58:
finsi_58:

lw $v0, shift   # Chargement variable globale
	sw $v0, -8($s7)   # Stocker dans la pile (variable locale x)

lw $v0, 12($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
	sw $v0, -12($s7)   # Stocker dans la pile (variable locale none)

debut_boucle_0:
lw $v0, -8($s7)   # Chargement variable locale/paramètre
	sw $v0, -4($s7)   # Stocker dans la pile (variable locale xold)

lw $v0, -8($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, -12($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, -8($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 2    #mettre la valeur 2 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	sw $v0, -8($s7)   # Stocker dans la pile (variable locale x)

# Appel fonction : abs
# Évaluation du paramètre 1
lw $v0, -8($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, -4($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Sauvegarde de $ra
addi $sp, $sp, -4
sw $ra, 0($sp)
jal abs_1
# Restauration de $ra
lw $ra, 0($sp)
addi $sp, $sp, 4
# Nettoyage des paramètres de la pile
addi $sp, $sp, 4
addi $sp, $sp, -4 
sw $v0, 0($sp)  
li $v0 , 1    #mettre la valeur 1 dans le registre $v0
lw $t1, 0($sp)   
addi $sp, $sp, 4     # Libérer la place
sle $v0, $t1, $v0   # Met 1 si gauche <= droite, sinon 0
beq $v0, $zero, sinon_66   # Si condition fausse, aller à sinon
lw $v0, -8($s7)   # Chargement variable locale/paramètre
	addi $sp, $sp, 24   # Libération zone variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

sinon_66:
finsi_66:

li $v0 , 0    # Stocker la valeur booléenne dans $v0
bne $v0, $zero, fin_boucle_0   # Si condition vraie, sortir
j debut_boucle_0
fin_boucle_0:

	addi $sp, $sp, 24   # Libération variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

# ----- Fonction : abs_1 -----
abs_1:
# Début de la fonction abs#1
	addi $sp, $sp, -8
	sw $ra, 4($sp)
	sw $s7, 0($sp)
	move $s7, $sp
	addi $sp, $sp, -12   # Réserver variables locales
lw $v0, 12($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp)  
li $v0 , 0    #mettre la valeur 0 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
slt $v0, $t1, $v0 
move $a0, $v0 
beq $v0, $zero, sinon_75   # Si condition fausse, aller à sinon
lw $v0, 12($s7)   # Chargement variable locale/paramètre
neg $v0, $v0 
	addi $sp, $sp, 12   # Libération zone variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

sinon_75:
finsi_75:

lw $v0, 12($s7)   # Chargement variable locale/paramètre
	addi $sp, $sp, 12   # Libération zone variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

	addi $sp, $sp, 12   # Libération variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

# ----- Fonction : rand1_0 -----
rand1_0:
# Début de la fonction rand1#0
	addi $sp, $sp, -8
	sw $ra, 4($sp)
	sw $s7, 0($sp)
	move $s7, $sp
	addi $sp, $sp, -4   # Réserver variables locales
lw $v0, rand   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
li $v0 , 25173    #mettre la valeur 25173 dans le registre $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
li $v0 , 13849    #mettre la valeur 13849 dans le registre $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
addi $sp, $sp, -4
sw $v0, 0($sp)
li $v0 , 65536    #mettre la valeur 65536 dans le registre $v0
beq $v0, $zero, etiquetteUnique28
lw $t1, 0($sp)
addi $sp, $sp, 4
div $t1, $v0 
mfhi $v0 
j etiquetteUnique29
etiquetteUnique28:
li $v0, 4
la $a0, msg_modulo_zero
syscall
li $v0, 10
syscall
etiquetteUnique29:
	la $t0, rand   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, rand   # Chargement variable globale
	addi $sp, $sp, 4   # Libération zone variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

	addi $sp, $sp, 4   # Libération variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

# ----- Fonction : rndnrm_0 -----
rndnrm_0:
# Début de la fonction rndnrm#0
	addi $sp, $sp, -8
	sw $ra, 4($sp)
	sw $s7, 0($sp)
	move $s7, $sp
# Appel fonction : rand1
# Sauvegarde de $ra
addi $sp, $sp, -4
sw $ra, 0($sp)
jal rand1_0
# Restauration de $ra
lw $ra, 0($sp)
addi $sp, $sp, 4
addi $sp, $sp, -4 
sw $v0, 0($sp)
li $v0 , 2    #mettre la valeur 2 dans le registre $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 65536    #mettre la valeur 65536 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

# ----- Fonction : pointinsiderectangle_6 -----
pointinsiderectangle_6:
# Début de la fonction pointinsiderectangle#6
	addi $sp, $sp, -8
	sw $ra, 4($sp)
	sw $s7, 0($sp)
	move $s7, $sp
	addi $sp, $sp, -72   # Réserver variables locales
lw $v0, 12($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)
lw $v0, 20($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)
addi $sp, $sp, 4
sge $v0, $t1, $v0 
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, 12($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp)  
lw $v0, 28($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)   
addi $sp, $sp, 4     # Libérer la place
sle $v0, $t1, $v0   # Met 1 si gauche <= droite, sinon 0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
and $v0, $t1, $v0 
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, 16($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)
lw $v0, 24($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)
addi $sp, $sp, 4
sge $v0, $t1, $v0 
lw $t1, 0($sp) 
addi $sp, $sp, 4 
and $v0, $t1, $v0 
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, 16($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp)  
lw $v0, 32($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)   
addi $sp, $sp, 4     # Libérer la place
sle $v0, $t1, $v0   # Met 1 si gauche <= droite, sinon 0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
and $v0, $t1, $v0 
	addi $sp, $sp, 72   # Libération zone variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

	addi $sp, $sp, 72   # Libération variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

# ----- Fonction : rayboxintersect_6 -----
rayboxintersect_6:
# Début de la fonction rayboxintersect#6
	addi $sp, $sp, -8
	sw $ra, 4($sp)
	sw $s7, 0($sp)
	move $s7, $sp
	addi $sp, $sp, -80   # Réserver variables locales
li $v0 , 0    #mettre la valeur 0 dans le registre $v0
	la $t0, normalx   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 0    #mettre la valeur 0 dans le registre $v0
	la $t0, normaly   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 0    #mettre la valeur 0 dans le registre $v0
	la $t0, normalz   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, raydirx   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 0    #mettre la valeur 0 dans le registre $v0
lw $t1, 0($sp)  
addi $sp, $sp, 4 
sne $v0, $t1, $v0 
beq $v0, $zero, sinon_108   # Si condition fausse, aller à sinon
lw $v0, raydirx   # Chargement variable globale
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
li $v0 , 0    #mettre la valeur 0 dans le registre $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4
sgt $v0, $t1, $v0   # Mettre  1 si gauche > droite, sinon 0
beq $v0, $zero, sinon_109   # Si condition fausse, aller à sinon
lw $v0, 12($s7)   # Chargement variable locale/paramètre
	sw $v0, -4($s7)   # Stocker dans la pile (variable locale side)

lw $v0, shift   # Chargement variable globale
neg $v0, $v0 
	la $t0, normalx   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

j finsi_109   # Sauter à la fin de la condition
sinon_109:
lw $v0, 24($s7)   # Chargement variable locale/paramètre
	sw $v0, -4($s7)   # Stocker dans la pile (variable locale side)

lw $v0, shift   # Chargement variable globale
	la $t0, normalx   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

finsi_109:

lw $v0, -4($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgx   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, raydirx   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	sw $v0, -8($s7)   # Stocker dans la pile (variable locale d)

lw $v0, -8($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, shift   # Chargement variable globale
neg $v0, $v0 
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 512    #mettre la valeur 512 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4
sgt $v0, $t1, $v0   # Mettre  1 si gauche > droite, sinon 0
beq $v0, $zero, sinon_117   # Si condition fausse, aller à sinon
lw $v0, rayorgx   # Chargement variable globale
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, raydirx   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, -8($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	la $t0, pointx   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, rayorgy   # Chargement variable globale
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, raydiry   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, -8($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	la $t0, pointy   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, rayorgz   # Chargement variable globale
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, raydirz   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, -8($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	la $t0, pointz   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

# Appel fonction : pointinsiderectangle
# Évaluation du paramètre 6
lw $v0, 32($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 5
lw $v0, 28($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 4
lw $v0, 20($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 3
lw $v0, 16($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 2
lw $v0, pointz   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 1
lw $v0, pointy   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Sauvegarde de $ra
addi $sp, $sp, -4
sw $ra, 0($sp)
jal pointinsiderectangle_6
# Restauration de $ra
lw $ra, 0($sp)
addi $sp, $sp, 4
# Nettoyage des paramètres de la pile
addi $sp, $sp, 24
beq $v0, $zero, sinon_121   # Si condition fausse, aller à sinon
li $v0 , 1    # Stocker la valeur booléenne dans $v0
	addi $sp, $sp, 80   # Libération zone variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

sinon_121:
finsi_121:

sinon_117:
finsi_117:

sinon_108:
finsi_108:

li $v0 , 0    #mettre la valeur 0 dans le registre $v0
	la $t0, normalx   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 0    #mettre la valeur 0 dans le registre $v0
	la $t0, normaly   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 0    #mettre la valeur 0 dans le registre $v0
	la $t0, normalz   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, raydiry   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 0    #mettre la valeur 0 dans le registre $v0
lw $t1, 0($sp)  
addi $sp, $sp, 4 
sne $v0, $t1, $v0 
beq $v0, $zero, sinon_127   # Si condition fausse, aller à sinon
lw $v0, raydiry   # Chargement variable globale
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
li $v0 , 0    #mettre la valeur 0 dans le registre $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4
sgt $v0, $t1, $v0   # Mettre  1 si gauche > droite, sinon 0
beq $v0, $zero, sinon_128   # Si condition fausse, aller à sinon
lw $v0, 16($s7)   # Chargement variable locale/paramètre
	sw $v0, -4($s7)   # Stocker dans la pile (variable locale side)

lw $v0, shift   # Chargement variable globale
neg $v0, $v0 
	la $t0, normaly   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

j finsi_128   # Sauter à la fin de la condition
sinon_128:
lw $v0, 28($s7)   # Chargement variable locale/paramètre
	sw $v0, -4($s7)   # Stocker dans la pile (variable locale side)

lw $v0, shift   # Chargement variable globale
	la $t0, normaly   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

finsi_128:

lw $v0, -4($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgy   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, raydiry   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	sw $v0, -8($s7)   # Stocker dans la pile (variable locale d)

lw $v0, -8($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, shift   # Chargement variable globale
neg $v0, $v0 
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 512    #mettre la valeur 512 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4
sgt $v0, $t1, $v0   # Mettre  1 si gauche > droite, sinon 0
beq $v0, $zero, sinon_136   # Si condition fausse, aller à sinon
lw $v0, rayorgx   # Chargement variable globale
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, raydirx   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, -8($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	la $t0, pointx   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, rayorgy   # Chargement variable globale
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, raydiry   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, -8($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	la $t0, pointy   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, rayorgz   # Chargement variable globale
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, raydirz   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, -8($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	la $t0, pointz   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

# Appel fonction : pointinsiderectangle
# Évaluation du paramètre 6
lw $v0, 32($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 5
lw $v0, 24($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 4
lw $v0, 20($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 3
lw $v0, 12($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 2
lw $v0, pointz   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 1
lw $v0, pointx   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Sauvegarde de $ra
addi $sp, $sp, -4
sw $ra, 0($sp)
jal pointinsiderectangle_6
# Restauration de $ra
lw $ra, 0($sp)
addi $sp, $sp, 4
# Nettoyage des paramètres de la pile
addi $sp, $sp, 24
beq $v0, $zero, sinon_140   # Si condition fausse, aller à sinon
li $v0 , 1    # Stocker la valeur booléenne dans $v0
	addi $sp, $sp, 80   # Libération zone variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

sinon_140:
finsi_140:

sinon_136:
finsi_136:

sinon_127:
finsi_127:

li $v0 , 0    #mettre la valeur 0 dans le registre $v0
	la $t0, normalx   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 0    #mettre la valeur 0 dans le registre $v0
	la $t0, normaly   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 0    #mettre la valeur 0 dans le registre $v0
	la $t0, normalz   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, raydirz   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 0    #mettre la valeur 0 dans le registre $v0
lw $t1, 0($sp)  
addi $sp, $sp, 4 
sne $v0, $t1, $v0 
beq $v0, $zero, sinon_146   # Si condition fausse, aller à sinon
lw $v0, raydirz   # Chargement variable globale
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
li $v0 , 0    #mettre la valeur 0 dans le registre $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4
sgt $v0, $t1, $v0   # Mettre  1 si gauche > droite, sinon 0
beq $v0, $zero, sinon_147   # Si condition fausse, aller à sinon
lw $v0, 20($s7)   # Chargement variable locale/paramètre
	sw $v0, -4($s7)   # Stocker dans la pile (variable locale side)

lw $v0, shift   # Chargement variable globale
neg $v0, $v0 
	la $t0, normalz   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

j finsi_147   # Sauter à la fin de la condition
sinon_147:
lw $v0, 32($s7)   # Chargement variable locale/paramètre
	sw $v0, -4($s7)   # Stocker dans la pile (variable locale side)

lw $v0, shift   # Chargement variable globale
	la $t0, normalz   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

finsi_147:

lw $v0, -4($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgz   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, raydirz   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	sw $v0, -8($s7)   # Stocker dans la pile (variable locale d)

lw $v0, -8($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, shift   # Chargement variable globale
neg $v0, $v0 
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 512    #mettre la valeur 512 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4
sgt $v0, $t1, $v0   # Mettre  1 si gauche > droite, sinon 0
beq $v0, $zero, sinon_155   # Si condition fausse, aller à sinon
lw $v0, rayorgx   # Chargement variable globale
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, raydirx   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, -8($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	la $t0, pointx   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, rayorgy   # Chargement variable globale
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, raydiry   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, -8($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	la $t0, pointy   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, rayorgz   # Chargement variable globale
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, raydirz   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, -8($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	la $t0, pointz   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

# Appel fonction : pointinsiderectangle
# Évaluation du paramètre 6
lw $v0, 28($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 5
lw $v0, 24($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 4
lw $v0, 16($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 3
lw $v0, 12($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 2
lw $v0, pointy   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 1
lw $v0, pointx   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Sauvegarde de $ra
addi $sp, $sp, -4
sw $ra, 0($sp)
jal pointinsiderectangle_6
# Restauration de $ra
lw $ra, 0($sp)
addi $sp, $sp, 4
# Nettoyage des paramètres de la pile
addi $sp, $sp, 24
beq $v0, $zero, sinon_159   # Si condition fausse, aller à sinon
li $v0 , 1    # Stocker la valeur booléenne dans $v0
	addi $sp, $sp, 80   # Libération zone variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

sinon_159:
finsi_159:

sinon_155:
finsi_155:

sinon_146:
finsi_146:

li $v0 , 0    # Stocker la valeur booléenne dans $v0
	addi $sp, $sp, 80   # Libération zone variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

	addi $sp, $sp, 80   # Libération variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

# ----- Fonction : raysphereintersect_4 -----
raysphereintersect_4:
# Début de la fonction raysphereintersect#4
	addi $sp, $sp, -8
	sw $ra, 4($sp)
	sw $s7, 0($sp)
	move $s7, $sp
	addi $sp, $sp, -72   # Réserver variables locales
lw $v0, 12($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgx   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
	sw $v0, -20($s7)   # Stocker dans la pile (variable locale displacementx)

lw $v0, 16($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgy   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
	sw $v0, -12($s7)   # Stocker dans la pile (variable locale displacementy)

lw $v0, 20($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgz   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
	sw $v0, -8($s7)   # Stocker dans la pile (variable locale displacementz)

lw $v0, -20($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, raydirx   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, -12($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, raydiry   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, -8($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, raydirz   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	sw $v0, -16($s7)   # Stocker dans la pile (variable locale proj)

lw $v0, 24($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, 24($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, -16($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, -16($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, -20($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, -20($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, -12($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, -12($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, -8($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, -8($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
	sw $v0, -4($s7)   # Stocker dans la pile (variable locale discriminant)

lw $v0, -4($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp)  
li $v0 , 0    #mettre la valeur 0 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
slt $v0, $t1, $v0 
move $a0, $v0 
beq $v0, $zero, sinon_180   # Si condition fausse, aller à sinon
li $v0 , 0    # Stocker la valeur booléenne dans $v0
	addi $sp, $sp, 72   # Libération zone variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

sinon_180:
finsi_180:

lw $v0, -16($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp) 
# Appel fonction : sqrt
# Évaluation du paramètre 1
lw $v0, -4($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Sauvegarde de $ra
addi $sp, $sp, -4
sw $ra, 0($sp)
jal sqrt_1
# Restauration de $ra
lw $ra, 0($sp)
addi $sp, $sp, 4
# Nettoyage des paramètres de la pile
addi $sp, $sp, 4
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
	sw $v0, -24($s7)   # Stocker dans la pile (variable locale factor)

lw $v0, -24($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp)  
li $v0 , 0    #mettre la valeur 0 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
slt $v0, $t1, $v0 
move $a0, $v0 
beq $v0, $zero, sinon_182   # Si condition fausse, aller à sinon
li $v0 , 0    # Stocker la valeur booléenne dans $v0
	addi $sp, $sp, 72   # Libération zone variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

sinon_182:
finsi_182:

lw $v0, rayorgx   # Chargement variable globale
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, raydirx   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, -24($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	la $t0, pointx   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, rayorgy   # Chargement variable globale
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, raydiry   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, -24($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	la $t0, pointy   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, rayorgz   # Chargement variable globale
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, raydirz   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, -24($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	la $t0, pointz   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, 12($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, pointx   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, 24($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	la $t0, normalx   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, 16($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, pointy   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, 24($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	la $t0, normaly   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, 20($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, pointz   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, 24($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	la $t0, normalz   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 1    # Stocker la valeur booléenne dans $v0
	addi $sp, $sp, 72   # Libération zone variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

	addi $sp, $sp, 72   # Libération variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

# ----- Fonction : trace_1 -----
trace_1:
# Début de la fonction trace#1
	addi $sp, $sp, -8
	sw $ra, 4($sp)
	sw $s7, 0($sp)
	move $s7, $sp
	addi $sp, $sp, -56   # Réserver variables locales
lw $v0, 12($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
li $v0 , 4    #mettre la valeur 4 dans le registre $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4
sgt $v0, $t1, $v0   # Mettre  1 si gauche > droite, sinon 0
beq $v0, $zero, sinon_200   # Si condition fausse, aller à sinon
lw $v0, colorr   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
li $v0 , 102    #mettre la valeur 102 dans le registre $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 255    #mettre la valeur 255 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	la $t0, colorr   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, colorg   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
li $v0 , 102    #mettre la valeur 102 dans le registre $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 255    #mettre la valeur 255 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	la $t0, colorg   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, colorb   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
li $v0 , 102    #mettre la valeur 102 dans le registre $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 255    #mettre la valeur 255 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	la $t0, colorb   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, 12($s7)   # Chargement variable locale/paramètre
	addi $sp, $sp, 56   # Libération zone variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

sinon_200:
finsi_200:

lw $v0, shift   # Chargement variable globale
neg $v0, $v0 
	sw $v0, -28($s7)   # Stocker dans la pile (variable locale bestdist)

# Appel fonction : rayboxintersect
# Évaluation du paramètre 6
lw $v0, box1maxz   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 5
lw $v0, box1maxy   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 4
lw $v0, box1maxx   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 3
lw $v0, box1minz   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 2
lw $v0, box1miny   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 1
lw $v0, box1minx   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Sauvegarde de $ra
addi $sp, $sp, -4
sw $ra, 0($sp)
jal rayboxintersect_6
# Restauration de $ra
lw $ra, 0($sp)
addi $sp, $sp, 4
# Nettoyage des paramètres de la pile
addi $sp, $sp, 24
beq $v0, $zero, sinon_208   # Si condition fausse, aller à sinon
lw $v0, box1colr   # Chargement variable globale
	sw $v0, -20($s7)   # Stocker dans la pile (variable locale bestcolorr)

lw $v0, box1colg   # Chargement variable globale
	sw $v0, -36($s7)   # Stocker dans la pile (variable locale bestcolorg)

lw $v0, box1colb   # Chargement variable globale
	sw $v0, -24($s7)   # Stocker dans la pile (variable locale bestcolorb)

lw $v0, normalx   # Chargement variable globale
	sw $v0, -4($s7)   # Stocker dans la pile (variable locale bestnormalx)

lw $v0, normaly   # Chargement variable globale
	sw $v0, -16($s7)   # Stocker dans la pile (variable locale bestnormaly)

lw $v0, normalz   # Chargement variable globale
	sw $v0, -12($s7)   # Stocker dans la pile (variable locale bestnormalz)

lw $v0, pointx   # Chargement variable globale
	sw $v0, -44($s7)   # Stocker dans la pile (variable locale bestpointx)

lw $v0, pointy   # Chargement variable globale
	sw $v0, -40($s7)   # Stocker dans la pile (variable locale bestpointy)

lw $v0, pointz   # Chargement variable globale
	sw $v0, -32($s7)   # Stocker dans la pile (variable locale bestpointz)

lw $v0, pointx   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgx   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, pointx   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgx   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, pointy   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgy   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, pointy   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgy   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, pointz   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgz   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, pointz   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgz   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	sw $v0, -28($s7)   # Stocker dans la pile (variable locale bestdist)

sinon_208:
finsi_208:

# Appel fonction : rayboxintersect
# Évaluation du paramètre 6
lw $v0, box2maxz   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 5
lw $v0, box2maxy   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 4
lw $v0, box2maxx   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 3
lw $v0, box2minz   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 2
lw $v0, box2miny   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 1
lw $v0, box2minx   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Sauvegarde de $ra
addi $sp, $sp, -4
sw $ra, 0($sp)
jal rayboxintersect_6
# Restauration de $ra
lw $ra, 0($sp)
addi $sp, $sp, 4
# Nettoyage des paramètres de la pile
addi $sp, $sp, 24
beq $v0, $zero, sinon_221   # Si condition fausse, aller à sinon
lw $v0, pointx   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgx   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, pointx   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgx   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, pointy   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgy   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, pointy   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgy   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, pointz   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgz   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, pointz   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgz   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	sw $v0, -8($s7)   # Stocker dans la pile (variable locale tmpdist)

lw $v0, -8($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp)  
lw $v0, -28($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp) 
addi $sp, $sp, 4 
slt $v0, $t1, $v0 
move $a0, $v0 
addi $sp, $sp, -4
sw $v0, 0($sp)
lw $v0, -28($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp)  
li $v0 , 0    #mettre la valeur 0 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
slt $v0, $t1, $v0 
move $a0, $v0 
lw $t1, 0($sp)
addi $sp, $sp, 4
or $v0, $t1, $v0
beq $v0, $zero, sinon_223   # Si condition fausse, aller à sinon
lw $v0, -8($s7)   # Chargement variable locale/paramètre
	sw $v0, -28($s7)   # Stocker dans la pile (variable locale bestdist)

lw $v0, box2colr   # Chargement variable globale
	sw $v0, -20($s7)   # Stocker dans la pile (variable locale bestcolorr)

lw $v0, box2colg   # Chargement variable globale
	sw $v0, -36($s7)   # Stocker dans la pile (variable locale bestcolorg)

lw $v0, box2colb   # Chargement variable globale
	sw $v0, -24($s7)   # Stocker dans la pile (variable locale bestcolorb)

lw $v0, normalx   # Chargement variable globale
	sw $v0, -4($s7)   # Stocker dans la pile (variable locale bestnormalx)

lw $v0, normaly   # Chargement variable globale
	sw $v0, -16($s7)   # Stocker dans la pile (variable locale bestnormaly)

lw $v0, normalz   # Chargement variable globale
	sw $v0, -12($s7)   # Stocker dans la pile (variable locale bestnormalz)

lw $v0, pointx   # Chargement variable globale
	sw $v0, -44($s7)   # Stocker dans la pile (variable locale bestpointx)

lw $v0, pointy   # Chargement variable globale
	sw $v0, -40($s7)   # Stocker dans la pile (variable locale bestpointy)

lw $v0, pointz   # Chargement variable globale
	sw $v0, -32($s7)   # Stocker dans la pile (variable locale bestpointz)

sinon_223:
finsi_223:

sinon_221:
finsi_221:

# Appel fonction : raysphereintersect
# Évaluation du paramètre 4
lw $v0, sph1r   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 3
lw $v0, sph1cz   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 2
lw $v0, sph1cy   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 1
lw $v0, sph1cx   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Sauvegarde de $ra
addi $sp, $sp, -4
sw $ra, 0($sp)
jal raysphereintersect_4
# Restauration de $ra
lw $ra, 0($sp)
addi $sp, $sp, 4
# Nettoyage des paramètres de la pile
addi $sp, $sp, 16
beq $v0, $zero, sinon_237   # Si condition fausse, aller à sinon
lw $v0, pointx   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgx   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, pointx   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgx   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, pointy   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgy   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, pointy   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgy   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, pointz   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgz   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, pointz   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgz   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	sw $v0, -8($s7)   # Stocker dans la pile (variable locale tmpdist)

lw $v0, -8($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp)  
lw $v0, -28($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp) 
addi $sp, $sp, 4 
slt $v0, $t1, $v0 
move $a0, $v0 
addi $sp, $sp, -4
sw $v0, 0($sp)
lw $v0, -28($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp)  
li $v0 , 0    #mettre la valeur 0 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
slt $v0, $t1, $v0 
move $a0, $v0 
lw $t1, 0($sp)
addi $sp, $sp, 4
or $v0, $t1, $v0
beq $v0, $zero, sinon_239   # Si condition fausse, aller à sinon
lw $v0, -8($s7)   # Chargement variable locale/paramètre
	sw $v0, -28($s7)   # Stocker dans la pile (variable locale bestdist)

lw $v0, sph1colr   # Chargement variable globale
	sw $v0, -20($s7)   # Stocker dans la pile (variable locale bestcolorr)

lw $v0, sph1colg   # Chargement variable globale
	sw $v0, -36($s7)   # Stocker dans la pile (variable locale bestcolorg)

lw $v0, sph1colb   # Chargement variable globale
	sw $v0, -24($s7)   # Stocker dans la pile (variable locale bestcolorb)

lw $v0, normalx   # Chargement variable globale
	sw $v0, -4($s7)   # Stocker dans la pile (variable locale bestnormalx)

lw $v0, normaly   # Chargement variable globale
	sw $v0, -16($s7)   # Stocker dans la pile (variable locale bestnormaly)

lw $v0, normalz   # Chargement variable globale
	sw $v0, -12($s7)   # Stocker dans la pile (variable locale bestnormalz)

lw $v0, pointx   # Chargement variable globale
	sw $v0, -44($s7)   # Stocker dans la pile (variable locale bestpointx)

lw $v0, pointy   # Chargement variable globale
	sw $v0, -40($s7)   # Stocker dans la pile (variable locale bestpointy)

lw $v0, pointz   # Chargement variable globale
	sw $v0, -32($s7)   # Stocker dans la pile (variable locale bestpointz)

sinon_239:
finsi_239:

sinon_237:
finsi_237:

# Appel fonction : raysphereintersect
# Évaluation du paramètre 4
lw $v0, sph2r   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 3
lw $v0, sph2cz   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 2
lw $v0, sph2cy   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 1
lw $v0, sph2cx   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Sauvegarde de $ra
addi $sp, $sp, -4
sw $ra, 0($sp)
jal raysphereintersect_4
# Restauration de $ra
lw $ra, 0($sp)
addi $sp, $sp, 4
# Nettoyage des paramètres de la pile
addi $sp, $sp, 16
beq $v0, $zero, sinon_253   # Si condition fausse, aller à sinon
lw $v0, pointx   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgx   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, pointx   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgx   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, pointy   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgy   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, pointy   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgy   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, pointz   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgz   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, pointz   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgz   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	sw $v0, -8($s7)   # Stocker dans la pile (variable locale tmpdist)

lw $v0, -8($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp)  
lw $v0, -28($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp) 
addi $sp, $sp, 4 
slt $v0, $t1, $v0 
move $a0, $v0 
addi $sp, $sp, -4
sw $v0, 0($sp)
lw $v0, -28($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp)  
li $v0 , 0    #mettre la valeur 0 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
slt $v0, $t1, $v0 
move $a0, $v0 
lw $t1, 0($sp)
addi $sp, $sp, 4
or $v0, $t1, $v0
beq $v0, $zero, sinon_255   # Si condition fausse, aller à sinon
lw $v0, -8($s7)   # Chargement variable locale/paramètre
	sw $v0, -28($s7)   # Stocker dans la pile (variable locale bestdist)

lw $v0, sph2colr   # Chargement variable globale
	sw $v0, -20($s7)   # Stocker dans la pile (variable locale bestcolorr)

lw $v0, sph2colg   # Chargement variable globale
	sw $v0, -36($s7)   # Stocker dans la pile (variable locale bestcolorg)

lw $v0, sph2colb   # Chargement variable globale
	sw $v0, -24($s7)   # Stocker dans la pile (variable locale bestcolorb)

lw $v0, normalx   # Chargement variable globale
	sw $v0, -4($s7)   # Stocker dans la pile (variable locale bestnormalx)

lw $v0, normaly   # Chargement variable globale
	sw $v0, -16($s7)   # Stocker dans la pile (variable locale bestnormaly)

lw $v0, normalz   # Chargement variable globale
	sw $v0, -12($s7)   # Stocker dans la pile (variable locale bestnormalz)

lw $v0, pointx   # Chargement variable globale
	sw $v0, -44($s7)   # Stocker dans la pile (variable locale bestpointx)

lw $v0, pointy   # Chargement variable globale
	sw $v0, -40($s7)   # Stocker dans la pile (variable locale bestpointy)

lw $v0, pointz   # Chargement variable globale
	sw $v0, -32($s7)   # Stocker dans la pile (variable locale bestpointz)

sinon_255:
finsi_255:

sinon_253:
finsi_253:

# Appel fonction : raysphereintersect
# Évaluation du paramètre 4
lw $v0, sph3r   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 3
lw $v0, sph3cz   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 2
lw $v0, sph3cy   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Évaluation du paramètre 1
lw $v0, sph3cx   # Chargement variable globale
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Sauvegarde de $ra
addi $sp, $sp, -4
sw $ra, 0($sp)
jal raysphereintersect_4
# Restauration de $ra
lw $ra, 0($sp)
addi $sp, $sp, 4
# Nettoyage des paramètres de la pile
addi $sp, $sp, 16
beq $v0, $zero, sinon_269   # Si condition fausse, aller à sinon
lw $v0, pointx   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgx   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, pointx   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgx   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, pointy   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgy   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, pointy   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgy   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, pointz   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgz   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, pointz   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, rayorgz   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	sw $v0, -8($s7)   # Stocker dans la pile (variable locale tmpdist)

lw $v0, -8($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp)  
lw $v0, -28($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp) 
addi $sp, $sp, 4 
slt $v0, $t1, $v0 
move $a0, $v0 
addi $sp, $sp, -4
sw $v0, 0($sp)
lw $v0, -28($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp)  
li $v0 , 0    #mettre la valeur 0 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
slt $v0, $t1, $v0 
move $a0, $v0 
lw $t1, 0($sp)
addi $sp, $sp, 4
or $v0, $t1, $v0
beq $v0, $zero, sinon_271   # Si condition fausse, aller à sinon
lw $v0, 12($s7)   # Chargement variable locale/paramètre
	addi $sp, $sp, 56   # Libération zone variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

lw $v0, -8($s7)   # Chargement variable locale/paramètre
	sw $v0, -28($s7)   # Stocker dans la pile (variable locale bestdist)

lw $v0, sph3colr   # Chargement variable globale
	sw $v0, -20($s7)   # Stocker dans la pile (variable locale bestcolorr)

lw $v0, sph3colg   # Chargement variable globale
	sw $v0, -36($s7)   # Stocker dans la pile (variable locale bestcolorg)

lw $v0, sph3colb   # Chargement variable globale
	sw $v0, -24($s7)   # Stocker dans la pile (variable locale bestcolorb)

lw $v0, normalx   # Chargement variable globale
	sw $v0, -4($s7)   # Stocker dans la pile (variable locale bestnormalx)

lw $v0, normaly   # Chargement variable globale
	sw $v0, -16($s7)   # Stocker dans la pile (variable locale bestnormaly)

lw $v0, normalz   # Chargement variable globale
	sw $v0, -12($s7)   # Stocker dans la pile (variable locale bestnormalz)

lw $v0, pointx   # Chargement variable globale
	sw $v0, -44($s7)   # Stocker dans la pile (variable locale bestpointx)

lw $v0, pointy   # Chargement variable globale
	sw $v0, -40($s7)   # Stocker dans la pile (variable locale bestpointy)

lw $v0, pointz   # Chargement variable globale
	sw $v0, -32($s7)   # Stocker dans la pile (variable locale bestpointz)

sinon_271:
finsi_271:

sinon_269:
finsi_269:

lw $v0, -28($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)
lw $v0, shift   # Chargement variable globale
neg $v0, $v0 
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 512    #mettre la valeur 512 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
sge $v0, $t1, $v0 
beq $v0, $zero, sinon_286   # Si condition fausse, aller à sinon
lw $v0, -44($s7)   # Chargement variable locale/paramètre
	la $t0, rayorgx   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, -40($s7)   # Chargement variable locale/paramètre
	la $t0, rayorgy   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, -32($s7)   # Chargement variable locale/paramètre
	la $t0, rayorgz   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

li $v0 , 2    #mettre la valeur 2 dans le registre $v0
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, raydirx   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, -4($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, raydiry   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, -16($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
lw $v0, raydirz   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, -12($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
	la $t0, tmp1   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, raydirx   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, -4($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, tmp1   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
# Appel fonction : rndnrm
# Sauvegarde de $ra
addi $sp, $sp, -4
sw $ra, 0($sp)
jal rndnrm_0
# Restauration de $ra
lw $ra, 0($sp)
addi $sp, $sp, 4
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 6    #mettre la valeur 6 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	la $t0, raydirx   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, raydiry   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, -16($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, tmp1   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
# Appel fonction : rndnrm
# Sauvegarde de $ra
addi $sp, $sp, -4
sw $ra, 0($sp)
jal rndnrm_0
# Restauration de $ra
lw $ra, 0($sp)
addi $sp, $sp, 4
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 6    #mettre la valeur 6 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	la $t0, raydiry   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, raydirz   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp) 
lw $v0, -12($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, tmp1   # Chargement variable globale
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
lw $v0, shift   # Chargement variable globale
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
sub $v0, $t1, $v0
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
# Appel fonction : rndnrm
# Sauvegarde de $ra
addi $sp, $sp, -4
sw $ra, 0($sp)
jal rndnrm_0
# Restauration de $ra
lw $ra, 0($sp)
addi $sp, $sp, 4
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 6    #mettre la valeur 6 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
	la $t0, raydirz   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, colorr   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, -20($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 255    #mettre la valeur 255 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	la $t0, colorr   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, colorg   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, -36($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 255    #mettre la valeur 255 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	la $t0, colorg   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, colorb   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
lw $v0, -24($s7)   # Chargement variable locale/paramètre
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 255    #mettre la valeur 255 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	la $t0, colorb   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

# Appel fonction : trace
# Évaluation du paramètre 1
lw $v0, 12($s7)   # Chargement variable locale/paramètre
addi $sp, $sp, -4   # Réserver espace pile
sw $v0, 0($sp)       # Empiler la valeur gauche
li $v0 , 1    #mettre la valeur 1 dans le registre $v0
lw $t1, 0($sp)       # Dépiler la valeur gauche
addi $sp, $sp, 4     # Libérer la place
add $v0, $t1, $v0    # Additionner les deux valeurs
addi $sp, $sp, -4
sw $v0, 0($sp)   # Empilement paramètre
# Sauvegarde de $ra
addi $sp, $sp, -4
sw $ra, 0($sp)
jal trace_1
# Restauration de $ra
lw $ra, 0($sp)
addi $sp, $sp, 4
# Nettoyage des paramètres de la pile
addi $sp, $sp, 4
	addi $sp, $sp, 56   # Libération zone variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

j finsi_286   # Sauter à la fin de la condition
sinon_286:
lw $v0, colorr   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
li $v0 , 102    #mettre la valeur 102 dans le registre $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 255    #mettre la valeur 255 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	la $t0, colorr   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, colorg   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
li $v0 , 102    #mettre la valeur 102 dans le registre $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 255    #mettre la valeur 255 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	la $t0, colorg   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, colorb   # Chargement variable globale
addi $sp, $sp, -4 
sw $v0, 0($sp)
li $v0 , 102    #mettre la valeur 102 dans le registre $v0
lw $t1, 0($sp)
addi $sp, $sp, 4
mul $v0, $t1, $v0
addi $sp, $sp, -4
sw $v0, 0($sp) 
li $v0 , 255    #mettre la valeur 255 dans le registre $v0
lw $t1, 0($sp) 
addi $sp, $sp, 4 
beq $v0, $zero, erreur_div_zero
div $t1, $v0
mflo $v0
	la $t0, colorb   # Adresse variable globale
	sw $v0, 0($t0)       # Stocker la valeur

lw $v0, 12($s7)   # Chargement variable locale/paramètre
	addi $sp, $sp, 56   # Libération zone variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

finsi_286:

	addi $sp, $sp, 56   # Libération variables locales
	lw $ra, 4($s7)
	lw $s7, 0($s7)
	addi $sp, $sp, 8
	jr $ra

