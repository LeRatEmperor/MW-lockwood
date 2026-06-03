ATTACHMENT.Base = "att_pistolgrip"
ATTACHMENT.Name = "FSS Guardian Assault Grip"
ATTACHMENT.Model = Model("models/easy/mw/attachments/recho870/vm_jup_jp16_sh_recho870_pgrip_ass_000.mdl")
ATTACHMENT.Icon = Material("easy/mw/attachments/icons/recho870/jup_icon_attachment_jp16_sh_recho870_pgrip_ass_000.png")

local BaseClass = GetAttachmentBaseClass(ATTACHMENT.Base)
function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Recoil.Vertical[1] = weapon.Recoil.Vertical[1] * 0.93
    weapon.Recoil.Vertical[2] = weapon.Recoil.Vertical[2] * 0.93
    weapon.Recoil.Horizontal[1] = weapon.Recoil.Horizontal[1] * 0.93
    weapon.Recoil.Horizontal[2] = weapon.Recoil.Horizontal[2] * 0.93
end

local BaseClass = GetAttachmentBaseClass(ATTACHMENT.Base)
function ATTACHMENT:PostProcess(weapon)
    BaseClass.PostProcess(self, weapon)

end

