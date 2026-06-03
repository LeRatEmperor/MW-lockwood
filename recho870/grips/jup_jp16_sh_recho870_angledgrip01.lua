ATTACHMENT.Base = "att_vm_angledgrip01"
ATTACHMENT.AttachmentBodygroups = {
    ["tag_grip_hide"] = 0
}

local BaseClass = GetAttachmentBaseClass(ATTACHMENT.Base)
function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Animations.Inspect = weapon.Animations.Inspect_Grip
	weapon.Animations.Inspect_Pstl.Sequences = {"inspect_gripergo_pstl"}
end

function ATTACHMENT:PostProcess(weapon)
    BaseClass.PostProcess(self, weapon)
    weapon:SetGripPoseParameter("grip_ang_offset")
end 