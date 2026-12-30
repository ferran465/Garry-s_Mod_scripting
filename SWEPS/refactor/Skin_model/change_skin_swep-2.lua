/// Comentario de cambio o de que quiero hacer
/// Comentario explicativo de código y que he hace

SWEP.PrintName = "Change_skin"
SWEP.ViewModel = "models/player/dewobedil/mortal_kombat/baby_default_p.mdl" // https://maurits.tv/data/garrysmod/wiki/wiki.garrysmod.com/index0e63.html hay que cojer las armas pequeñas ya que si no pasará que el arma será demasiado grande /// he podido poner un modelo solo hace falta ajustarlo a la SWEP
SWEP.Primary.Automatic = true
SWEP.Primary.Recoil = 1000
SWEP.Primary.ClipSize = 9999
SWEP.Primary.DefaultClip = 9999


function SWEP:PrimaryAttack()
    self:CanPrimaryAttack()
    self:ShootBullet(999)

    ////esto aún no se está usando
    // local entity_model = ents.Create("prop_physics") 
    // print("se ha podido establecer el modelo: ", entity_weapon_model) 
    ////

    /// tengo pensado con un modelo de blender compilarlo a .mdl que aún no sé como se hace o otra opción es simplemente cojer un modelo ya hecho de la workshop pero lo importaré a Garry's Mod y lo pondré en la SWEP
end