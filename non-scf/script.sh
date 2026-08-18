#!/bin/bash
#SBATCH -J NiO
#SBATCH -N 1
#SBATCH --ntasks-per-node=16
#SBATCH -t 00:30:00
#SBATCH -A Project-number

export OMP_NUM_THREADS=1
export OMP_STACKSIZE=512m

module add VASP/6.5.1.10032025-omp-hpc1-intel-2023a-eb
mpprun vasp_ncl
