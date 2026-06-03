ATTACHMENT.Base = "att_pump"
ATTACHMENT.Name = "Lockwood Signature Series Heavy Guard"
ATTACHMENT.Model = Model("models/easy/mw/attachments/recho870/vm_jup_jp16_sh_recho870_guard_heavy_000.mdl")
ATTACHMENT.Icon = Material("easy/mw/attachments/icons/recho870/jup_icon_attachment_jp16_sh_recho870_guard_heavy_000.png")

local BaseClass = GetAttachmentBaseClass(ATTACHMENT.Base)
function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Animations.Rechamber = weapon.Animations.Rechamber_Hvy	
	
    weapon.Recoil.Horizontal[1] = weapon.Recoil.Horizontal[1] * 0.87
    weapon.Recoil.Horizontal[2] = weapon.Recoil.Horizontal[2] * 0.87
	
    weapon.Recoil.Vertical[1] = weapon.Recoil.Vertical[1] * 0.88
    weapon.Recoil.Vertical[2] = weapon.Recoil.Vertical[2] * 0.88

    weapon.Animations.Ads_In.Fps = weapon.Animations.Ads_In.Fps * 0.83
    weapon.Animations.Ads_Out.Fps = weapon.Animations.Ads_Out.Fps * 0.83

end

local BaseClass = GetAttachmentBaseClass(ATTACHMENT.Base)
function ATTACHMENT:PostProcess(weapon)
    BaseClass.PostProcess(self, weapon)
end

