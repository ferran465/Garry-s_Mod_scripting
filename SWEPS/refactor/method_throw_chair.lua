function SWEP:PrimaryAttack()
   valor_Throw_Chair = self:ThrowChair()
   if valor_Throw_Chair then
    print(valor_Throw_Chair)

   else
    print("no se puede dar el resultado")
end

end