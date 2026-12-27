local SoundService = game:GetService("SoundService")

local function aplicarAjuste(som)
    if som:IsA("Sound") then
        if som:FindFirstChild("Configurado") then return end

        local marcador = Instance.new("BoolValue")
        marcador.Name = "Configurado"
        marcador.Parent = som

        local eq = Instance.new("EqualizerSoundEffect")
        eq.LowGain = 3.5
        eq.MidGain = -2
        eq.HighGain = 6
        eq.Parent = som

        local comp = Instance.new("CompressorSoundEffect")
        comp.Threshold = -18
        comp.Ratio = 3.5
        comp.Attack = 0.004
        comp.Release = 0.18
        comp.Parent = som
    end
end

for _, v in pairs(game:GetDescendants()) do
    aplicarAjuste(v)
end

game.DescendantAdded:Connect(aplicarAjuste)