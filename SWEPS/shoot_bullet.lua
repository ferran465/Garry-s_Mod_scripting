SWEP.Primary.ClipSize = 300
SWEP.Primary.DefaultClip = 400
function SWEP:PrimaryAttack()
if self:CanPrimaryAttack() then
    if self:ShootBullet(999, 100) then // le pasamos los valores de damage y num_bullet // podemos ver que si llamamos tal cual va con un orden preescrito... (https://wiki.facepunch.com/gmod/WEAPON:ShootBullet) // esto deberia de ir sin un if ("lo explico en 'baby_swep.lua")
        print("shoot")
        return true

    else
        print("no shoot")
        return false
    end


else
    print("no se ha podido ni atacar ni ejecutar el disparo")
end
end
