data_
#
#
loop_
_home_dashboard.id
_home_dashboard.label
_home_dashboard.icon
_home_dashboard.widget
home_dash        "Home"      bi-house-door     tab  
#
loop_
_home_dash.id
_home_dash.label 
_home_dash.icon
_home_dash.widget 
_home_dash.default
_home_dash.parent
_home_dash.state
_home_dash.help
connect               'Server Connection'    bi-wifi            fieldset ? ? ?        ?
projaction            'Projects'             bi-newspaper       fieldset ? ? hidden   ?
proj_select           'Project Selection'    bi-building        g_select ? ? hidden   ?
proj_select::projnew  'New Project'          bi-building-add    g_option ? ? hidden   ?
proj_select::projload 'Load RELION Project'  ?                  g_option ? ? hidden   ?
software              'Available Softwares'  bi-plugin          fieldset ? ? hidden   ?
#
loop_
_connect.id
_connect.label
_connect.widget
_connect.default  # None
_connect.arg0     # Status
_connect.arg1     # Placeholder
_connect.arg2     # Node Type
_connect.help
ws_server_ip  'Server IP Address'   string  '127.0.0.1' ?       ? ?  'URL displayed by `grinder-server`'
ws_port       'Server Port'         string  8000        ?       ? ?  'Port displayed by `grinder-server`'
do_connect    'Connect'             connect true        bi-send ? ?  'Send the connection request'
#
loop_
_projaction.id
_projaction.label
_projaction.icon
_projaction.widget
_projaction.default  # None
_projaction.state
_projaction.help
proj_doit>proj_select 'Project'       ?               select  ?                   required 'Create or choose one existing RELION Project'
proj_doit::proj_none  '-- Choose --'  bi-building-add option  RELION_NONE         ?        ?
proj_doit::proj_new   'New...'        bi-building-add option  RELION_NEW_PROJECT  ?        ?
proj_doit::proj_load  'Load...'       bi-building-add option  RELION_LOAD_PROJECT ?        ?
#
loop_
_projnew.id
_projnew.label
_projnew.widget
_projnew.default  # None
_projnew.arg0     # Filter
_projnew.arg1     # Placeholder
_projnew.arg2     # Node Type
_projnew.state
_projnew.help
current_dir   'Root Directory'  string     '?'   GrinderFolderAndCreate  ? ?  required 'RELION Project Directory. This is the root directory containing the `default_pipeline.star`.'
proj_name     'New Directory'   string     '?'   ?       ? ?  ? ?
proj_apply    'Apply'           button     '?'   ?       ? ?  ? 'Create a RELION Project'
#
loop_
_projload.id
_projload.label
_projload.widget
_projload.default  # None
_projload.arg0     # Filter
_projload.arg1     # Placeholder
_projload.arg2     # Node Type
_projload.help
proj_list       'Project Directory'  select      ?   ? ?  ? 'RELION Project Directory. This is the root directory containing the `default_pipeline.star`.'
proj_list::sel  'Choose a project'   option      ?   ? ?  ? ?
relion_project 'RELION Project'     string      ?   ? ?  ? ?
last_job       'Last Job'           paragraph   ?   ? ?  ? ?
proj_apply     'Apply'              button      ?   ? ?  ? 'Set or Create a RELION Project'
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