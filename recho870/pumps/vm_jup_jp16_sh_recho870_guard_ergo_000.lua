ATTACHMENT.Base = "att_pump"
ATTACHMENT.Name = "Matuzek Lightbearer Ergo Guard"
ATTACHMENT.Model = Model("models/easy/mw/attachments/recho870/vm_jup_jp16_sh_recho870_guard_ergo_000.mdl")
ATTACHMENT.Icon = Material("easy/mw/attachments/icons/recho870/jup_icon_attachment_jp16_sh_recho870_guard_ergo_000.png")

ATTACHMENT.ExcludedCategories = {"Grips"}

local BaseClass = GetAttachmentBaseClass(ATTACHMENT.Base)
function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
	
    weapon.Recoil.AdsMultiplier = weapon.Recoil.AdsMultiplier * 1.09
	
    weapon.Animations.Sprint_In.Fps = weapon.Animations.Sprint_In.Fps * 1.08
    weapon.Animations.Sprint_Out.Fps = weapon.Animations.Sprint_Out.Fps * 1.08
end

local BaseClass = GetAttachmentBaseClass(ATTACHMENT.Base)
function ATTACHMENT:PostProcess(weapon)
    BaseClass.PostProcess(self, weapon)
    weapon:SetGripPoseParameter("grip_ergo_offset")
end 

