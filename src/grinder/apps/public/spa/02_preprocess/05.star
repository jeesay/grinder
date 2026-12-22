data_
#
loop_
_tpz_denoise.id
_tpz_denoise.label
_tpz_denoise.icon
_tpz_denoise.widget
_tpz_denoise.state
_tpz_denoise.help
io                   "I/O"                     bi-arrow-down-up     tab              ?               ?
settings             "Settings"                bi-tools             tab              ?               ?
log                  "Log"                     bi-binoculars-fill   tab              update          ?
dataviz              "DataViz"                 bi-columns-gap       tab              update          ?
#
loop_
_io.id
_io.label
_io.icon
_io.widget
_io.value
_io.display
_io.help
indata               "Input Data"               bi-box-arrow-in-down fieldset   ?          show       ?
nodes                "Nodes"                    bi-controller        fieldset   ?          show       ?
system               "System"                   bi-incognito         fieldset   ?          hiddden    ?
tpz_denoise_cmd      "Check command"            bi-chat-right-text   cli        ?          show       ?
#
loop_
_indata.id
_indata.label
_indata.widget
_indata.default
_indata.arg0
_indata.arg1
_indata.arg2
_indata.constraint
_indata.help
input_star_mics  "Input movies STAR file:" file  ?  "MicrographGroupMetadata.star.relion" 1   "STAR files (*.star)" required ?
#
loop_
_settings.id
_settings.label
_settings.icon
_settings.widget
_settings.value
_settings.display
_settings.help
general              "General"                bi-chat-right-text   fieldset   ?     show       ?
params_01            "Parameters"             bi-chat-right-text   fieldset   ?     show       ?
computing            "Parallel Computing"     bi-chat-right-text   fieldset   ?     show       ?
#
loop_
_general.id
_general.label
_general.widget
_general.default
_general.arg0
_general.arg1
_general.arg2
_general.constraint
_general.help
#
loop_
_params_01.id
_params_01.label
_params_01.widget
_params_01.default
_params_01.arg0
_params_01.arg1
_params_01.arg2
_params_01.constraint
_params_01.help
do_normalize  'Affine Normalization'  bool false  ? ? ? ? ?
; Apply affine normalization (i.e. subtract mean and divide by standard deviation) of each denoised micrograph before saving it.
;

-m/--model {}

--lowpass {}
Apply a low-pass filter to the micrographs that bins the micrograph by the specified factor.

--gaussian {}
Applies a Gaussian filter to the micrographs with standard deviation (in pixels) specified by the argument.

--inv-gaussian {}
Applies an inverse Gaussian filter to the micrographs with standard deviation (in pixels) specified by the argument.



-s/--patch-size {}
Process each micrograph in patches of this size. This is useful when using GPU processing and the micrographs are too large to be denoised in one shot on your GPU.

-p/--patch-padding {}
Used with patch size, this sets how much additional padding to add to each patch to prevent edge artifacts when stitching them back together

model             'Select pretrained model'         select    ?           ? ? ? ? 
; Selct pretrained denoising model to use. Also accepts the file path of a custom trained denoising model 
(see details on training). 
Options are unet, unet-small, fcnn, affine, and none. When set to none, no pretrained denoising model is used 
which is useful for performing only low-pass/Gaussian denoising.
;
model::unet       'Full U-net (default)'     option    unet        ? ? ? ? 'The full U-net model (default model)'
model::unet_small 'Small U-net'              option    unet-small  ? ? ? ? 'The small U-net model'
model::unet_small 'Fully CNN'                option    fcnn        ? ? ? ? 'The fully convolutional neural network model'
model::unet_small 'Linear Denoising'         option    affine      ? ? ? ? 'A simple linear denoising model'
model::unet_small 'Full U-net (topaz 0.2.1)' option    unet-v0.2.1 ? ? ? ? 'The full U-net model included with topaz version 0.2.1'
#
loop_
_computing.id
_computing.label
_computing.widget
_computing.default
_computing.arg0
_computing.arg1
_computing.arg2
_computing.constraint
_computing.help
gpu_ids  'GPU Ids' int 0 ? ? ? ? 'Sets which GPU to use. Set to -1 to only use CPU.''
#
loop_
_tpz_denoise_cmd.type
_tpz_denoise_cmd.arg
_tpz_denoise_cmd.param_id
_tpz_denoise_cmd.comment
prog    'MC=$(relion_star_printtable data_micrographs _rlnMicrographName {input_star_mics}) &&' ?   'Get the micrographs list'
prog    "conda run -n topaz denoise"             ${MC}                           'micrographs to denoise'
param   '--output'                               "Denoise/${NEW_JOB}/denoised"   'directory to save denoised micrographs'
flag    '--normalize'                            ?                               'normalize the micrographs'
param   '--lowpass 1'                            ?                               ?
param   '--gaussian 0'                           ?                               ?
param   '--inv-gaussian 0'                       ?                               ?
param   '--deconv-patch 1'                       ?                               ?
param   '--pixel-cutoff 0'                       ?                               ?
param   '--model'                                model                           'use pretrained denoising model(s).''
param   '--device'                               gpu_ids                         'which device to use, set to -1 to force CPU (default: 0)'
param   '--patch-size'                           patch_size                      'denoises micrographs in patches of this size. not used if < 1 (default: 1024)')
param   '--patch-padding'                        patch_pad                       'padding around each patch to remove edge artifacts (default: 500)')
prog    ' && relion_star_printtable data_micrographs' input_star_mics            ?
param   '> Denoise/${NEW_JOB}/denoised_micrographs.star' ?                       ?
prog    ' && grinder star'                      ?                                ?
param   '--in_dir'                              "Denoise/${NEW_JOB}/denoised"    ?
param   '--block data_micrographs'              ?                                ?
param   '--columns rlnMicrographName'           ?                                ?
prog    '>> Denoise/${NEW_JOB}/denoised_micrographs.star'   ?                    ? 
#