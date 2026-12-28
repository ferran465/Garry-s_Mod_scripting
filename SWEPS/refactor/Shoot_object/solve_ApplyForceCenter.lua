function SWEP:PrimaryAttack()
if self:CanPrimaryAttack() then
    object = ents.Create("prop_physics")
    print("create entity")
    object:SetModel("models/props_c17/FurnitureBathtub001a.mdl")
    print("assign model")
    object:Spawn()
    print("Spawning")
    object:SetPos(self.Owner:EyePos() + self.Owner:GetAimVector() * 1000) // no podemos poner una "," porque si no estamos diciendo que va junto EyePos() y GetAimVector() y lo que pasa es que se spawnea encima nuestro grácias a EyePos porque sabe donde estamos mirando y con GetAimVector simplemente sabe la direccion en donde apuntamos 
    local get_physics = object:GetPhysicsObject()
    print(mass)
    if get_physics:IsValid() then
        local force_center = get_physics:ApplyForceCenter(mass)
        if force_center then
            print("se ha podido aplicar", force_center)
        else
            print("no se ha podido aplicar la fuerza", force_center)
            return false
        end
    else
        print("no es valido el objeto")
    end

else
    print("none")
end
end