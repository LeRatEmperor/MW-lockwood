ATTACHMENT.Base = "att_barrel"
ATTACHMENT.Name = "Bryson Hammerforged Long Barrel"
ATTACHMENT.Model = Model("models/easy/mw/attachments/recho870/vm_jup_jp16_sh_recho870_bartube_long_000.mdl")
ATTACHMENT.Icon = Material("easy/mw/attachments/icons/recho870/jup_icon_attachment_jp16_sh_recho870_bartube_long_000.png")

local BaseClass = GetAttachmentBaseClass(ATTACHMENT.Base)
function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Bullet.EffectiveRange = weapon.Bullet.EffectiveRange * 1.24
    weapon.Bullet.DropOffStartRange = weapon.Bullet.DropOffStartRange * 1.24
	
    weapon.Recoil.Horizontal[1] = weapon.Recoil.Horizontal[1] * 1.08
    weapon.Recoil.Horizontal[2] = weapon.Recoil.Horizontal[2] * 1.08
	
    weapon.Recoil.Vertical[1] = weapon.Recoil.Vertical[1] * 1.08
    weapon.Recoil.Vertical[2] = weapon.Recoil.Vertical[2] * 1.08
	
    weapon.Animations.Sprint_In.Fps = weapon.Animations.Sprint_In.Fps * 0.9
    weapon.Animations.Sprint_Out.Fps = weapon.Animations.Sprint_Out.Fps * 0.9
	
    weapon.Animations.Ads_In.Fps = weapon.Animations.Ads_In.Fps * 1.06
    weapon.Animations.Ads_Out.Fps = weapon.Animations.Ads_Out.Fps * 1.06
	
    weapon.Animations.Draw.Fps = weapon.Animations.Draw.Fps * 1.04
    weapon.Animations.Holster.Fps = weapon.Animations.Holster.Fps * 1.04
	
    weapon.Primary.ClipSize = 10
end

local BaseClass = GetAttachmentBaseClass(ATTACHMENT.Base)
function ATTACHMENT:PostProcess(weapon)
    BaseClass.PostProcess(self, weapon)
end

