*** Settings ***
Library    SeleniumLibrary
Variables    ../Variables/customerpage.py
Resource    App.resource

*** Keywords ***
Go To Customers Page
    Click Element    ${nav_btn_customers}
    Wait Until Element Is Visible    //table/tbody//tr


Create Customer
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


Verify Customer is Added
    [Arguments]    ${user}
    Go To Customers Page
    Refresh Current Page
    ${fetched_name}    Get Text     ((${table_row})[1]//td)[2]
    IF    "\\n" in """${fetched_name}"""
        ${fetched_name}    Evaluate    """${fetched_name}""".replace("\\n","")[1:]
    END
    Should Contain     ${user["name"]}    ${fetched_name}
    Log To Console    ${fetched_name}
    

