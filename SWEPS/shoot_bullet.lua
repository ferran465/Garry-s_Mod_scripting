SWEP.Primary.ClipSize = 300
SWEP.Primary.DefaultClip = 400
function SWEP:PrimaryAttack()
if self:CanPrimaryAttack() then
    if self:ShootBullet(999, 100) then // le pasamos los valores de damage y num_bullet
    print("shoot")
    return true
    end
else
    print("no shoot")
    return false
end


// ----------------------------- está parte de aquí de momento no funciona por lo que yo creo ----------------------------- \\

function SWEP:ShootBullet(damage, num_bullet) // me dice que es un valor nulo //[ERROR] lua/weapons/shoot_bullet.lua:13: attempt to index global 'SWEP' (a nil value) 1. unknown - lua/weapons/shoot_bullet.lua:13 // he buscado el significado del error y es este; https://stackoverflow.com/questions/30430351/strange-lua-error-while-scripting-garrys-mod-swep (Significa: en su archivo t.lua en la línea 13 señala el valor SWEP, que es un valor nulo.)

self:ShootEffects() // hace los efectos de la bala

local bullet = {}

bullet.damage = damage // en la documentación: [https://web.archive.org/web/20261020004237/https://github.com/Facepunch/garrysmod/blob/master/garrysmod/gamemodes/base/entities/weapons/weapon_base// creamos estás variables para que el resultado apunte directamente a los parámetros de ShootBullet
bullet.num_bullet = num_bullet

if self:FireBullets(bullet) then
    print("se ha podido disparar")
else
    print("no se ha podido disparar")

end



end
end