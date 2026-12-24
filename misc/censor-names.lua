local v1 = false;
local v2 = {v3 = game:GetService("Players"); v4 = game:GetService("TextChatService"); v8 = "CENSORED"; v9 = 1};
local v10, v12, v27, v28 = v2.v3.LocalPlayer, {}, {}, {};
local v13 = function(v14)
	if type(v14) ~= "string" or v14 == "" then return v14; end;
	local v15, v16, v17, v18 = pcall(function() return v10.Name, v10.DisplayName, tostring(v10.UserId); end);
	if not v15 then if v1 then warn(v16); end; return v14; end;
	for _, v19 in ipairs({v16, v17, v18}) do if type(v19) == "string" and #v19 > 0 then v14 = v14:gsub(v19:gsub("(%W)", "%%%1"), v2.v8); end; end;
	return v14;
end;
local v29 = function(v24)
	if v28[v24] or not v24:IsA("TextLabel") and not v24:IsA("TextButton") and not v24:IsA("TextBox") then return; end;
	v28[v24] = true; pcall(function() v12[v24] = v24.Text; v24.Text = v13(v24.Text); v27[v24] = v24:GetPropertyChangedSignal("Text"):Connect(function() local v30 = v24.Text; if v30 ~= v12[v24] then local v31 = v13(v30); if v31 ~= v30 then v12[v24] = v30; v24.Text = v31; end; end; end); end);
end;
pcall(function() v2.v4.OnIncomingMessage = function(v20) if not v20 then return; end; local v21 = Instance.new("TextChatMessageProperties"); v21.PrefixText, v21.Text = v13(v20.PrefixText or ""), v13(v20.Text or ""); return v21; end; end);
game.DescendantAdded:Connect(v29);
task.spawn(function() while task.wait(v2.v9) do local v32 = v10 and v10:FindFirstChildOfClass("PlayerGui"); if v32 then for _, v24 in ipairs(v32:GetDescendants()) do v29(v24); end; end; end; end);
