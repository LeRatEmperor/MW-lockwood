ATTACHMENT.Base = "att_pistolgrip"
ATTACHMENT.Name = "Phantom Grip"
ATTACHMENT.Model = Model("models/easy/mw/attachments/recho870/vm_jup_jp16_sh_recho870_pgrip_skel_000.mdl")
ATTACHMENT.Icon = Material("easy/mw/attachments/icons/recho870/jup_icon_attachment_jp16_sh_recho870_pgrip_skel_000.png")

local BaseClass = GetAttachmentBaseClass(ATTACHMENT.Base)
function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Recoil.Horizontal[1] = weapon.Recoil.Horizontal[1] * 1.06
    weapon.Recoil.Horizontal[2] = weapon.Recoil.Horizontal[2] * 1.06
	
    weapon.Recoil.Vertical[1] = weapon.Recoil.Vertical[1] * 1.06
    weapon.Recoil.Vertical[2] = weapon.Recoil.Vertical[2] * 1.06

    weapon.Recoil.AdsMultiplier = weapon.Recoil.AdsMultiplier * 1.2
	
    weapon.Animations.Sprint_In.Fps = weapon.Animations.Sprint_In.Fps * 1.06
    weapon.Animations.Sprint_Out.Fps = weapon.Animations.Sprint_Out.Fps * 1.06
	
    weapon.Animations.Ads_In.Fps = weapon.Animations.Ads_In.Fps * 1.13
    weapon.Animations.Ads_Out.Fps = weapon.Animations.Ads_Out.Fps * 1.13
	
    weapon.Animations.Draw.Fps = weapon.Animations.Draw.Fps * 1.1
    weapon.Animations.Holster.Fps = weapon.Animations.Holster.Fps * 1.1
end

local BaseClass = GetAttachmentBaseClass(ATTACHMENT.Base)
function ATTACHMENT:PostProcess(weapon)
    BaseClass.PostProcess(self, weapon)

end

