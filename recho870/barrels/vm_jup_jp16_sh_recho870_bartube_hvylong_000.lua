ATTACHMENT.Base = "att_barrel"
ATTACHMENT.Name = "Lockwood Defender Heavy Long Barrel"
ATTACHMENT.Model = Model("models/easy/mw/attachments/recho870/vm_jup_jp16_sh_recho870_bartube_hvylong_000.mdl")
ATTACHMENT.Icon = Material("easy/mw/attachments/icons/recho870/jup_icon_attachment_jp16_sh_recho870_bartube_hvylong_000.png")

local BaseClass = GetAttachmentBaseClass(ATTACHMENT.Base)
function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Bullet.EffectiveRange = weapon.Bullet.EffectiveRange * 1.2
    weapon.Bullet.DropOffStartRange = weapon.Bullet.DropOffStartRange * 1.2
	
    weapon.Recoil.Horizontal[1] = weapon.Recoil.Horizontal[1] * 0.92
    weapon.Recoil.Horizontal[2] = weapon.Recoil.Horizontal[2] * 0.92
	
    weapon.Recoil.Vertical[1] = weapon.Recoil.Vertical[1] * 0.92
    weapon.Recoil.Vertical[2] = weapon.Recoil.Vertical[2] * 0.92
	
    weapon.Primary.ClipSize = 10
	
    weapon.Animations.Sprint_In.Fps = weapon.Animations.Sprint_In.Fps * 0.8
    weapon.Animations.Sprint_Out.Fps = weapon.Animations.Sprint_Out.Fps * 0.8
	
    weapon.Animations.Ads_In.Fps = weapon.Animations.Ads_In.Fps * 0.86
    weapon.Animations.Ads_Out.Fps = weapon.Animations.Ads_Out.Fps * 0.86
	
    weapon.Animations.Draw.Fps = weapon.Animations.Draw.Fps * 0.9
    weapon.Animations.Holster.Fps = weapon.Animations.Holster.Fps * 0.9
end

function ATTACHMENT:PostProcess(weapon)
    BaseClass.PostProcess(self, weapon)
end