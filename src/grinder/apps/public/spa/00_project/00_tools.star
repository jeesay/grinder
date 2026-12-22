data_
# Menu
loop_
_project.id
_project.label
_project.icon
_project.widget
rln_project   'RELION Project'   bi-r-circle-fill      submenu
grr_transfer  'Data Preparation' bi-broadcast-pin      submenu
cs_project    'CryoSparc'        bi-c-circle-fill      submenu
# Submenu
loop_
_grr_transfer.id
_grr_transfer.label        
_grr_transfer.widget    
_grr_transfer.proc_id 
_grr_transfer.proc_label
_grr_transfer.filename
_grr_transfer.help  
grr_symlink      'Symlink Raw Data'   tool   0  grinder.rln.symlink      03.star  'Create Symbolic Links to Raw Data Collection before importing Movies/micrographs into RELION'                              
# Submenu
loop_
_rln_project.id
_rln_project.label        
_rln_project.widget    
_rln_project.proc_id 
_rln_project.proc_label
_rln_project.filename
_rln_project.help  
rln_proj_new       'New...'             tool   0  grinder.rln.new        01.star   'Create a new RELION Project'
rln_proj_load      'Load...'            tool   0  grinder.rln.load       02.star   'Load RELION Project'    
rln_proj_modify    'Modify...'          tool   0  grinder.rln.modify     04.star   'Modify RELION Project'    
# Submenu
loop_
_cs_project.id
_cs_project.label        
_cs_project.widget    
_cs_project.proc_id 
_cs_project.proc_label
_cs_project.filename
_cs_project.help   
cs_raw_prep     'Install Workspace'   tool   0  grinder.cs.workspace     05.star   'Get a Workspace, download the `job.json` and create a RELION-compatible `default_pipeline.star`'                              
#

