#!/bin/bash
#
#
>template_file
>host_var_file
while read i
do

#echo $i

UPPER=$( echo $i |awk -F= '{print $1 }'  |grep -Ev "^#|^$" )
LOWER=$( echo $UPPER|tr '[:upper:]' '[:lower:]')
SETTING=$( echo $i |grep -Ev "^#|^$"  | awk -F= '{print $2 }'  )


if [[ -n $LOWER ]];then
#echo "$UPPER={{ $LOWER }}        ---  $SETTING" 
echo "$UPPER={{ $LOWER }}"  >> template_file
echo "$LOWER: \"$SETTING\""  >> host_var_file
else
	echo "TTTTTTTTT"
fi





done <master_env 


#Gemini thank you!
sed -i -E 's/\$\{([^}]+)\}/{{ \L\1\E }}/g' host_var_file
