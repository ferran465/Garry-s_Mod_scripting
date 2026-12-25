SWEP.PrintName = "baby_gun" // esto es el nombre que tiene la SWEP es decir la arma
SWEP.Author = "Ferran_Swep" // Esto es como quieres que se vea el nombre de quien ha creado la SWEP
SWEP.Primary.Sound = "weapons/baby_sound_ahhh.wav" // redirige a la ruta de sound con el nombre del sonido lo que pasa es que no hace falta especificarle a Lua en que ruta completa está el ya sabe donde está Weapons y todo eso grácias a PrimarySound
SWEP.ViewModelFOV = 50 // elegir el fov
SWEP.Primary.Damage = 10 // elegir cuanto daño va a hacer
SWEP.Primary.DefaultClip = 9999 // Aquí con DefaultClip decimos cuanto munición tenemos cada vez que obtienes la SWEP por primera vez 
SWEP.Primary.TakeAmmo = 1 // con TakeAmmo decimos cuanta munición utilizamos cada vez que disparamos
SWEP.Primary.ClipSize = 9999 // cuanta munición tiene el cargador del primer cañon
SWEP.Secondary.ClipSize = 9999 // cuanta munición tiene el cargador del segundo cañon
SWEP.Secondary.DefaultClip = 9999 // cuanta municioón tiene de primeras cuando cojes el arma el segundo cañon
SWEP.Primary.Recoil = 90 // cuanto retroceso tiene el fuego primario
SWEP.Secondary.NumberofShots = 10
SWEP.Secondary.Sound = "weapons/goofy_ahh.wav"

function SWEP:PrimaryAttack() // acabo de entender una cosa importantisima y es que si no pones cuando declarás la función el SWEP delante no va a detectar los self porque no podrá acceder por así decirlo a los atributos es en este caso són variables
    if self:CanPrimaryAttack() then // acceder al método con : al primer ataque
        print("ataque")
        self:EmitSound(self.Primary.Sound) // Emitsound emite el sonido pasandole como parámetro la variable // hay otra cosa y es que cuando ya sea en una Wiki o en documentación no te pone lo que devuelve pobablemente devuelve nulo // y otra cosa que me ha llamado la atención es que aquí puedes crear funciones es decir puedes crear una mecánica nueva pero de normal usas mecánicas que defines pero también puedes usar funciones que te dán el framework hecho para que lo completes tu con la lógica // can primary CanPrimaryAttack devuelve bool es decir: https://web.archive.org/web/20261019032625/https://wiki.facepunch.com/gmod/WEAPON:CanPrimaryAttack
        print("se ha podido emitir el sonido '1' ") // acabo de aprender una cosa fundamental y es que anteriormente cuando hacia la acción se tragaba el else y no entendia la explicación cuando he consultado este dato en la IA justamente mi cabeza ha mecánizado que los métodos sin ningún tipo de retorno són mejores sin flujos ya que puede ser confusos al devolverte nil/nulo y eso hace que el propio lenguaje salte en este caso al else porque lo ve como que no se ha ejecutado cuando en realidad si lo ha hecho 
        self:ShootBullet(900, 100)
        print("se ha podido disparar '1' ")
    return true

    else
        print("no se ha podido atacar ni emitir el sónido '1' ")
        return false
    end
end

function SWEP:SecondaryAttack() // este es igual que el primer hook solo que en vez de ir por el primer ataque/cañon va por el segundo cañon
    if self:CanSecondaryAttack() then
        print("ataque '2' ")
            self:EmitSound(self.Secondary.Sound) // al emitir un sónido no me ha dejado lo siguiente que muestra Garry's (*** Invalid sample rate (48000) for sound 'weapons\soy_bien_peruano.wav', must be 44100, 22050 or 11025.) // dice que tiene una frequencia de muestreo leido de: "https://osgmod.com/en/help/gmod-sounds-supported-formats" 48000 por el sonido y que es invalido y que el sónido necesita una frequencia de muestreo de: 44100, 22050 o 11025 // he probado con un sonido más corto y sale lo mismo: (*** Invalid sample rate (48000) for sound 'weapons\goofy_ahh.wav', must be 44100, 22050 or 11025.) // para entender que es una sequencia de muestreo es básicamente un sample es decir una pista y lo que haces con eso es calcular que frequencia tiene ese sample es decir voz = v, guitarra = g, bajo = b, mix = m si quisieramos sumar todo por ejemplo seria algo así: m[num] = v[num] + g[num] + b[num] a eso igualmente le podemos sumar, restar, dividir o multiplicar dependiendo del sample 
            print("se ha podido emitir el sónido '2' ")
            self:ShootBullet(1500, 200)
            print("se ha podido disparar '2' ")
    return true

    else
        print("no se ha podido atacar ni emitir el sonido '2' ")
        return false
    end
end