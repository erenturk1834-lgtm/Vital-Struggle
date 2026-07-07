extends CharacterBody2D

# Karakterin hareket ve fizik ayarları
const SPEED = 300.0
const JUMP_VELOCITY = -400.0

# Oyun motorunun varsayılan yerçekimi değerini alıyoruz
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _physics_process(delta):
	# Karakter havadaysa yerçekimini uyguluyoruz
	if not is_on_floor():
		velocity.y += gravity * delta

	# W tuşuna basıldığında ve karakter zemindeyse zıplatıyoruz
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# A ve D tuşlarından girdileri alıyoruz (A = negatif/sol, D = pozitif/sağ)
	var direction = Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		# Tuşa basılmadığında karakterin pürüzsüzce durmasını sağlıyoruz
		velocity.x = move_toward(velocity.x, 0, SPEED)

	# Godot'nun karakter hareketlerini ve zemin çarpışmalarını işleyen fonksiyonu
	move_and_slide()
