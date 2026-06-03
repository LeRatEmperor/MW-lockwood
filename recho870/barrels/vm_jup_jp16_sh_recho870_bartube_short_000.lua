ATTACHMENT.Base = "att_barrel"
ATTACHMENT.Name = "Bryson Aggressor 712 Short Barrel"
ATTACHMENT.Model = Model("models/easy/mw/attachments/recho870/vm_jup_jp16_sh_recho870_bartube_short_000.mdl")
ATTACHMENT.Icon = Material("easy/mw/attachments/icons/recho870/jup_icon_attachment_jp16_sh_recho870_bartube_short_000.png")

local BaseClass = GetAttachmentBaseClass(ATTACHMENT.Base)
function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Bullet.EffectiveRange = weapon.Bullet.EffectiveRange * 0.8
    weapon.Bullet.DropOffStartRange = weapon.Bullet.DropOffStartRange * 0.8
	
    weapon.Animations.Sprint_In.Fps = weapon.Animations.Sprint_In.Fps * 1.16
    weapon.Animations.Sprint_Out.Fps = weapon.Animations.Sprint_Out.Fps * 1.16
	
    weapon.Animations.Draw.Fps = weapon.Animations.Draw.Fps * 1.04
    weapon.Animations.Holster.Fps = weapon.Animations.Holster.Fps * 1.04
	
    weapon.Primary.ClipSize = 4


end

function ATTACHMENT:PostProcess(weapon)
    BaseClass.PostProcess(self, weapon)
end