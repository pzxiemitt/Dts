local SoundService = game:GetService("SoundService")

local function aplicarAjuste(som)
    if som:IsA("Sound") then
        if som:FindFirstChild("Configurado") then return end

        local marcador = Instance.new("BoolValue")
        marcador.Name = "Configurado"
        marcador.Parent = som

        local eq = Instance.new("EqualizerSoundEffect")
        eq.LowGain = -20
        eq.MidGain = 10
        eq.HighGain = -5
        eq.Parent = som

        local comp = Instance.new("CompressorSoundEffect")
        comp.Threshold = -24
        comp.Ratio = 3
        comp.Attack = 0.01
        comp.Release = 0.12
        comp.Parent = som
    end
end

for _, v in pairs(game:GetDescendants()) do
    aplicarAjuste(v)
end

game.DescendantAdded:Connect(aplicarAjuste)