#! /bin/bash
read_dir(){
	if [ x"$1" = x ]; then 
	    echo "no path param!"
	    exit 1
	fi
  
	if [ x"$2" = x ]; then 
	    echo "no rand string param!"
	    exit 1
	fi
    for file in `ls $1`
    do
        if [ -d $1"/"$file ]
        then
            read_dir $1"/"$file $2
        else
			suffix="${file##*.}"
            file=$1"/"$file
            if [[ "$suffix" == "jpg" ]] || [[ "$suffix" == "png" ]] || [[ "$suffix" == "wav" ]] || [[ "$suffix" == "mp3" ]] || [[ "$suffix" == "gif" ]]
        	then
        		echo "$2" >> $file
	            echo $file 
	        fi
        fi
    done
}
# 执行添加内容
read_dir $1 $2
