ATTACHMENT.Base = "att_ammo"
ATTACHMENT.Name = "Flechette"
ATTACHMENT.Icon = Material("easy/mw/attachments/icons/shared/icon_attachment_ammo_12g_he.png")
local BaseClass = GetAttachmentBaseClass(ATTACHMENT.Base)
function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)

    weapon.Bullet.NumBullets = 20
end
function ATTACHMENT:PostProcess(weapon)
    BaseClass.PostProcess(self, weapon)
    
    weapon.Projectile = nil
    weapon.Primary.TrailingSound = nil
end