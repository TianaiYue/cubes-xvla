# X-VLA for SO-101 cube placement

This repository contains the 70,000-step checkpoint from an X-VLA run targeting 100,000 steps. The policy uses a wrist camera, a six-dimensional joint state and a color instruction such as “Place the red cube in the tray.” The training set comprises 120 demonstrations across six colors. Training uses LeRobot 0.4.4, batch size 8 and the lerobot/xvla-base initialization.

Training applies one of three equally likely image augmentations to each image: brightness, contrast, or both together. Each enabled factor is independently sampled uniformly from 0.25 to 2.0.

## Download the checkpoint

[Open the 70,000-step release](https://github.com/TianaiYue/cubes-xvla/releases/tag/step-070000). For inference, download all files starting with `model.tar.part-`. For resuming training, also download all files starting with `state.tar.part-`. Download `SHA256SUMS` and run the following commands in the download directory:

```sh
sha256sum --ignore-missing -c SHA256SUMS
cat model.tar.part-* | tar -xf -
# Optional, for resuming:
cat state.tar.part-* | tar -xf -
```

The extracted `070000/pretrained_model/` directory contains the policy weights, configuration, and pre/postprocessing needed by LeRobot. The optional `070000/training_state/` directory contains the optimizer, scheduler, RNG state and training step.

## Run records

The [training configuration](training/config.json), [Slurm launcher](training/run.sh), [training log snapshot](training/train.log), and [episode list](dataset/train_episodes.csv) describe the original run. The launcher and saved configurations use paths on the original cluster. Running elsewhere requires the cube dataset and corresponding local paths. The actual images and parquet data are stored separately.
