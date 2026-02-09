***Settings***
Library    SeleniumLibrary    timeout=1200s    implicit_wait=5s
Suite Setup    Open Browser    https://chiangmuan.igovapp.com    chrome
 
***Variables***
${USERNAME}    apiwitch2549@gmail.com
${PASSWORD}    !Thongyoy04152549
 
***Keywords***
Click Login Button On Homepage
    Wait Until Element Is Visible    //*[contains(text(),'เข้าสู่ระบบ')]    10s
    Click Element    //*[contains(text(),'เข้าสู่ระบบ')]
    Sleep    3s
 
Input LINE Email
    Wait Until Element Is Visible    //input[@placeholder='Email address']    10s
    Input Text    //input[@placeholder='Email address']    ${USERNAME}
 
Input LINE Password
    Wait Until Element Is Visible    //input[@placeholder='Password']    10s
    Input Text    //input[@placeholder='Password']    ${PASSWORD}
 
Click LINE Login Button
    Click Button    //button[contains(text(),'Log in')]
 
*** Test Cases ***

TC001 - Login and Wait for OTP
    Click Login Button On Homepage
    Input LINE Email
    Input LINE Password
    Click LINE Login Button
    Sleep    10s
    Capture Page Screenshot 
 