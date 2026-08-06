#!/bin/bash
V=/home/rn438/openmc_ls_gpu_fork/validation
while pgrep -f "est_hybrid" >/dev/null || [ ! -f $V/est_hybrid/statepoint.200.h5 ] && pgrep -x openmc | while read p; do readlink /proc/$p/cwd | grep -q est_hybrid && exit 0; done; do sleep 15; done
for est in naive simulation_averaged; do
  cd $V/est_$est
  OMP_NUM_THREADS=16 /home/rn438/openmc_ls_gpu_fork/build/bin/openmc > run.log 2>&1
  echo "$est done ($(grep -cE 'Simulating batch' run.log) batches)" >> $V/validate.log
done
echo "ALL ESTIMATOR RUNS DONE" >> $V/validate.log
