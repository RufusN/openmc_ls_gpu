#!/bin/bash
V=/home/rn438/openmc_ls_gpu_fork/validation
for est in naive simulation_averaged; do
  cd $V/est_$est
  OMP_NUM_THREADS=16 /home/rn438/openmc_ls_gpu_fork/build/bin/openmc > run.log 2>&1
  echo "$est: exit=$? batches=$(grep -cE 'Simulating batch' run.log) sp=$(ls statepoint.*.h5 2>/dev/null|wc -l) err=$(grep -icE 'error|not finite' run.log)" >> $V/validate.log
done
echo "ALL DONE" >> $V/validate.log
