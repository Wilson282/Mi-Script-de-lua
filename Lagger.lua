-- LocalScript
local button = script.Parent
local active = false

button.MouseButton1Click:Connect(function()
    active = not active
    
    if active then
        button.Text = "LAG ON 🔥"
        spawn(function()
            while active do
                -- Crea basura rápida
                for i = 1, 800 do
                    local v = Instance.new("Vector3Value")
                    v.Value = Vector3.new(math.random(-9999,9999),0,0)
                    v.Parent = game:GetService("ReplicatedStorage")
                end
                
                -- Intenta saturar un poco la red (cuidado, puede ser detectado)
                pcall(function()
                    game:GetService("ReplicatedStorage"):ClearAllChildren()
                end)
                
                task.wait(0.03)
            end
        end)
    else
        button.Text = "LAG OFF"
    end
end)
