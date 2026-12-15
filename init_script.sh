#!/bin/bash
FIRST_PRJ_NAME="first_prj"
FIRST_BRD_VENDOR="raspberrypi"
FIRST_BRD_NAME="rpi3"

WORK_DIRECTORY=$(pwd)


Add_build_script()
{
    local PRJ_NAME="$1"
    local BRD_VENDOR="$2"
    local BRD_NAME="$3"

    {
        printf '#!/bin/bash\n'
        printf 'set -e\n\n'
        printf '# ==================================================\n'
        printf '# Project configuration\n'
        printf '# ==================================================\n\n'
        printf 'PRJ_NAME="%s" 	#rewrite if you changed prj_name\n' "$PRJ_NAME"
        printf 'BRD_VENDOR="%s"	#rewrite if you changed brd_name\n' "$BRD_VENDOR"
        printf 'BRD_NAME="%s"	#rewrite if you changed brd_name\n' "$BRD_NAME"
        printf '\n'
        printf '# ==================================================\n'
	printf '# Project directories\n'
	printf '# ==================================================\n\n'
	printf 'ROOT="%s"\n\n\n' "$WORK_DIRECTORY"


        cat $WORK_DIRECTORY/build_proto.sh
    } > ./build.sh

    chmod +x ./build.sh
}


mkdir -p ./all_for_buildroot	#buildroot from github
mkdir -p ./output		#output files
mkdir -p ./dl			#cache od downloaded sources

#init template and first 'project'
mkdir -p ./projects/prj_template
cp ./init_script_prj.sh ./projects/prj_template
touch ./projects/prj_template/readme.md
echo "Copy and rename folder and run 'init_script_prj.sh BoardName'
it will make standard structure for your project
example: init_script_prj.sh raspberrypi3

├── board
│   └── raspberrypi
│   	└── rpi3
│           ├── patches
│      	    │   └── linux
│           └── rootfs_overlay
│           	├── etc
│           	└── usr
├── Config.in
├── configs
├── docs
├── external.desc
├── external.mk
├── init_script_prj.sh
├── package
├── readme.md
└── scripts

if you use build.sh - change #PRJ_NAME=\"CHANGE_PRJ_NAME\" &  #BRD_VENDOR=\"CHANGE_BRD_VENDOR\" & #BRD_NAME=\"CHANGE_BRD_NAME\"
" > ./projects/prj_template/readme.md

cp -r ./projects/prj_template ./projects/$FIRST_PRJ_NAME
cd ./projects/$FIRST_PRJ_NAME
./init_script_prj.sh $FIRST_BRD_VENDOR $FIRST_BRD_NAME

#add build scripts
cd ../prj_template
Add_build_script "CHANGE_PRJ_NAME" "CHANGE_BRD_VENDOR" "CHANGE_BRD_NAME"

cd ../$FIRST_PRJ_NAME
Add_build_script "$FIRST_PRJ_NAME" "$FIRST_BRD_VENDOR" "$FIRST_BRD_NAME"

#exit 1

#clone buildroot
cd ../../all_for_buildroot
git clone https://github.com/buildroot/buildroot.git

#select stable release
cd ./buildroot
git tag --list | tail -20
git checkout 2026.08.2
git describe --tags
