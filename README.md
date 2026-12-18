Subject-Aware Image Deblurring

This project aims to restore identity-specific details in blurred images using a subject-aware GAN-based approach.
Unlike generic deblurring methods, our approach uses high-quality gallery images of the subject to guide the restoration, ensuring that facial features, skin texture, and identity-specific details are preserved.

Project Structure
subject_aware_deblur/
  data/
    raw/          # Original dataset (CelebA images, metadata)
    processed/    # Clean & blurred images organized by identity
  notebooks/
    data_prep/    # Data download, processing, augmentation
    experiments/  # Model training, evaluation
    models/       # GAN architecture design
  configs/        # Config files (YAML/JSON)
  experiments/    # Logs, checkpoints, outputs

Setup Instructions

Clone project & Use Makefile:
make setup    # Creates venv, installs dependencies, sets Jupyter kernel
make freeze   # Updates requirements.txt when you add new libraries
make clean    # Removes venv if you want a fresh start


Current Configuration

Dataset: CelebA (to be downloaded)

Identities: 20 (for initial testing)

Images per identity: ~30 (configurable in config.yaml)

Notebooks:

data_prep/01_download_celeba.ipynb → Download & subset CelebA

data_prep/02_prepare_identities.ipynb → Organize clean vs blurred images

data_prep/03_generate_blur.ipynb → Add motion, Gaussian, low-light blur