ATTACHMENT.Base = "att_perk"
ATTACHMENT.Name = "Full Choke"
ATTACHMENT.Icon = Material("easy/bo7/attachments/icons/sh_shepherd/iw9_hipfire.vmt")


local BaseClass = GetAttachmentBaseClass(ATTACHMENT.Base)
function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    
    weapon.Cone.Hip = weapon.Cone.Hip * 0.75
    weapon.Cone.Ads = weapon.Cone.Ads * 0.75
	if weapon.Cone.TacStance then
		weapon.Cone.TacStance = weapon.Cone.TacStance * 0.75
	end
end