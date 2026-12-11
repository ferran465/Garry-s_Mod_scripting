SWEP.Primary.ClipSize = 300
SWEP.Primary.DefaultClip = 400
function SWEP:PrimaryAttack()
if self:CanPrimaryAttack() then
    if self:ShootBullet(999, 100) then // le pasamos los valores de damage y num_bullet // podemos ver que si llamamos tal cual va con un orden preescrito... (https://wiki.facepunch.com/gmod/WEAPON:ShootBullet)
    print("shoot")
    return true
    end
else
    print("no shoot")
    return false
end
end
