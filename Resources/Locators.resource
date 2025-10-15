*** Variables ***
# ===== Page anchor =====
${PAGE_ANCHOR}      xpath=//*[@id="post-579"]/div/div/div/div/div[2]/div/div[2]/div/h1/span[@id="Section_of_Buttons"]

# ===== 12 Buttons (Section of Buttons) =====
${BTN1}     xpath=//*[@id="post-579"]/div/div/div/div/div[3]/div[1]/div[1]/a
${BTN2}     xpath=//*[@id="post-579"]/div/div/div/div/div[3]/div[1]/div[2]/a
${BTN3}     xpath=//*[@id="post-579"]/div/div/div/div/div[3]/div[1]/div[3]/a
${BTN4}     xpath=//*[@id="post-579"]/div/div/div/div/div[3]/div[2]/div[1]/a
${BTN5}     xpath=//*[@id="post-579"]/div/div/div/div/div[3]/div[2]/div[2]/a
${BTN6}     xpath=//*[@id="post-579"]/div/div/div/div/div[3]/div[2]/div[3]/a
${BTN7}     xpath=//*[@id="post-579"]/div/div/div/div/div[3]/div[3]/div[1]/a
${BTN8}     xpath=//*[@id="post-579"]/div/div/div/div/div[3]/div[3]/div[2]/a
${BTN9}     xpath=//*[@id="post-579"]/div/div/div/div/div[3]/div[3]/div[3]/a
${BTN10}    xpath=//*[@id="post-579"]/div/div/div/div/div[3]/div[4]/div[1]/a
${BTN11}    xpath=//*[@id="post-579"]/div/div/div/div/div[3]/div[4]/div[2]/a
${BTN12}    xpath=//*[@id="post-579"]/div/div/div/div/div[3]/div[4]/div[3]/a

# ===== 10 Social Media "Follow" links =====
${SOCIAL1}      xpath=//*[@id="post-579"]/div/div/div/div/div[5]/div[1]/ul[1]/li/a
${SOCIAL2}      xpath=//*[@id="post-579"]/div/div/div/div/div[5]/div[1]/ul[2]/li/a
${SOCIAL3}      xpath=//*[@id="post-579"]/div/div/div/div/div[5]/div[1]/ul[3]/li/a
${SOCIAL4}      xpath=//*[@id="post-579"]/div/div/div/div/div[5]/div[1]/ul[4]/li/a
${SOCIAL5}      xpath=//*[@id="post-579"]/div/div/div/div/div[5]/div[1]/ul[5]/li/a
${SOCIAL6}      xpath=//*[@id="post-579"]/div/div/div/div/div[5]/div[2]/ul[1]/li/a
${SOCIAL7}      xpath=//*[@id="post-579"]/div/div/div/div/div[5]/div[2]/ul[2]/li/a
${SOCIAL8}      xpath=//*[@id="post-579"]/div/div/div/div/div[5]/div[2]/ul[3]/li/a
${SOCIAL9}      xpath=//*[@id="post-579"]/div/div/div/div/div[5]/div[2]/ul[4]/li/a
${SOCIAL10}     xpath=//*[@id="post-579"]/div/div/div/div/div[5]/div[2]/ul[5]/li/a

# ===== Toggle =====
${TOGGLE_HEADER}    xpath=//*[@id="A_toggle"]    
${TOGGLE_CONTENT}   xpath=//*[@id="post-579"]/div/div/div/div/div[7]/div[2]/div[3]/div

# ===== First Contact Form (id et_pb_contact_form_0) =====
${FORM_NAME}        xpath=//*[@id="et_pb_contact_name_0"]
${FORM_EMAIL}       xpath=//*[@id="et_pb_contact_email_0"]
${FORM_MESSAGE}     xpath=//*[@id="et_pb_contact_message_0"]
${FORM_CAPTCHA_Q}   xpath=//*[@id="et_pb_contact_form_0"]/div[2]/form/div/div/p/span
${FORM_CAPTCHA_A}   xpath=//*[@id="et_pb_contact_form_0"]/div[2]/form/div/div/p/input
${FORM_SUBMIT}      xpath=//*[@id="et_pb_contact_form_0"]/div[2]/form/div/button

# ===== First Login block (class et_pb_login_0) =====
${LOGIN_USERNAME}   xpath=(//*[contains(@class,'et_pb_login_0')]//input[@name='log'])[1]
${LOGIN_PASSWORD}   xpath=(//*[contains(@class,'et_pb_login_0')]//input[@name='pwd'])[1]
${LOGIN_BUTTON}     xpath=//*[contains(@class,'et_pb_login_0')]//button[normalize-space()='Login']
