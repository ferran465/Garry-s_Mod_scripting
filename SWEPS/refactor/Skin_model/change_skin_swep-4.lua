/// Comentario de cambio o de que quiero hacer
/// Comentario explicativo de código y que he hace

SWEP.PrintName = "Change_skin"
SWEP.ViewModel = "models/player/dewobedil/mortal_kombat/baby_default_p.mdl" // https://maurits.tv/data/garrysmod/wiki/wiki.garrysmod.com/index0e63.html hay que cojer las armas pequeñas ya que si no pasará que el arma será demasiado grande /// he podido poner un modelo solo hace falta ajustarlo a la SWEP
SWEP.Primary.Automatic = true
SWEP.Primary.Recoil = 1000
SWEP.Primary.ClipSize = 9999
SWEP.Primary.DefaultClip = 9999
SWEP.WorldModel = "models/player/dewobedil/mortal_kombat/baby_default_p.mdl" // como se vé des de fuera ya sea un jugador o simplemente probandolo en tercera persona en local y de momento se vé raro se vé como si estuviera encima mio el modelo y de pie

function SWEP:GetViewModelPosition(pos, ang)
    local rotacion_ang_arriba = ang:RotateAroundAxis(ang:Up(), 1) // devuelve hacia arriba pero en este caso mueve hacia la derecha por la posición en la que está orientada el bebe grácias a https://wiki.facepunch.com/gmod/PhysObj:RotateAroundAxis que nos permite rotar con la función de: RotateAroundAxis pasandole un argumento como el parámetro dado en la función para ver la posición del modelo 
    local rotacion_ang_adelante = ang:RotateAroundAxis(ang:Forward(), 1) // esto mueve hacia delante pero en este caso lo rota hacia el lado derecho y izquierdo si lo restas grácias a https://wiki.facepunch.com/gmod/PhysObj:RotateAroundAxis que nos permite rotar con la función de: RotateAroundAxis pasandole un argumento como el parámetro dado en la función para ver la posición del modelo
    local rotacion_ang_derecha = ang:RotateAroundAxis(ang:Right(), -110) // esto lo que hace es mover hacia la derecha pero lo rota hacia delante y lo restamos para que no esté detrás de nuestro cuerpo grácias a https://wiki.facepunch.com/gmod/PhysObj:RotateAroundAxis que nos permite rotar con la función de: RotateAroundAxis pasandole un argumento como el parámetro dado en la función para ver la posición del modelo

    return pos, ang // aplicamos con un return los parámetros dados en la función

end



function SWEP:PrimaryAttack()
    self:CanPrimaryAttack()
    self:ShootBullet(999)
    /// if "Weapon":IsWeaponVisible() then
        /// print("es visible")

    /// else
        /// print("no es visible")
    /// end

    /// para modelo mundial

end

function SWEP:TranslateFOV(fov)
    return fov * 1.20 // https://wiki.facepunch.com/gmod/WEAPON:TranslateFOV // hay que ir con cuidado con los valores ya que si no al pasarse gira todo un angulo del personaje y se vé la camará invertida
    // 0.50 para thirdperson // 1.20 para firstperson
end

if fov == number then // no lo pongo dentro de la función ya que si no se ejecuta en bucle
    print("ha podido cambiar el fov")
else
    print("no ha podido cambiar")
end