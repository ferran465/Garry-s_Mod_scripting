SWEP.Printname = "Change_skin"
SWEP.ViewModel = "models/weapons/cstrike/c_rif_ak47.mdl" // https://maurits.tv/data/garrysmod/wiki/wiki.garrysmod.com/index0e63.html hay que cojer las armas pequeñas ya que si no pasará que el arma será demasiado grande
SWEP.Primary.Automatic = true
SWEP.Primary.Recoil = 50


function SWEP:PrimaryAttack()
    self:CanPrimaryAttack()
    self:ShootBullet()

end