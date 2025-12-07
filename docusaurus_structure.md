# Docusaurus Book Folder Structure

Based on the `sidebars.ts` configuration, here is the recommended folder structure for `docs/`:

```
docs/
├── intro.md
├── fundamentals/
│   ├── what-is-physical-ai.md
│   ├── robotics-overview.md
│   ├── mathematics-foundation.md
│   └── programming-basics.md
├── perception/
│   ├── computer-vision.md
│   ├── sensor-fusion.md
│   ├── depth-perception.md
│   └── object-recognition.md
├── kinematics/
│   ├── forward-kinematics.md
│   ├── inverse-kinematics.md
│   ├── dynamics-modeling.md
│   └── trajectory-planning.md
├── control/
│   ├── pid-control.md
│   ├── adaptive-control.md
│   ├── optimal-control.md
│   └── real-time-systems.md
├── ai-ml/
│   ├── neural-networks.md
│   ├── reinforcement-learning.md
│   ├── imitation-learning.md
│   └── transfer-learning.md
├── locomotion/
│   ├── bipedal-walking.md
│   ├── balance-stability.md
│   ├── gait-generation.md
│   └── terrain-adaptation.md
├── manipulation/
│   ├── grasping-theory.md
│   ├── dexterous-manipulation.md
│   ├── force-control.md
│   └── whole-body-manipulation.md
├── hri/
│   ├── interaction-design.md
│   ├── natural-language.md
│   ├── gesture-recognition.md
│   └── social-robotics.md
├── advanced/
│   ├── embodied-ai.md
│   ├── sim-to-real.md
│   ├── multi-robot-systems.md
│   └── ethics-safety.md
└── projects/
    ├── setup-environment.md
    ├── simulation-basics.md
    ├── building-controller.md
    └── integration-project.md
```

## Configuration
Ensure `docusaurus.config.ts` points to `sidebars.ts` and that `sidebars.ts` correctly references these IDs (filenames without extension).
