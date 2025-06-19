extends StaticBody3D


func _on_area_3d_body_entered(body: Node3D) -> void:
	body.is_shopping = true
	$lblTab.visible = true


func _on_area_3d_body_exited(body: Node3D) -> void:
	body.is_shopping = false
	$lblTab.visible = false
