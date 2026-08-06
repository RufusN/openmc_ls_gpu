#!/bin/bash
V=/home/rn438/openmc_ls_gpu_fork/validation
for est in naive simulation_averaged; do
  cd $V/est_$est
  rm -f statepoint.*.h5 summary.h5 run.log
  OMP_NUM_THREADS=16 taskset -c 44-59 /home/rn438/openmc_ls_gpu_fork/build/bin/openmc > run.log 2>&1
  echo "$est: exit=$? sp=$(ls statepoint.*.h5 2>/dev/null | wc -l) err=$(grep -icE 'error|not finite' run.log)" >> $V/validate.log
done
echo "SIDE QUEUE DONE" >> $V/validate.log
# hand the cores back to the MGMC
taskset -pca 0-59 2658492 >/dev/null 2>&1 && echo "MGMC restored to 60 cores" >> $V/validate.log
