***Settings***
Library    SeleniumLibrary    timeout=20s    implicit_wait=5s
 
 
***Variables***
${URL}        https://chiangmuan.igovapp.com/
${BROWSER}    chrome
 
 
***Keywords***
Open Website
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
 
Scroll Down To Services
    Wait Until Element Is Visible    xpath= //*[@id="root"]/div/main/section[1]/div/div[2]
    Click Element    xpath= //*[@id="root"]/div/main/section[1]/div/div[2]
 
 
Click Health Database
    Wait Until Element Is Visible    xpath= //*[@id="root"]/div/main/section[2]/div/a[1]
    Click Element    xpath= //*[@id="root"]/div/main/section[2]/div/a[1]/div
 
Scroll Down To Health History
    Wait Until Element Is Visible    xpath= //*[@id="root"]/div/main/section[2]/div/div[2]/div[1]/a   timeout=5s
    Scroll Element Into View         xpath= //*[@id="root"]/div/main/section[2]/div/div[2]/div[1]/a
    Click Element                    xpath= //*[@id="root"]/div/main/section[2]/div/div[2]/div[1]/a
 
 
***Test Cases***
Register Citizen Successfully
    Open Website
    Scroll Down To Services
    Click Health Database
    Scroll Down To Health History
    Sleep    40s