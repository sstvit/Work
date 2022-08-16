::cd/d D:\View\Develop\Work ::Укажите свой путь к папке Work
cd ..
cd ..
git checkout "Develop"
git pull origin Develop
cd Adv
git checkout "Develop"
git pull origin Develop
cd ..
cd Domain
git checkout "Develop"
git pull origin Develop
cd ..
cd Masterpiece
git checkout "Develop"
git pull origin Develop
cd ..
cd Retail
git checkout "Develop"
git pull origin Develop
cd ..
cd Services
git checkout --recurse-submodules --progress "Develop"
git pull origin Develop
:: Begin Сабмодули Services
cd AS2
git checkout "master"
git pull origin master
cd ..
cd AS2Service
git checkout "SystemService"
git pull origin SystemService
cd ..
cd Cinema
git checkout "master"
git pull origin master
cd ..
cd Diadoc 
git checkout "master"
git pull origin master
cd ..
cd EDI
git checkout "master"
git pull origin master
cd ..
cd ShopApplicationsService 
git checkout "master"
git pull origin master
cd ..
cd SmsAero
git checkout "master"
git pull origin master
cd ..
:: End Сабмодули Services
cd ..
cd ThirdParty
git checkout --recurse-submodules --progress "Develop"
git pull origin Develop
:: Begin Сабмодули ThirdParty
cd BarcodeStudio
git checkout "master"
git pull origin master
cd ..
cd CustomContainersPack
git checkout "master"
git pull origin master
cd ..
cd DevExpress 
git checkout "master"
git pull origin master
cd ..
cd DSPack 
git checkout "master"
git pull origin master
cd ..
cd DUnitX
git checkout "master"
git pull origin master
cd ..
cd EControl 
git checkout "master"
git pull origin master
cd ..
cd Ehlib  
git checkout "master"
git pull origin master
cd ..
cd Exif 
git checkout "master"
git pull origin master
cd ..
cd FastReport  
git checkout "master"
git pull origin master
cd ..
cd Flexcel  
git checkout "master"
git pull origin master
cd ..
cd Indy
git checkout "master"
git pull origin master
cd ..
cd KKM  
git checkout "master"
git pull origin master
cd ..
cd KnockOff  
git checkout "FMX"
git pull origin FMX
cd ..
cd MVC   
git checkout "SMSAero"
git pull origin SMSAero
cd ..
cd ODAC  
git checkout "11.2.5"
git pull origin 11.2.5
cd ..
::cd PascalScript  
::git checkout "master"
::git pull origin master
::cd ..
cd Spring4d    
git checkout "git-data-master"
git pull origin git-data-master
cd ..
cd SynEdit    
git checkout "master"
git pull origin master
cd ..
cd UniDAC    
git checkout "master"
git pull origin master
cd ..
cd Virtual-TreeView    
git checkout "master"
git pull origin master
cd ..
:: End Сабмодули ThirdParty
cd ..
cd Tools
git checkout "Develop"
git pull origin Develop
:: Begin Сабмодули Tools
::cd CnVcl
::git checkout "master"
::git pull origin master
::cd ..
::cd CnWizard 
::git checkout "SystemService"
::git pull origin SystemService
::cd ..
cd FMX-Container 
git checkout "master"
git pull origin master
cd ..
cd JEDIVCSToGit 
git checkout "Mega"
git pull origin Mega
cd ..
:: End Сабмодули Tools
cd ..
exit
