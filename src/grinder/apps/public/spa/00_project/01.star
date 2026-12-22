data_
#
#
loop_
_rln_proj_new.id
_rln_proj_new.label
_rln_proj_new.icon
_rln_proj_new.widget
projnew        "New..."      bi-building-down    tab
#
loop_
_projnew.id
_projnew.label 
_projnew.icon
_projnew.widget 
_projnew.default
_projnew.parent
_projnew.state
_projnew.help
general     'New Project'        bi-folder-plus    fieldset ? ? ? 'New Project'     
metadata    'Metadata'           bi-clipboard-plus fieldset ? ? ? 'All the metadata associated with this project'
pjsubmit    'Create the project' bi-send-plus      fieldset ? ? ? 'Create the project'
# 
loop_
_general.id
_general.label
_general.widget
_general.default  # None
_general.arg0     # Filter
_general.arg1     # Placeholder
_general.arg2     # Node Type
_general.state
_general.help
proj_dir      'Project Directory'   string    'my/project/' ? ? ? ? 'The directory is created as a sub-directory of the server root'
proj_name     'Project Name'        string    'my_project'  ? ? ? ? ?
date_create   'Creation Date'       date      ?             ? ? ? ? 'Project Creation Date. By default, `today`'
#
loop_
_metadata.id
_metadata.label
_metadata.widget
_metadata.default  # None
_metadata.arg0     # Filter
_metadata.arg1     # Placeholder
_metadata.arg2     # Node Type
_metadata.state
_metadata.help
mol           'Molecule Name'         string ? ? ? ? ? 'Molecule of interest'
date_cryoem   'Data Collection Date'  date   ? ? ? ? ? 'Date of data collection. By default, `today`'
notes         'Notes'                 text   ? ? ? ? ? 'Free text about the experiment, the sample, metadata, etc.'
fasta         'Multi-FASTA Seqs'      text   ? ? 
; >seq 1
GRINDER
> seq 2
CRYOEM
;
? ? 'Sequence(s) if known in Multi-FASTA format'
fasta_copies  'Sequence Copies'  string ? ? ? ? ? 'Give the number of each sequence in the molecule as a series of numbers separated by commas. Ex: 3,6,3'
#
loop_
_pjsubmit.id
_pjsubmit.label
_pjsubmit.widget
_pjsubmit.default  # None
_pjsubmit.arg0     # Filter
_pjsubmit.arg1     # Placeholder
_pjsubmit.arg2     # Node Type
_pjsubmit.state
_pjsubmit.help
proj_apply    'Create'    button[newproject]   ? ? ? ? ? 'Create a GRINDER | RELION Project'