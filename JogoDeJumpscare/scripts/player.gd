extends CharacterBody2D

const SPEED = 200.0
var keys_collected = 0
var keys_needed = 3

signal key_collected(total)
signal player_caught

# REFERÊNCIAS CORRIGIDAS para os seus nós
@onready var animation_player = $AnimationPlayer 
@onready var sprite_node = $Sprite2D 

# Variável para rastrear a última direção de movimento
var last_direction_x = 0

func _ready():
	keys_collected = 0

func _physics_process(delta):
	var direction = Vector2.ZERO
	
	# --- 1. Captura de Input ---
	if Input.is_action_pressed("move_right"):
		direction.x += 1
	if Input.is_action_pressed("move_left"):
		direction.x -= 1
	if Input.is_action_pressed("move_down"):
		direction.y += 1
	if Input.is_action_pressed("move_up"):
		direction.y -= 1
		
	# --- 2. Cálculo da Velocidade ---
	if direction != Vector2.ZERO:
		# Normaliza a direção e define a velocidade de movimento
		velocity = direction.normalized() * SPEED
		
		# --- 3. Lógica de Animação (Movendo) ---
		handle_animation(direction)
		
	else:
		# Se não há input, a velocidade é zero
		velocity = Vector2.ZERO
		
		# --- 4. Lógica de Animação (Parado) ---
		# Mantém a animação de frente, mas não a reproduz repetidamente se já estiver tocando
		if animation_player.current_animation != "frente_idle": # Substitua "frente_idle" pelo nome da sua animação Parado
			animation_player.play("frente_idle") # Use uma animação IDLE específica, se houver
		
	# --- 5. Movimento ---
	# Move e processa colisões (essencial para interagir com StaticBody2D e TileMaps)
	move_and_slide()

# --- Funções de Lógica de Animação (Separada para clareza) ---

func handle_animation(direction):
	var anim_name = ""
	
	# Define a animação baseada no eixo de maior movimento
	if abs(direction.x) > abs(direction.y):
		# Movimento Horizontal
		if direction.x > 0:
			anim_name = "direita"
			sprite_node.flip_h = false # Não vira
		else: # direction.x < 0
			# Usar a mesma animação "direita" e virar (flip) é mais eficiente
			anim_name = "direita" 
			sprite_node.flip_h = true # Vira o Sprite para a esquerda
	elif direction.y > 0:
		# Movimento para Baixo
		anim_name = "frente"
		sprite_node.flip_h = false
	elif direction.y < 0:
		# Movimento para Cima
		anim_name = "cima"
		sprite_node.flip_h = false
	
	# Toca a animação APENAS se não for a animação atual
	if animation_player.current_animation != anim_name:
		animation_player.play(anim_name)

# --- Funções de Lógica de Jogo ---

func collect_key():
	keys_collected += 1
	key_collected.emit(keys_collected)

func has_all_keys():
	return keys_collected >= keys_needed

func caught_by_enemy():
	player_caught.emit()
	velocity = Vector2.ZERO 
	move_and_slide() 
	
	animation_player.stop() 
	
	set_physics_process(false)
