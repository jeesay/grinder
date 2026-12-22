data_
#
#
loop_
_home_dashboard.id
_home_dashboard.label
_home_dashboard.icon
_home_dashboard.widget
home_dash          "Home"       bi-house-door     tab  
home_server        "Server"     bi-motherboard    tab  
home_node_edit     "Node Edit"  bi-node-plus  tab
# Tab #1
loop_
_home_dash.id
_home_dash.label 
_home_dash.icon
_home_dash.widget 
_home_dash.default
_home_dash.state
_home_dash.help
connect_fs            'Server Connection'    bi-router      fieldset 0 ?        ?
connect_pj            'Choose a Project'     bi-inbox-fill  fieldset 1 hidden   ?
connect_info          'Server Parameters'    bi-wifi        fieldset 2 hidden   ?
#
loop_
_connect_fs.id
_connect_fs.label
_connect_fs.widget
_connect_fs.default  # None
_connect_fs.arg0     # Status
_connect_fs.arg1     # Placeholder
_connect_fs.arg2     # Node Type
_connect_fs.help
ws_server_ip  'Server IP Address'   string          '127.0.0.1' ?       ? ?  'URL displayed by `grinder-server`'
ws_port       'Server Port'         string          8000        ?       ? ?  'Port displayed by `grinder-server`'
ws_login      'Username'            string          ''          ?       ? ?  'Username in `grinder-server`'
ws_passwd     'Password'            string          ''          ?       ? ?  'Password for authentification'
do_connect    'Connect'             button[connect] true        bi-send ? ?  'Send the connection request'
#
loop_
_connect_pj.id
_connect_pj.label
_connect_pj.widget
_connect_pj.default  # None
_connect_pj.arg0     # Status
_connect_pj.arg1     # Placeholder
_connect_pj.arg2     # Node Type
_connect_pj.help
ws_status         'Server Status'               paragraph  Connected        ? ? ? '`Grinder Server`found. Now, you can choose or create a project'
pj_list           'Select or Create a Project'  select     default          ? ? ?  'Select or Create a new Project'
pj_list::default  '--Choose a Project--'        option     None             ? ? ?  'Nothing'
pj_list::new      'New...'                      option     RLN_NEW_PROJECT  ? ? ?  'New Project'
#
loop_
_connect_info.id
_connect_info.label
_connect_info.widget
_connect_info.default  # None
_connect_info.arg0     # Status
_connect_info.arg1     # Placeholder
_connect_info.arg2     # Node Type
_connect_info.help
ws_connection  Server                paragraph  '127.0.0.1:20000' ? ? ? 'URL displayed by `grinder-server`'
pj_current     'Current Project'     paragraph  'None'            ? ? ? ?
pj_dir         'Project Directory'   paragraph   None             ? ? ? 'Project Directory'
pj_nodes       'Last Node ID'        paragraph   ?                ? ? ? 'Project Last Node'
# Tab #2
loop_
_home_server.id
_home_server.label 
_home_server.icon
_home_server.widget 
_home_server.default
_home_server.state
_home_server.help
hardware      'Hardware'             bi-cpu             fieldset ?   ? ?
software      'Available Softwares'  bi-plugin          fieldset ?   ? ?
#
loop_
_hardware.id
_hardware.label
_hardware.widget
_hardware.default  # None
_hardware.arg0     # Status
_hardware.arg1     # Placeholder
_hardware.arg2     # Node Type
_hardware.help
current_dir   'Root Directory'  paragraph  './'  GrinderFolder  ? ?  'RELION Project Directory. This is the root directory containing the `default_pipeline.star`.'
hardw_list    'Processors'      table      ?     ?              ? ?  ?
#
loop_
_software.id
_software.label
_software.widget
_software.default  # None
_software.arg0     # Status
_software.arg1     # Placeholder
_software.arg2     # Node Type
_software.help
softw_list    ?       table    ? ? ? ?  ?