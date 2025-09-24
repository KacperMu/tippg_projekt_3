extends Node2D

@export var angle: float  
@export var orientation: Node2D

var offset: Vector2 

func _ready():
	offset = position - orientation.position 

func _process(delta):
	# Konwersja stopni na radiany
	var rad = deg_to_rad(angle * delta) 
	
	#Tworzenie macierzy transformacji
	var zRotationMatrix: Array
	zRotationMatrix.push_back(Vector2(cos(rad),-sin(rad)));
	zRotationMatrix.push_back(Vector2(sin(rad),cos(rad)));

	# Obracamy offset za pomocą macierzy
	var newX : float = offset.x * zRotationMatrix[0].x + offset.y * zRotationMatrix[0].y;
	var newY : float = offset.x * zRotationMatrix[1].x + offset.y * zRotationMatrix[1].y;
	offset.x = newX
	offset.y = newY
	var new_pos : Vector2
	
	# Ustawieniepozycji względem nowej pozycji obiektu orientation
	new_pos.x = offset.x + orientation.position.x;
	new_pos.y = offset.y + orientation.position.y;
	position = new_pos
	
	rotate(rad)
	
