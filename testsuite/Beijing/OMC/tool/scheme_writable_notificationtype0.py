"""
2023/09/ first version by @author: chuj@certusnet.com.cn
: query the scheme.json, get the "Writable": true,"NotificationType": 0,
:
"""


names_result = []
name_tmp = ''
writable = ''
notification_type = ''
file = "scheme.json"


with open(file, "r", encoding='utf-8') as f:
    lines = f.readlines()
    for line in lines:
        if line.strip().startswith('"Device.'):
            print(line)
            if writable and notification_type and writable == 'true' and notification_type == "0":
                names_result.append(name_tmp)
                name_tmp, writable, notification_type = '', '', ''
            name_split = line.split(":")
            name_tmp = name_split[0].strip().replace('"', '')
        if line.strip().startswith('"Writable'):
            line_split = line.split(":")
            writable = line_split[1].replace(",", '').strip()
        if line.strip().startswith('"NotificationType'):
            line_split = line.split(":")
            notification_type = line_split[1].replace(",", '').strip()

    if writable and notification_type and writable == 'true' and notification_type == "0":
        names_result.append(name_tmp)
        name_tmp, writable, notification_type = '', '', ''

print(len(names_result), names_result)


