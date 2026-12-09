# X-VLA for SO-101 cube placement

This repository contains checkpoints at 5,000-step intervals through step 70,000 from an X-VLA run targeting 100,000 steps. The policy uses a wrist camera, a six-dimensional joint state and a color instruction such as “Place the red cube in the tray.” The training set comprises 120 demonstrations across six colors. Training uses LeRobot 0.4.4, batch size 8 and the lerobot/xvla-base initialization.

Training applies one of three equally likely image augmentations to each image: brightness, contrast, or both together. Each enabled factor is independently sampled uniformly from 0.25 to 2.0.

## Checkpoint downloads

Choose a training step and download its assets into a separate directory.

[5,000](https://github.com/TianaiYue/cubes-xvla/releases/tag/step-005000) · [10,000](https://github.com/TianaiYue/cubes-xvla/releases/tag/step-010000) · [15,000](https://github.com/TianaiYue/cubes-xvla/releases/tag/step-015000) · [20,000](https://github.com/TianaiYue/cubes-xvla/releases/tag/step-020000) · [25,000](https://github.com/TianaiYue/cubes-xvla/releases/tag/step-025000) · [30,000](https://github.com/TianaiYue/cubes-xvla/releases/tag/step-030000) · [35,000](https://github.com/TianaiYue/cubes-xvla/releases/tag/step-035000)

[40,000](https://github.com/TianaiYue/cubes-xvla/releases/tag/step-040000) · [45,000](https://github.com/TianaiYue/cubes-xvla/releases/tag/step-045000) · [50,000](https://github.com/TianaiYue/cubes-xvla/releases/tag/step-050000) · [55,000](https://github.com/TianaiYue/cubes-xvla/releases/tag/step-055000) · [60,000](https://github.com/TianaiYue/cubes-xvla/releases/tag/step-060000) · [65,000](https://github.com/TianaiYue/cubes-xvla/releases/tag/step-065000) · [70,000](https://github.com/TianaiYue/cubes-xvla/releases/tag/step-070000)

For inference, download all files starting with `model.tar.part-`. For resuming training, also download all files starting with `state.tar.part-`. Download `SHA256SUMS` and run the following commands in that checkpoint’s download directory.

```sh
sha256sum --ignore-missing -c SHA256SUMS
cat model.tar.part-* | tar -xf -
# Optional, for resuming:
cat state.tar.part-* | tar -xf -
```

The extracted `<step>/pretrained_model/` directory contains the policy weights, configuration, and pre/postprocessing needed by LeRobot. The optional `<step>/training_state/` directory contains the optimizer, scheduler, RNG state and training step.

## Run records

The [training configuration](training/config.json), [Slurm launcher](training/run.sh), [training log snapshot](training/train.log), and [episode list](dataset/train_episodes.csv) describe the original run. The launcher and saved configurations use paths on the original cluster. Running elsewhere requires the cube dataset and corresponding local paths. The actual images and parquet data are stored separately.
