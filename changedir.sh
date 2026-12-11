#! /bin/bash
read_dir(){
    for file in `ls $1`
    do
        if [ -d $1"/"$file ]
        then
            echo $1"/"$file
            newfile=${file/$2/$3}
            if [ "$file" = "$newfile" ];then
                echo "no action"
            else
                echo "mv $1"/"$file $1"/"$newfile"
                mv $1"/"$file $1"/"$newfile
                echo "read_dir $1"/"$file $2 $3"
            fi
            read_dir $1"/"$newfile $2 $3
        else
            echo '--'
        fi
    done
}
#读取第一个参数
read_dir $1 $2 $3
