
return function (env)
    
    for variable, value in pairs(env) do
        hl.env(variable, value)
    end

end
