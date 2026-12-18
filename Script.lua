local SoundService = game:GetService("SoundService")

local function aplicarAjuste(som)
    if som:IsA("Sound") then
        if som:FindFirstChild("Configurado") then return end

        local marcador = Instance.new("BoolValue")
        marcador.Name = "Configurado"
        marcador.Parent = som

        local eq = Instance.new("EqualizerSoundEffect")
        eq.LowGain = 4
        eq.MidGain = -7
        eq.HighGain = -4
        eq.Parent = som

        local comp = Instance.new("CompressorSoundEffect")
        comp.Threshold = -11
        comp.Ratio = 4
        comp.Attack = 0.01
        comp.Release = 0.12
        comp.Parent = som
    end
end

for _, v in pairs(game:GetDescendants()) do
    aplicarAjuste(v)
end

game.DescendantAdded:Connect(aplicarAjuste)