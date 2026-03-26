# UnStable V 1.0

extends Control
@onready var txt_zile_lucratoare: Label = $Lable/Txt_Zile_Lucratoare

@onready var buton_zile_lucrtoare_minus: Button = $Label/Buton_zile_lucrtoare_minus
@onready var buton_zile_lucratoare_plus: Button = $Label/Buton_zile_lucratoare_plus
@onready var buton_zile_lucratoare_minus_10: Button = $Lable/Buton_zile_lucratoare_minus_10
@onready var buton_zile_lucratoare_plus_10: Button = $Lable/Buton_zile_lucratoare_plus_10

@onready var reset_button: Button = $reset_button

@onready var sutica_ester_egg: Label = $sutica_ester_egg


@onready var label_zile_ramase: Label = $"Label_Zile-Ramase"
@onready var txt_zile_ramase: Label = $"Label_Zile-Ramase/Txt-Zile-Ramase"
@onready var label_zile_trecute: Label = $Label_Zile_Trecute
@onready var txt_zile_trecute: Label = $Label_Zile_Trecute/Txt_Zile_Trecute
@onready var buton_zile_trecute_plus: Button = $Label_Zile_Trecute/Buton_zile_trecute_plus
@onready var buton_zile_trecute_minus: Button = $Label_Zile_Trecute/Buton_zile_trecute_minus


@onready var label_target_bb: Label = $label_target_BB
@onready var txt_target_bb: Label = $label_target_BB/txt_target_BB
@onready var buton_target_bb_plus: Button = $label_target_BB/Buton_target_BB_plus
@onready var label_target_mobil: Label = $label_target_mobil
@onready var txt_target_mobil: Label = $label_target_mobil/txt_target_Mobil
@onready var buton_target_mobil_minus: Button = $label_target_mobil/Buton_target_mobil_minus
@onready var buton_target_mobil_plus: Button = $label_target_mobil/Buton_target_mobil_plus


@onready var txt_finalizate_bb: Label = $lable_finalizate_BB/txt_finalizate_BB

@onready var buton_finalizate_bb_plus: Button = $lable_finalizate_BB/buton_finalizate_BB_plus
@onready var buton_finalizate_bb_minus: Button = $lable_finalizate_BB/buton_finalizate_BB_minus


@onready var txt_finalizate_mobil: Label = $lable_finalizate_mobil/txt_finalizate_mobil

@onready var buton_finalizate_mobil_minus: Button = $lable_finalizate_mobil/buton_finalizate_mobil_minus
@onready var buton_finalizate_mobil_plus: Button = $lable_finalizate_mobil/buton_finalizate_mobil_plus


@onready var txt_ritm_bb: Label = $lable_rimt_BB/txt_ritm_BB
@onready var txt_gap_bb: Label = $lable_gap_BB/txt_gap_BB

@onready var txt_gap_mobil: Label = $lable_gap_mobil/txt_gap_mobil
@onready var txt_ritm_mobil: Label = $lable_ritm_mobil/txt_ritm_mobil

@onready var licenta: Label = $Licenta




var target_BB = 0


var target_mobil = 0


var finalizate_BB = 0


var finalizate_mobil = 0


var zile_lucratoare = 20
 

var zile_trecute = 0


var zile_ramase = 0



var gap_BB = 0
var gap_mobil = 0
var ritm_BB = 0
var ritm_mobil = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().process_frame
	load_data()
	update_ui()



# Called every frame. 'delta' is the elapsed time since the previous frame.





func _on_buton_zile_lucrtoare_minus_pressed() -> void:
	if zile_lucratoare >= 1:
		zile_lucratoare -= 1
		update_ui()
		save_data()



func _on_buton_zile_lucratoare_plus_pressed() -> void:
	zile_lucratoare += 1
	update_ui()
	save_data()


func _on_buton_zile_trecute_minus_pressed() -> void:
	if zile_trecute >= 1:
		zile_trecute -=1
		update_ui()
		save_data()


func _on_buton_zile_trecute_plus_pressed() -> void:
	zile_trecute +=1
	update_ui()
	save_data()


func _on_buton_target_bb_minus_pressed() -> void:
	if target_BB >= 1:
		target_BB -= 1
		update_ui()
		save_data()


func _on_buton_target_bb_plus_pressed() -> void:
	target_BB += 1
	update_ui()
	save_data()


func _on_buton_target_mobil_minus_pressed() -> void:
	if target_mobil >= 1:
		target_mobil -= 1
		update_ui()
		save_data()


func _on_buton_target_mobil_plus_pressed() -> void:
	target_mobil += 1
	update_ui()
	save_data()



