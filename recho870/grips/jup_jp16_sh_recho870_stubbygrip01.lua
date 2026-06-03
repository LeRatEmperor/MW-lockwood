ATTACHMENT.Base = "att_vm_stubbygrip01"
ATTACHMENT.AttachmentBodygroups = {
    ["tag_grip_hide"] = 0
}

local BaseClass = GetAttachmentBaseClass(ATTACHMENT.Base)
function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Animations.Inspect = weapon.Animations.Inspect_Grip
	weapon.Animations.Inspect_Pstl.Sequences = {"inspect_pstl_grip"}
end

function ATTACHMENT:PostProcess(weapon)
    BaseClass.PostProcess(self, weapon)
    weapon:SetGripPoseParameter("grip_vertpro_offset")
end 