*** Settings ***
Library    SeleniumLibrary
Library    ../Libraries/CustomLibraries.py
Variables    ../Variables/variables.py

Suite Setup    Launch Browser
*** Variables ***


*** Test Cases ***
TEST-000001
    Wait Until Element Is Visible    //div[@class="RaLogin-avatar"]
    Login User
    Wait Until Element Is Visible    //div[@class="layout css-1lqan3w"]   

TEST-000002
    ${users}    Get Random Users
    Go To Customers Page
    
    FOR    ${i}    IN    @{users}
        Create User    ${i}
        Go To Customers Page
        Verify User is Added    ${i}
    END


*** Keywords ***
Launch Browser    
    [Arguments]    ${url}=${URL}    ${element_to_wait}=${login_txt_username}
    Open Browser    ${url}    chrome    options=add_argument("--start-maximized")

Login User
    [Arguments]    ${username}=${USERNAME}    ${password}=${PASSWORD}
    Input Text    ${login_txt_username}    ${username}
    Input Text    ${login_txt_password}    ${password}
    Click Button    ${login_btn_submit}

Go To Customers Page
    Click Element    ${nav_btn_customers}
    Wait Until Element Is Visible    //table/tbody//tr


Create User
    [Arguments]    ${user}
        Click Element    ${customers_btn_create}
        Wait Until Element Is Visible    ${customers_txt_firstname}
        Input Text    ${customers_txt_firstname}    ${user["name"].split(" ")[0]}
        Input Text    ${customers_txt_lastname}    ${user["name"].split(" ")[1]}
        Input Text    ${customers_txt_email}    ${user["email"]}
        Input Text    ${customers_txt_birthday}    ${user["birthday"]}
        Input Text    ${customers_txt_address}    ${user["address"]["street"]} ${user["address"]["suite"]}
        Input Text    ${customers_txt_city}    ${user["address"]["city"]}
        Input Text    ${customers_txt_stateAbbr}    ${user["stateAbbr"]}
        Input Text    ${customers_txt_zipcode}    ${user["address"]["zipcode"]}
        Input Text    ${customers_txt_password}    ${user["password"]}
        Input Text    ${customers_txt_confirm_password}    ${user["password"]}
        Click Button    ${customers_btn_save}
        Wait Until Page Contains    Customer created


Verify User is Added
    [Arguments]    ${user}
    Sleep    2s
    Wait Until Page Contains    ${user["name"]}
    ${fetched_name}    Get Text     ((//table//tbody//tr)[1]//td)[2]
    IF    "\\n" in """${fetched_name}"""
        ${fetched_name}    Evaluate    """${fetched_name}""".replace("\\n","")[1:]
    END
    Should Be Equal As Strings     ${user["name"]}    ${fetched_name}
    Log To Console    ${fetched_name}
    

