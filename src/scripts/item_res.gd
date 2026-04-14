extends Resource
class_name Item_res
@export var ID: int
@export var on_ground: PackedScene
@export var resiMod: float 
@export var dexMod: float
@export var strenMod: float
@export var intelMod: float
@export var heal: bool
@export var healAmount: int
@export var special: Script #unused currently, used for rarer items that have special effects
var type = "passive"
