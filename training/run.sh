#!/bin/bash
set -u
cd "$(dirname "$(realpath "$0")")" || exit 1
export HF_HOME="$HOME/orcd/scratch/cubes_training/hf" HF_HUB_OFFLINE=1 TOKENIZERS_PARALLELISM=false PYTHONUNBUFFERED=1 OMP_NUM_THREADS=1
py="$HOME/orcd/scratch/cubes_training/venv/bin/python"
last=training/checkpoints/last
while true; do
    args=(--config_path="$PWD/config.json")
    if [[ -f "$last/pretrained_model/train_config.json" ]]; then
        step=$("$py" -c 'import json,sys;print(json.load(open(sys.argv[1]))["step"])' "$last/training_state/training_step.json") || exit 1
        (( step >= 100000 )) && exit 0
        args=(--config_path="$(realpath "$last/pretrained_model/train_config.json")" --resume=true)
    fi
    srun -p mit_normal_gpu --gres=gpu:h200:1 --cpus-per-task=8 --mem=80G --time=04:00:00 --job-name=cubes_xvla100k "$py" -m lerobot.scripts.lerobot_train "${args[@]}"
    rc=$?
    (( rc == 0 )) && exit 0
    if tail -25 train.log | grep -Eqi 'PREEMPT|TIME LIMIT|NODE_FAIL'; then sleep 5; else exit "$rc"; fi
done
