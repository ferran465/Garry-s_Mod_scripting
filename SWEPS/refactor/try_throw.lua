function SWEP:throw_attack() // faltaba llamar a la función pero ahora falta que lanze el objeto



end



function SWEP:PrimaryAttack()
    self:throw_attack("models/props_c17/FurnitureCouch001a.mdl")
    print("se ha podido")

end