func _on_buton_calc_pressed() -> void:
	

	gap_BB = ((float(target_BB)  / float(zile_lucratoare) ) * float(zile_trecute) ) - float(finalizate_BB )
	ritm_BB = (float(target_BB)  - float(finalizate_BB)) / float(zile_ramase )
	gap_mobil = ((float(target_mobil)  / float(zile_lucratoare) ) * float(zile_trecute) ) - float(finalizate_mobil )
	ritm_mobil = (float(target_mobil)  - float(finalizate_mobil)) / float(zile_ramase)
	
	txt_gap_bb.text = str((gap_BB))
	txt_ritm_bb.text = str(ritm_BB)
	txt_gap_mobil.text = str(gap_mobil)
	txt_ritm_mobil.text = str(ritm_mobil)
	
	
	update_ui()
	save_data()


func _on_buton_finalizate_bb_plus_pressed() -> void:
	finalizate_BB += 1
	update_ui()
	save_data()
	

func _on_buton_finalizate_bb_minus_button_up() -> void:
	if finalizate_BB >= 1:
		finalizate_BB -= 1
		update_ui()
		save_data()
		

func _on_buton_finalizate_mobil_minus_pressed() -> void:
	print("minus mobil pront")
	if finalizate_mobil >= 1:
		finalizate_mobil -= 1
		update_ui()
		save_data()


func _on_buton_zile_lucratoare_minus_10_pressed() -> void:
	if zile_lucratoare > 10:
		zile_lucratoare -= 10
		update_ui()
		save_data()
		


func _on_buton_zile_lucratoare_plus_10_pressed() -> void:
	zile_lucratoare += 10
	update_ui()
	save_data()
	

func _on_buton_zile_trecute_minus_10_pressed() -> void:
	if zile_trecute > 10:
		zile_trecute -= 10
		update_ui()
		save_data()
	

func _on_buton_zile_trecute_plus_10_pressed() -> void:
	zile_trecute += 10
	update_ui()
	save_data()


func _on_buton_target_bb_minus_10_pressed() -> void:
	if target_BB > 10:
		target_BB -= 10
		update_ui()
		save_data()


func _on_buton_target_bb_plus_10_pressed() -> void:
	target_BB += 10
	update_ui()
	save_data()


func _on_buton_target_mobil_minus_10_pressed() -> void:
	if target_mobil > 10:
		target_mobil -= 10
		update_ui()
		save_data()

func _on_buton_target_mobil_plus_10_pressed() -> void:
	target_mobil += 10
	update_ui()
	save_data()

func _on_buton_finalizate_mobil_plus_pressed() -> void:
	finalizate_mobil += 1
	update_ui()
	save_data()
	


func save_data():
	var data = {
		"zile_lucratoare": zile_lucratoare,
		"zile_trecute": zile_trecute,
		"target_mobil": target_mobil,
		"target_BB": target_BB,
		"finalizate_BB": finalizate_BB,
		"finalizate_mobil" : finalizate_mobil,
	}
	
	var file = FileAccess.open("user://data.json",FileAccess.WRITE)
	file.store_string(JSON.stringify(data))
	file.close()

func load_data():
	if not FileAccess.file_exists("user://data.json"):
		return
	var file = FileAccess.open("user://data.json", FileAccess.READ)
	var txt = file.get_as_text()
	file.close()
	var d = JSON.parse_string(txt)
	if d == null :
		return
	zile_lucratoare = d.zile_lucratoare
	zile_trecute = d.zile_trecute

	target_BB = d.target_BB
	target_mobil = d.target_mobil
	finalizate_BB = d.finalizate_BB
	finalizate_mobil = d.finalizate_mobil
	zile_ramase = zile_lucratoare - zile_trecute
	

	


func _on_reset_button_pressed() -> void:

	zile_lucratoare = 20
	zile_trecute = 0 
	zile_ramase = 0
	target_BB = 0 
	target_mobil = 0
	finalizate_BB = 0
	finalizate_mobil = 0
	gap_BB = 0
	gap_mobil = 0
	ritm_BB = 0
	gap_mobil = 0
	
	update_ui()
	save_data()
	

func update_ui():
	txt_zile_lucratoare.text = str(int(zile_lucratoare))
	txt_zile_trecute.text = str(int(zile_trecute))
	
	zile_ramase = zile_lucratoare - zile_trecute
	txt_zile_ramase.text = str(int(zile_ramase))
	
	txt_target_bb.text = str(int(target_BB))
	txt_target_mobil.text = str(int(target_mobil))
	
	txt_finalizate_bb.text = str(int(finalizate_BB))
	txt_finalizate_mobil.text = str(int(finalizate_mobil))
	
	txt_gap_bb.text = str(gap_BB).pad_decimals(2)
	txt_ritm_bb.text = str(ritm_BB).pad_decimals(2)
	
	txt_gap_mobil.text = str(gap_mobil).pad_decimals(2)
	txt_ritm_mobil.text = str(ritm_mobil).pad_decimals(2)
	
	if zile_ramase == -200:
		licenta.visible = true
