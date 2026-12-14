# Criminal Base Car Flight Script

روبلاكس سكربت سيرفر لإنشاء سيارة تخترق الجدار، تطير، ثم تواصل السرعة.

## إعداد الماب

ضع العناصر التالية داخل `Workspace` بأسماء مطابقة:

| العنصر | الاسم الافتراضي |
|---|---|
| موديل السيارة | `BaseCar` |
| الجدار القابل للكسر | `BreakableWall` |
| منطقة تشغيل التأثير | `CarFlightTrigger` |

يمكن تغيير الأسماء والقيم في بداية ملف:

`ServerScriptService/CriminalBaseCarFlight.server.lua`

الافتراضات المهمة:

- `BOOST_SPEED = 180`
- `FLIGHT_TIME = 2.5`
- `COOLDOWN = 8`
- يجب أن يكون موديل السيارة يحتوي على `VehicleSeat` أو `HumanoidRootPart` أو BasePart واحد على الأقل.
- منطقة التشغيل يجب أن تكون `BasePart` ثم يتم تعيينها شفافاً وغير قابلة للتصادم تلقائياً.

ضع السكربت داخل:

`ServerScriptService`
