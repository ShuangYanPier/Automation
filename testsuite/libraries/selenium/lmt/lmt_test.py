from lmt import lmt
import time


def lmt_login_in():
    url = r'http://172.21.6.10:8000/'
    lmt_obj = lmt()
    login_lmt = lmt_obj.login(url)
    time.sleep(5)
    lmt_obj.close_browser()
    time.sleep(2)

def lmt_login_logout():
    url = r'http://172.21.6.10:8000/'
    lmt_obj = lmt()
    login_lmt = lmt_obj.login(url)
    time.sleep(3)
    lmt_obj.logout()
    time.sleep(3)
    lmt_obj.close_browser()
    time.sleep(2)

def lmt_choose_local_upgrade_manager():
    url = r'http://172.21.6.10:8000/'
    lmt_obj = lmt()
    lmt_obj.login(url)
    time.sleep(1)
    lmt_obj.lmt_device_manage_click()
    time.sleep(1)
    lmt_obj.lmt_device_manage_upgrade_manager_click()
    time.sleep(2)
    lmt_obj.lmt_device_manage_upgrade_manager_switch_to_sub_iframe()
    load = r"D:\load\flexEzRAN-R4-Build04A-DM-ERU-1024-1841.tgz"
    lmt_obj.lmt_device_manage_upgrade_manage_local_version_upload(load)
    lmt_obj.lmt_device_manage_upgrade_manage_load_upload_result()
    lmt_obj.lmt_device_manage_upgrade_manage_load_upload_delete()
    lmt_obj.lmt_device_manage_upgrade_manage_load_upload_delete_cancel()
    time.sleep(3)
    lmt_obj.lmt_device_manage_upgrade_manage_load_upload_delete()
    lmt_obj.lmt_device_manage_upgrade_manage_load_upload_delete_ok()
    # lmt_obj.lmt_device_manage_upgrade_manage_dev_ver_upgrade_click()
    lmt_obj.lmt_device_manage_upgrade_manager_switch_to_default()

def lmt_choose_web_upgrade_manager():
    url = r'http://172.21.6.10:8000/'
    lmt_obj = lmt()
    lmt_obj.login(url)
    time.sleep(1)
    lmt_obj.lmt_device_manage_click()
    time.sleep(1)
    lmt_obj.lmt_device_manage_upgrade_manager_click()
    time.sleep(2)
    lmt_obj.lmt_device_manage_upgrade_manager_switch_to_sub_iframe()
    lmt_obj.lmt_device_manage_upgrade_manage_web_version_click()
    load = "http://172.21.6.36:5555/R4_packages/flexEzRAN-R4-Build04A-DM-ERU-1024-1841.tgz"
    lmt_obj.lmt_device_manage_upgrade_manage_web_version_addr_input(load=load)
    # lmt_obj.lmt_device_manage_upgrade_manage_web_version_addr_input_cancel()
    lmt_obj.lmt_device_manage_upgrade_manage_web_version_addr_input_ok()
    lmt_obj.lmt_device_manage_upgrade_manage_load_upload_result()
    lmt_obj.lmt_device_manage_upgrade_manage_load_upload_delete()
    lmt_obj.lmt_device_manage_upgrade_manage_load_upload_delete_cancel()
    time.sleep(3)
    lmt_obj.lmt_device_manage_upgrade_manage_load_upload_delete()
    lmt_obj.lmt_device_manage_upgrade_manage_load_upload_delete_ok()
    # lmt_obj.lmt_device_manage_upgrade_manage_dev_ver_upgrade_click()
    lmt_obj.lmt_device_manage_upgrade_manager_switch_to_default()

if __name__ == "__main__":
    # lmt_login_in()
    # lmt_login_logout()
    lmt_choose_local_upgrade_manager()
    # lmt_choose_web_upgrade_manager()
