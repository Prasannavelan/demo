*** Settings ***
Resource    task_keywords.robot

*** Test Cases ***
TC01
    when login into a website
    Scroll to the required section, click the link, navigate to the download option, download the ZIP file, extract it, and open all extracted files.
