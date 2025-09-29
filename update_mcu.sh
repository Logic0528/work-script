function update_mcu(){
for id in `seq 1 15`
do
   echo -e "\n------------------------------------------------"
   echo "`date +'%Y-%m-%d %H:%M:%S'` now to update npu ${id}"
   npu-smi upgrade -t mcu -i ${id} -f /root/Ascend-hdk-910b-mcu_25.50.10/Ascend-hdk-910b-mcu_25.50.10.hpm

   echo "`date +'%Y-%m-%d %H:%M:%S'` now to effect npu ${id}"
   npu-smi upgrade -a mcu -i ${id}
   echo "`date +'%Y-%m-%d %H:%M:%S'` now sleep 40s"
   sleep 40s
   echo "`date +'%Y-%m-%d %H:%M:%S'` now to check npu ${id}"
   npu-smi upgrade -b mcu -i ${id}
done
}

update_mcu >> update_mcu.log.`date +%Y%m%d`
