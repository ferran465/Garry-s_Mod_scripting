/// == que necesito

// == comentario explicativo

SWEP.PrintName = "shoot_chair.lua"
SWEP.Primary.Damage = 10
SWEP.Primary.DefaultClip = 9999
SWEP.ViewModelFOV = 70
SWEP.Primary.TakeAmmo = 1
SWEP.Primary.ClipSize = 9999
SWEP.Secondary.ClipSize = 9999

function SWEP:throw_attack(throw_object)

end


function SWEP:PrimaryAttack()
    if self:CanPrimaryAttack() then
        print("can attack")
        self:ShootBullet()
        print("shoot")
        entity = ents.Create("prop_physics") // sirve para crear un objeto vacio como un framework // a parte que creamos una varible para usarlo como atributo de métodos // una cosa muy importante es que prop_physics lo que hace es dar físicas al objeto es decir masa, volumen etc es decir predeterminada del juego
        entity:SetModel("models/props_c17/FurnitureBathtub001a.mdl") // Lo que hace es que se pueda ver visualmente en el mapa
        entity:Spawn() // spawnea el modelo
        self:throw_attack("models/props_c17/FurnitureBathtub001a.mdl") // Cuando pasamos el parámetro de ThrowChair cojemos copiando el portapapeles de cualquier objeto de garry's en el que nos dará una ruta  /// necesito que lanze algo porque ahora mismo pasa por el print pero no lanza nada
        print("se ha podido lanzar") // pasa por aquí es decir que se ejecuta el método o la función
    else
        print("No ha sido possible lanzar ni atacar ni disparar")

end


end