local function aplicarAjuste(som)
    if som:IsA("Sound") then
        if som:FindFirstChild("Configurado") then return end

        local marcador = Instance.new("BoolValue")
        marcador.Name = "Configurado"
        marcador.Parent = som

        som.Volume = 0.75

        local eq = Instance.new("EqualizerSoundEffect")
        eq.LowGain = 3.2
        eq.MidGain = -24
        eq.HighGain = 7
        eq.Parent = som

        local comp = Instance.new("CompressorSoundEffect")
        comp.Threshold = -12
        comp.Ratio = 2.5
        comp.Attack = 0.1
        comp.Release = 0.12
        comp.Parent = som
    end
end

for _, v in pairs(game:GetDescendants()) do
    aplicarAjuste(v)
end

game.DescendantAdded:Connect(aplicarAjuste)