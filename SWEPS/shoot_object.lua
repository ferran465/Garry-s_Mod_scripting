/// == que necesito o que pasa para arreglarlo

// == comentario explicativo

SWEP.PrintName = "shoot_chair.lua"
SWEP.Primary.Damage = 10
SWEP.Primary.DefaultClip = 9999
SWEP.ViewModelFOV = 70
SWEP.Primary.TakeAmmo = 1
SWEP.Primary.ClipSize = 9999
SWEP.Secondary.ClipSize = 9999

function SWEP:PrimaryAttack()
    if self:CanPrimaryAttack() then
        print("can attack")
        self:ShootBullet()
        print("shoot")
        entity = ents.Create("prop_physics") // sirve para crear un objeto vacio como un framework // a parte que creamos una varible para usarlo como atributo de métodos // una cosa muy importante es que prop_physics lo que hace es dar físicas al objeto es decir masa, volumen etc es decir predeterminada del juego // necesita de un string (string expected, got no value)
        print("create object")
        entity:SetModel("models/xqm/jetbody3_s5.mdl") // Lo que hace es que se pueda ver visualmente en el mapa // al cambiar el objeto se cambiará lo que spawnea // si ponemos un modelo que no es que no concuerda con el formato que necesita prop_physics lanzará este error: (prop prop_physics at 0 0 0 missing modelname) // a parte que me acabo de dar cuenta probandolo que tiene que ser todo lo que tenga formato .mdl que normalmente suele ser un objeto
        print("make a visual object")
        entity:SetPos(self.Owner:EyePos() + self.Owner:GetAimVector() * 1000) // es para ajustar la posición de donde sale el objeto // en esta wiki: "https://maurits.tv/data/garrysmod/wiki/wiki.garrysmod.com/indexbc4f.html" // el propio editor nos dice que Owner está obsoleto con Deprecated y que usemos GetOwener pero cuando vamos a usarlo esto es lo que nos dice el motor de Garry's: [ERROR] lua/weapons/shoot_object.lua:27: attempt to index field 'GetOwner' (a function value)  1. unknown - lua/weapons/shoot_object.lua:27 // si pusieramos solo EyePos lo que haria es que por predeterminado cuando le dieramos al botón de disparar se dispararia encima el objeto de nuestro cuerpo y si lo quitaramos y solo hubiera GetAimVector el Vector estaría por predetrminado en donde se spawnea el objeto al disparár así que EyePos lo que hace es: "https://wiki.facepunch.com/gmod/Entity:EyePos" (Devuelve la posición de la vista de un jugador/NPC.) y GetAim: "https://wiki.facepunch.com/gmod/Player:GetAimVector" (Devuelve la dirección en la que apunta el jugador.) en la que podemos ajustar la longitud al disparar multiplicandolo "*" y lo que falta explicar es GetOwner/Owner que lo que permite es que el que está disparando o ejecutando la acción sea el propietario al disparar para que cuando disparés no toque tu hitbox nada más nacer el proyectil o la bala: "https://wiki.facepunch.com/gmod/Entity:GetOwner" (Esta función se utiliza generalmente para desactivar las interacciones físicas en proyectiles disparados por su propietario, pero también se puede utilizar para la propiedad normal en caso de que las interacciones físicas no estén involucradas en absoluto. La pistola Gravity podrá recoger la entidad incluso si el propietario no puede chocar con ella, pero la pistola Physics no lo hará.)
        print("se ha podido lanzar")
        entity:Spawn() // spawnea el modelo
        print("spawn model")
    else
        print("No ha sido possible lanzar ni atacar ni disparar")

end


end