ATTACHMENT.Base = "att_perk_soh"
ATTACHMENT.Icon = Material("easy/mw/attachments/icons/shared/icon_perk_warhead_patch.vmt")
ATTACHMENT.Name = "Fast Hands"

local BaseClass = GetAttachmentBaseClass(ATTACHMENT.Base)
function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Animations.Reload_Start = weapon.Animations.reload_start_fast	
    weapon.Animations.Reload_Start_Empty = weapon.Animations.Reload_Start_Fast_Empty
    weapon.Animations.Reload_Empty_Chamber = weapon.Animations.Reload_Empty_Chamber_Fast
	
    weapon.Animations.Reload_Loop = weapon.Animations.reload_loop_fast
    weapon.Animations.Reload_Loop_Empty = weapon.Animations.reload_loop_fast

    weapon.Animations.Reload_End = weapon.Animations.reload_end_fast
    weapon.Animations.Reload_End_Empty = weapon.Animations.reload_end_empty_fast
    weapon.Animations.Reload_End_Pump = weapon.Animations.Reload_End_Pump_Fast

    weapon.DisableCantedReload = true
end