# omarchy-ungoogle-webappslauncher
Change the websapplauncher from chromium to ungoogle chromium (assuming it's from flatpak)

# why?
Obviously for privacy reasons but aside that

Currently chromium does not let you use Ublock Origin so when you want to screenshare youtube to discord you have to sit through ads. 

# discord
Discord will have issues with Web RTC when connecting to a call, to resolve this, open ungoogle chromium and go to chrome://flags > WebRTC IP policy = Defualt 

# ublock origin
Go to https://github.com/gorhill/uBlock/releases/
Download the .zip extract it, go to in ungoogle go to chrome://extensions/ > load unpacked > ublock extension folder

# Contributions
Feel free to contribute as this is very very basic and only supports the flatpak