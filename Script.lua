local function aplicarAjuste(som)
    if som:IsA("Sound") then
        if som:FindFirstChild("Configurado") then return end

        local marcador = Instance.new("BoolValue")
        marcador.Name = "Configurado"
        marcador.Parent = som

        som.Volume = 0.75

        local eq = Instance.new("EqualizerSoundEffect")
        eq.LowGain = 2.5
        eq.MidGain = -7.5
        eq.HighGain = -8.3
        eq.Parent = som

        local comp = Instance.new("CompressorSoundEffect")
        comp.Threshold = -12
        comp.Ratio = 3
        comp.Attack = 0.1
        comp.Release = 0.12
        comp.Parent = som
    end
end

for _, v in pairs(game:GetDescendants()) do
    aplicarAjuste(v)
end

game.DescendantAdded:Connect(aplicarAjuste)