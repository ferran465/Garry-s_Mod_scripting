/// == que necesito o que pasa para arreglarlo

// == comentario explicativo y código explicativo


SWEP.PrintName = "shoot_object"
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
        local position_on_looking_at = self.Owner:GetEyeTrace() // GetEyeTrace sirve para obtener información de que está mirando el jugador en ese instante "https://wiki.facepunch.com/gmod/Player:GetEyeTrace" a diferencia de EyePos que calcula la posición de la cámara para saber donde estás mirando
        local entity = ents.Create("prop_physics") // sirve para crear una entidad con físicas vacia como un framework // a parte que creamos una varible para usarlo como atributo de métodos // una cosa muy importante es que prop_physics lo que hace es dar físicas al objeto o más bien dicho lo que hace es usar la entidad predeterminada para usar las demás funciones con todo lo que lleva por predeterminado // necesita de un string (string expected, got no value)
        print("create object")
        entity:SetModel("models/xqm/jetbody3_s5.mdl") // Lo que hace es que se pueda ver visualmente en el mapa // al cambiar el objeto se cambiará lo que spawnea // si ponemos un modelo que no es que no concuerda con el formato que necesita prop_physics lanzará este error: (prop prop_physics at 0 0 0 missing modelname) // a parte que me acabo de dar cuenta probandolo que tiene que ser todo lo que tenga formato .mdl que normalmente suele ser un objeto
        print("make a visual object")
        entity:SetPos(self.Owner:EyePos() + self.Owner:GetAimVector() * 1000) // es para ajustar la posición de donde sale el objeto // en esta wiki: "https://maurits.tv/data/garrysmod/wiki/wiki.garrysmod.com/indexbc4f.html" // si pusieramos solo EyePos lo que haria es que por predeterminado cuando le dieramos al botón de disparar se dispararia encima el objeto de nuestro cuerpo y si lo quitaramos y solo hubiera GetAimVector el objeto caeria por predetrminado en donde se spawnea el objeto al disparár así que EyePos lo que hace es: "https://wiki.facepunch.com/gmod/Entity:EyePos" (Devuelve la posición de la vista de un jugador/NPC.) y GetAim: "https://wiki.facepunch.com/gmod/Player:GetAimVector" (Devuelve la dirección en la que apunta el jugador.) en la que podemos ajustar la longitud al disparar multiplicandolo "*" y lo que falta explicar es GetOwner/Owner que lo que permite es que el que está disparando o ejecutando la acción sea el propietario al disparar para que cuando disparés no toque tu hitbox nada más nacer el proyectil o la bala: "https://wiki.facepunch.com/gmod/Entity:GetOwner" (Esta función se utiliza generalmente para desactivar las interacciones físicas en proyectiles disparados por su propietario, pero también se puede utilizar para la propiedad normal en caso de que las interacciones físicas no estén involucradas en absoluto. La pistola Gravity podrá recoger la entidad incluso si el propietario no puede chocar con ella, pero la pistola Physics no lo hará.)
        print("se ha podido lanzar")
        entity:Spawn() // spawnea el modelo 
        print("spawn model")
        local physics_object = entity:GetPhysicsObject() // es necesario poner las variables en local si no es para pruebas ya que si no si en multijugador dos o más personas utilizan el arma pueden llegar a colisionar y dar error ya que la variable seria global y no local para un único jugador y GetPhysicsObject devuelve la entidad del objeto que justamente se lo pasamos con entity ":" para que sepa cual és // una cosa muy importante que no me estaba dando cuenta era el orden y es que al consultar a la IA que era lo que pasaba cuando simplmente intentaba hacer un truco de poder pasar un if comparandolo con su valor del objeto aunque después me diera null al ejecutar la fuerza del disparo con ApplyForceCenter ya que physics_object me estaba dando null al no haber spawneado el objeto ya que cuando lo spawneas antes simplemente con GetPhysicsObject() obtendremos el objeto ya que si definimos antes la variable y la ejecutamos antes dará null al no saber cual es el objeto porque no se ha spawneado en el mapa antes daba: "[NULL PhysObject]" y ahora: [models/xqm/jetbody3_s5.mdl][Entity 78] que lo que nos dá es el modelo dentro del motor
        print(physics_object)
        if physics_object ~= nil then // he hecho un apaño aquí porque la función me devuelve null
            if physics_object:IsValid() then // con IsValid comprueba si el objeto es valido o no // https://wiki.facepunch.com/gmod/PhysCollide:IsValid (Devuelve 1 booleano Es válido o no.)
                print("es valido el objeto")
                local shooting_lenght = position_on_looking_at.HitPos:Length() // grácias a que la IA me dio la parte de la wiki de: "https://gmodwiki.com/Structures/TraceResult" después de estár mirando horas a la pantalla sin saber que era HitPos ahora puedo saber que es cada cosa a traves de la tabla de la wiki: (TraceResult) // creo que después de algunas horas he entendido HitPos sirve para saber La posición en la que ha acabado el objeto 
                if shooting_lenght == number then // después de algunas horas con la documentación le he consultado a la IA y me ha dicho que HitPos devuelve un número pensaba que devolvia una córdenada y realmente devuelve un número /// tengo pensado limpiar el código sin un shooting_lenght ya que al final no lo he utilizado
                    print("no se ha podido dar un trazado del disparo: ", shooting_lenght) // "no se ha podido dar un trazado del disparo: 	16203.078125" (el último número nos muestra en que cordenadas del motor se ha spawneado el objeto)
                    return false
                else
                    print("se ha podido dar un trazado del disparo: ", shooting_lenght)
                    apply_force = physics_object:ApplyForceCenter(self.Owner:GetAimVector():GetNormalized() * 100000000) // aquí pondremos GetAimVector para que sepa donde disparamos y con GetNormalized devuelve por defecto la longitud del vector base que en este caso es 1 "https://wiki.facepunch.com/gmod/Vector:GetNormalized" pero también lo podemos modificar con "https://wiki.facepunch.com/gmod/Vector:Length", "https://wiki.facepunch.com/gmod/Global.Vector", "https://wiki.facepunch.com/gmod/Vector" /// tengo que mirar como aplicar la fuerza al disparar: "https://maurits.tv/data/garrysmod/wiki/wiki.garrysmod.com/indexbc4f.html" // esto es un momento importante sé que suena penoso pero después de dias y de tensión y ansiedad le consulté a la IA que estaba mal y la cosa está en que solo pasando un vector y multiplicar un número ApplyForceCenter hacen lo demás
                    print("se ha podido aplicar la fuerza")
                end

                /// hay que acabar está parte

            else
                print("el objeto no es válido", physics_object)
                return false
            end
        else
            print("devuelve null")

        end
    else
        print("No ha sido possible lanzar ni atacar ni disparar")

end


end