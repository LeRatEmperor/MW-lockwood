ATTACHMENT.Base = "att_pump"
ATTACHMENT.Name = "Matuzek XRay Skeletonized Guard"
ATTACHMENT.Model = Model("models/easy/mw/attachments/recho870/vm_jup_jp16_sh_recho870_guard_skel_000.mdl")
ATTACHMENT.Icon = Material("easy/mw/attachments/icons/recho870/jup_icon_attachment_jp16_sh_recho870_guard_skel_000.png")

local BaseClass = GetAttachmentBaseClass(ATTACHMENT.Base)
function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Animations.Rechamber = weapon.Animations.Rechamber_Lgt	

    weapon.Recoil.AdsMultiplier = weapon.Recoil.AdsMultiplier * 1.3
	
    weapon.Animations.Draw.Fps = weapon.Animations.Draw.Fps * 1.1
    weapon.Animations.Holster.Fps = weapon.Animations.Holster.Fps * 1.1
	
    weapon.Animations.Sprint_In.Fps = weapon.Animations.Sprint_In.Fps * 1.1
    weapon.Animations.Sprint_Out.Fps = weapon.Animations.Sprint_Out.Fps * 1.1
end

local BaseClass = GetAttachmentBaseClass(ATTACHMENT.Base)
function ATTACHMENT:PostProcess(weapon)
    BaseClass.PostProcess(self, weapon)

end

