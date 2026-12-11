*** Settings ***
Library    SeleniumLibrary
Library    Process


Variables    C:/Users/PrasannavelanMadhava/OneDrive - Archimedis Digital/Documents/Python/Robot framework/data.py
Variables    C:/Users/PrasannavelanMadhava/OneDrive - Archimedis Digital/Documents/Python/Robot framework/xpath.py
Resource    C:/Users/PrasannavelanMadhava/OneDrive - Archimedis Digital/Documents/Python/Robot framework/support.robot

*** Keywords ***
when login into a website 
    Website Should Be Opened    ${URL}    ${Browser}

Scroll to the required section, click the link, navigate to the download option, download the ZIP file, extract it, and open all extracted files.
    Required Section Should Be Displayed, File Should Be Downloaded and Extracted Successfully, and All Extracted Files Should Be Opened Successfully.




Required Section Should Be Displayed, File Should Be Downloaded and Extracted Successfully, and All Extracted Files Should Be Opened Successfully.
    Scroll Element Into View    ${conversational_ui_xpath}
    Sleep    2s
    Capture Page Screenshot

    Click Element    ${telerik_ui_xpath}
    Sleep    1s
    Capture Page Screenshot

    Scroll Element Into View    ${download_file_xpath}
    Sleep    2s
    Capture Page Screenshot
    Click Element    ${download_file_xpath}
    Sleep    6s

    Run Process    python    unzip.py
    Sleep    3s




    Close All Browsers
