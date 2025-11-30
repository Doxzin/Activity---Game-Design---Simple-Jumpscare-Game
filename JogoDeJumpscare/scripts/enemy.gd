extends CharacterBody2D

const BASE_SPEED = 120.0
var speed_multiplier = 1.0
var player: CharacterBody2D = null

# Referências obrigatórias para os seus nós
@onready var animation_player = $AnimationPlayer 
@onready var sprite_node = $Sprite2D 
@onready var jumpscare_sound_node = $JumpscareSound # <<-- Corrigido o nome da variável e a referência!

func _ready():
	add_to_group("enemies")
	
	# Tentativa de obter o Player. Ajuste o caminho se necessário!
	# /root/Main/Player é o caminho mais comum se o Enemy estiver em Sala.tscn
	if get_tree().get_root().has_node("Main/Player"):
		player = get_node("/root/Main/Player")
	else:
		print("Aviso: Player não encontrado no caminho /root/Main/Player")


func _physics_process(delta):
	if player:
		# Calcula a direção de perseguição
		var direction = (player.global_position - global_position).normalized()
		velocity = direction * BASE_SPEED * speed_multiplier
		
		# --- Lógica de Animação Otimizada do Inimigo ---
		
		if abs(direction.x) > abs(direction.y):
			# Movimento horizontal
			animation_player.play("DIREITA")
			sprite_node.flip_h = direction.x < 0 # Virar o sprite se for para a esquerda
		else:
			# Movimento vertical
			if direction.y > 0:
				animation_player.play("FRENTE") # Andando para baixo/frente
				sprite_node.flip_h = false
			else:
				animation_player.play("CIMA") # Andando para cima
				sprite_node.flip_h = false
				
		# --- A Colisão é processada aqui ---
		move_and_slide()
	
	else:
		# Se o player não existe, o inimigo para
		velocity = Vector2.ZERO
		move_and_slide()
		animation_player.stop()

# --- FUNÇÃO DE DETEÇÃO (Onde o JUMPSCARE é Disparado) ---

# Este sinal deve estar conectado ao sinal 'body_entered(body)' do nó 'DetectionArea'
func _on_detection_area_body_entered(body):
	# Verifica se o objeto que entrou na área é o Player
	if body.name == "Player":
		
		# 🔊 PONTO CRÍTICO: Toca o som de imediato.
		# Se você alterou o formato para WAV, a latência será zero.
		jumpscare_sound_node.play() 
		
		# Lógica de Captura (executada APÓS o som)
		velocity = Vector2.ZERO
		move_and_slide()
		animation_player.stop()
		
		# Chama a função de game over/captura no Player
		body.caught_by_enemy()
