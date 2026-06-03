ATTACHMENT.Base = "att_bolt"
ATTACHMENT.Name = "Titanic Heavy Bolt"
ATTACHMENT.Model = Model("models/easy/mw/attachments/recho870/vm_jup_jp16_sh_recho870_bolt_heavy_000.mdl")
ATTACHMENT.Icon = Material("easy/mw/attachments/icons/recho870/jup_icon_attachment_jp16_sh_recho870_bolt_heavy_000.png")

local BaseClass = GetAttachmentBaseClass(ATTACHMENT.Base)
function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Animations.Rechamber.Fps = weapon.Animations.Rechamber.Fps * 1.05
    weapon.Animations.Rechamber_Hvy.Fps = weapon.Animations.Rechamber_Hvy.Fps * 1.05
    weapon.Animations.Rechamber_Lgt.Fps = weapon.Animations.Rechamber_Lgt.Fps * 1.05
end

local BaseClass = GetAttachmentBaseClass(ATTACHMENT.Base)
function ATTACHMENT:PostProcess(weapon)
    BaseClass.PostProcess(self, weapon)

end

