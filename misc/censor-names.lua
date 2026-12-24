local v1 = false;
local v2 = {v3 = game:GetService("Players"); v4 = game:GetService("TextChatService"); v8 = "Mojoue"; v9 = 1};
local v10, v12 = v2.v3.LocalPlayer, {};
local v13 = function(v14)
    if type(v14) ~= "string" or v14 == "" then return v14; end;
    local v15, v16, v17, v18 = pcall(function() return v10.Name, v10.DisplayName, tostring(v10.UserId); end);
    if not v15 then if v1 then warn(v16); end; return v14; end;
    for _, v19 in ipairs({v16, v17, v18}) do if v19 ~= "" then v14 = v14:gsub(v19:gsub("(%W)", "%%%1"), v2.v8); end; end;
    return v14;
end;
pcall(function() v2.v4.OnIncomingMessage = function(v20) if not v20 then return; end; local v21 = Instance.new("TextChatMessageProperties"); v21.PrefixText, v21.Text = v13(v20.PrefixText or ""), v13(v20.Text or ""); return v21; end; end);
task.spawn(function() while task.wait(v2.v9) do pcall(function() for _, v24 in ipairs(game:GetDescendants()) do if v24:IsA("TextLabel") or v24:IsA("TextButton") or v24:IsA("TextBox") then v12[v24] = v12[v24] or v24.Text; v24.Text = v13(v12[v24]); end; end; end); end; end);
