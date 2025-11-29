# Enemy.gd - این رو به گره انمی وصل کنید
extends Area2D

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
var is_dead: bool = false

func _ready():
	# اتصال سیگنال برخورد
	body_entered.connect(_on_body_entered)
	anim.play("idle") # پخش انیمیشن idle انمی

# وقتی یک جسم فیزیکی (مثل پلیر) وارد Area2D انمی می‌شود
func _on_body_entered(body: Node2D):
	# اگر انمی قبلاً نمرده باشد و جسمی که وارد شده پلیر باشد
	# (فرض می‌کنیم پلیر شما هم یک CharacterBody2D است)
	if not is_dead and body is CharacterBody2D:
		# 1. بررسی کنید که آیا پلیر در حال "run" هست یا خیر.
		#    برای این کار، باید یک راهی برای دسترسی به وضعیت پلیر داشته باشید.
		#    ساده‌ترین راه، اضافه کردن یک متد یا ویژگی به اسکریپت پلیر است.
		
		# فرض می‌کنیم پلیر یک متد 'is_running()' دارد که وضعیت را برمی‌گرداند.
		if body.has_method("is_running") and body.is_running():
			# 2. انمی بمیرد
			die()
			
			# 3. پلیر بتواند از روی انمی رد شود
			#    اگر انمی Area2D باشد، پلیر به طور پیش‌فرض از روی آن رد می‌شود.
			#    اگر CharacterBody2D بوده، باید CollisionShape آن را غیرفعال کنید.
			if body.get_name() == "Player": # فقط برای اطمینان بیشتر، اگر پلیر نامش "Player" باشد
				# منطق رد شدن: اگر انمی Area2D باشد، به طور پیش‌فرض رد میشه.
				# اگر CharacterBody2D باشد، باید CollisionShape را غیرفعال کنید.
				# $CollisionShape2D.disabled = true # اگر انمی CharacterBody2D بود و شکل برخورد داشت.
				pass
		
func die():
	if is_dead:
		return
		
	is_dead = true
	anim.play("die")
	
	# 4. حذف یا غیرفعال کردن انمی بعد از اتمام انیمیشن
	#    اگر انیمیشن "die" به طور خودکار متوقف می‌شود:
	#    await anim.animation_finished 
	#    queue_free() # حذف گره انمی
