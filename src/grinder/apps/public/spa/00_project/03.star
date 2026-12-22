data_
#
loop_
_rln_symlink.id
_rln_symlink.label
_rln_symlink.icon
_rln_symlink.widget
rln_raw        "I/O"      bi-building-down     tab
log            "Log"      bi-binoculars-fill   tab
#
loop_
_rln_raw.id
_rln_raw.label 
_rln_raw.icon
_rln_raw.widget 
_rln_raw.default
_rln_raw.parent
_rln_raw.state
_rln_raw.help
raw_indata         'Raw Movies/Micrographs'    bi-building-down        fieldset ?      ?        ?  ?
nodes              "Nodes"                     bi-controller           fieldset ?      show     ?  ?
symlink_cmd        "Check command"             bi-chat-right-text      cli      ?      show     ?  ?
#
loop_
_nodes.id
_nodes.nodetype
_nodes.widget
_nodes.filename
_nodes.filetype
_nodes.comment
JOB_OUTDIR  outdir node  XFiles/${NEW_JOB}     Directory.output.relion  ?                         
outfile     output node 'files.star'           ParamsData.star.grinder  MicrographMovieGroupMetadata.star.relion
#
loop_
_raw_indata.id
_raw_indata.label
_raw_indata.widget
_raw_indata.default  # None
_raw_indata.arg0     # Filter
_raw_indata.arg1     # Placeholder
_raw_indata.arg2     # Node Type
_raw_indata.state
_raw_indata.help
nod                 "Data Type"       select    ?          ? ? ? ? ?
nod::movies         "Movies"          option    "movies"    ? ? ? ? ?
nod::mics           "Micrographs"     option    "mics"    ? ? ? ? ?
dir_in_raw          "Raw input directory:"        string       /path/of/movies/ ?  "."   "?"    required        
; Copy and paste the directory of your raw data. It is best if you set the absolute path rather than the relative one.
In contrary of RELION, the symbolic links will be generated and the output directory will be PROJECT_DIR/Movies/. 
All the imported files will be renamed as <prefix>0001.extension.
;
pattern_in          "Common Pattern"              string    mic ? ? ? ? 
; Common pattern to all the input files. All the files corresponding to the regular expression `*pattern*.extension` 
will be searched. Be careful when using extra regular expression.
;
img_ext-2           "Input Image Extension"       select    ?          ? ? ? ? ?
img_ext-2::mrc      "mrc"                         option    "mrc"      ? ? ? ? ?
img_ext-2::mrcs     "mrcs"                        option    "mrcs"     ? ? ? ? ?
img_ext-2::tif      "tif"                         option    "tif"      ? ? ? ? ?
img_ext-2::tiff     "tiff"                        option    "tiff"     ? ? ? ? ?
img_ext-2::eer      "eer"                         option    "eer"      ? ? ? ? ?
img_ext-2::mrc.bz2  "mrc.bz2"                     option    "mrc.bz2"  ? ? ? ? ?
img_ext-2::mrcs.bz2 "mrcs.bz2"                    option    "mrcs.bz2" ? ? ? ? ?
img_ext-2::mrc.zst  "mrc.zst"                     option    "mrc.zst"  ? ? ? ? ?
img_ext-2::mrcs.zst "mrcs.zst"                    option    "mrcs.zst" ? ? ? ? ?
img_ext-2::mrc.xz   "mrc.xz"                      option    "mrc.xz"   ? ? ? ? ?
img_ext-2::mrcs.xz  "mrcs.xz"                     option    "mrcs.xz"  ? ? ? ? ?
keep_name         "Keep the original filenames"   bool      False      ? ? ? ? 
; By default, the output files are renamed `prefix000001.ext`, `prefix000002.ext`, etc. where `ext` is the image extension.
;
pattern_out       "Output Prefix"               string    mic         ? ? ? ? "Common pattern to all the imported output files"
outfile           "Output Generated File"       string_ro micrographs.star ? ? ? hidden ?
#
loop_
_symlink_cmd.type
_symlink_cmd.arg
_symlink_cmd.param_id
prog    "grinder symlink"               ?      
param   --path                          dir_in_raw
param   --pattern                       pattern_in   
param   --extension                     img_ext
flag    --keep                          keep_name
param   --prefix                        pattern_out        
flag    "--odir Import/${NEW_JOB}/"     odir                
param   --ofile                         outfile
#
