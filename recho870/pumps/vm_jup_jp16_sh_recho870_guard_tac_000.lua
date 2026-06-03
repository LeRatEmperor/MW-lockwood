ATTACHMENT.Base = "att_pump"
ATTACHMENT.Name = "Demo X-40 Tactical Pump"
ATTACHMENT.Model = Model("models/easy/mw/attachments/recho870/vm_jup_jp16_sh_recho870_guard_tac_000.mdl")
ATTACHMENT.Icon = Material("easy/mw/attachments/icons/recho870/jup_icon_attachment_jp16_sh_recho870_guard_tac_000.png")

local BaseClass = GetAttachmentBaseClass(ATTACHMENT.Base)
function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Recoil.AdsMultiplier = weapon.Recoil.AdsMultiplier * 1.22
	
    weapon.Animations.Sprint_In.Fps = weapon.Animations.Sprint_In.Fps * 1.1
    weapon.Animations.Sprint_Out.Fps = weapon.Animations.Sprint_Out.Fps * 1.1
	
    weapon.Animations.Ads_In.Fps = weapon.Animations.Ads_In.Fps * 1.1
    weapon.Animations.Ads_Out.Fps = weapon.Animations.Ads_Out.Fps * 1.1
end

local BaseClass = GetAttachmentBaseClass(ATTACHMENT.Base)
function ATTACHMENT:PostProcess(weapon)
    BaseClass.PostProcess(self, weapon)

end

