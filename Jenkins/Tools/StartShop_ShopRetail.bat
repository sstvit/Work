chcp 65001
taskkill /IM TestComplete.exe /F
taskkill /IM Shop.exe /F
"C:\Program Files (x86)\Automated QA\TestComplete 7\Bin\TestComplete.exe" "D:\TestComplete\DelphiTest\DelphiTest.pjs" /r /p:TestUI /u:StartShop_ShopRetail /rt:StartShop_ShopRetail  /exit
