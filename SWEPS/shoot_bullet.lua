SWEP.Primary.ClipSize = 300
SWEP.Primary.DefaultClip = 400
function SWEP:PrimaryAttack()
if self:CanPrimaryAttack() then
    if self:ShootBullet(999, 100) then // le pasamos los valores de damage y num_bullet
    print("shoot", CanPrimaryAttack) // shoot --> nil// devuelve nil el método CanPrimaryAttack()
    end
else
    print("no shoot")

end


// ----------------------------- está parte de aquí de momento no funciona por lo que yo creo ----------------------------- \\

function SWEP:ShootBullet(damage, num_bullet) // me dice que es un valor nulo //[ERROR] lua/weapons/shoot_bullet.lua:13: attempt to index global 'SWEP' (a nil value) 1. unknown - lua/weapons/shoot_bullet.lua:13 // he biscado el significado del error y es este; https://stackoverflow.com/questions/30430351/strange-lua-error-while-scripting-garrys-mod-swep (Significa: en su archivo t.lua en la línea 13 señala el valor SWEP, que es un valor nulo.)

self:ShootEffects() // hace los efectos de la bala

local bullet = {}

bullet.damage = damage // en la documentación: [https://web.archive.org/web/20261020004237/https://github.com/Facepunch/garrysmod/blob/master/garrysmod/gamemodes/base/entities/weapons/weapon_base/shared.lua#L132-L148] está escrito como si la variable se apuntará a si misma como un atributo // creo que lo he resueslto haciendo un video y es que se pone directamente apuntandose a si mismo el valor para que el parámetro del método ShootBullet que tiene los mismos nombres cuando se vaya a usar pues básicamente que se pongan los valores directamente // aunque realmente se los pasá directamente des de la función y aunque lo borres creo que se queda guardado en memória el valor de cuando dispáras
bullet.num_bullet = num_bullet

if self:FireBullets(bullet) then
    print("se ha podido disparar", FireBullets)
else
    print("no se ha podido disparar", FireBullets)

end



end
end

