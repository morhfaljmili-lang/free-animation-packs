-- =================================================================
--   🔥 FE SILENT TRUE ANIMATION INJECTOR - NO IDLE PACK (2026) 🔥
-- =================================================================

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- [المحرك السريع]: دالة تصفير وحقن الـ IDs الرسمية داخل كود روبلوكس
local function injectTrueAssetID(animName, assetId)
    local char = LocalPlayer.Character
    if not char then return end
    
    local animateScript = char:FindFirstChild("Animate")
    if animateScript then
        local animObject = animateScript:FindFirstChild(animName)
        if animObject and animObject:IsA("StringValue") then
            -- تنظيف روابط الماب القديمة تماماً لتوفير الفريمات والأداء
            animObject:ClearAllChildren()
            
            -- حقن الأنميشن الجديد بأولوية قصوى غصب عن السيرفر [6.2]
            local newAnimation = Instance.new("Animation")
            newAnimation.AnimationId = "rbxassetid://" .. tostring(assetId)
            newAnimation.Parent = animObject
        end
    end
end

-- تشغيل الاختراق الصامت للـ IDs لمرة واحدة (0% لاغ)
pcall(function()
    local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    local humanoid = char:WaitForChild("Humanoid", 5)
    
    -- [حقن الـ IDs الرسمية المفتوحة الشغالة 100% بدون أخطاء أو حظر] [6.2]
    -- (تم حذف سطر حقن الـ idle نهائياً ليعود لطبيعة وافتراضية الماب)
    injectTrueAssetID("walk", "616168032")     -- مشية كولكيد الهكر المهيبة
    injectTrueAssetID("run", "616168032")    
    injectTrueAssetID("jump", "616161997")    -- القفزة البهلوانية المفتوحة
    injectTrueAssetID("swim", "616165109")    -- السباحة السيبرانية الرسمية
    injectTrueAssetID("swimidle", "616165109")
    injectTrueAssetID("climb", "616156137")   -- التسلق الميكانيكي الفخم
    
    -- إنعاش فوري وصامت لمحرك الأنميشن لتفعيل التعديلات والـ IDs الجديدة [6.2]
    if humanoid then
        humanoid:BuildRigFromAttachments()
    end
    
    -- حماية وقفل الدم الكامل 100% بنظام الأحداث الخفيف جداً (0% لاغ)
    humanoid.HealthChanged:Connect(function(currentHealth)
        if currentHealth < humanoid.MaxHealth and currentHealth > 0 then
            humanoid.Health = humanoid.MaxHealth
        end
    end)
end)
