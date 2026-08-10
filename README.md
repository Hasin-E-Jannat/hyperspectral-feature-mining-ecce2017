# hyperspectral-feature-mining-ecce2017
Official MATLAB implementation for 'Feature mining for effective subspace detection and classification of hyperspectral images' (IEEE ECCE 2017).

# Indian Pines Hyperspectral Dataset

## Overview

The **Indian Pines** dataset (designated as **AVIRIS 92AV3C**) is a widely recognized benchmark dataset for hyperspectral image classification, feature selection, and spatial-spectral remote sensing research. It was captured by NASA's Airborne Visible/Infrared Imaging Spectrometer (**AVIRIS**) sensor over an agricultural test site in northwestern Indiana, USA, in June 1992.

---

## Technical Specifications

| Attribute | Specification |
| :--- | :--- |
| **Sensor** | AVIRIS (Airborne Visible/Infrared Imaging Spectrometer) |
| **Acquisition Date** | June 1992 |
| **Location** | Indian Pines Site, Northwestern Indiana, USA |
| **Spatial Dimensions** | 145 × 145 pixels |
| **Spatial Resolution** | ~20 meters per pixel |
| **Spectral Range** | 400 nm to 2500 nm |
| **Spectral Resolution** | ~10 nm |
| **Original Spectral Bands** | 220 bands |
| **Usable / Corrected Bands**| 200 bands (20 noisy / water absorption bands removed) |
| **Land Cover Classes** | 16 classes |
| **Total Labeled Samples** | 10,249 pixels (~48.6% of total scene) |
| **Unlabeled / Background** | 10,776 pixels (Class 0) |

---

## Band Removal & Preprocessing

Standard preprocessing removes 20 problematic bands affected by severe water vapor absorption or low signal-to-noise ratio (SNR):
- **Water Absorption Bands:** Bands `104–108` (~1400 nm) and `150–163` (~1900 nm).
- **Noisy Edge Channels:** Bands `1–3` and `217–220`.

After preprocessing, the dataset cube shape is **145 × 145 × 200**.

---

## Ground Truth Land Cover Classes

The ground truth contains 16 distinct agricultural, forestry, and structural land-cover classes exhibiting significant class imbalance:

| Class ID | Class Name | Labeled Samples | Category |
| :---: | :--- | :---: | :--- |
| **1** | Alfalfa | 46 | Agricultural Crop |
| **2** | Corn-no till | 1,428 | Agricultural Crop |
| **3** | Corn-min till | 830 | Agricultural Crop |
| **4** | Corn | 237 | Agricultural Crop |
| **5** | Grass-pasture | 483 | Vegetation |
| **6** | Grass-trees | 730 | Vegetation / Forest |
| **7** | Grass-pasture-mowed | 28 | Vegetation |
| **8** | Hay-windrowed | 478 | Vegetation |
| **9** | Oats | 20 | Agricultural Crop |
| **10** | Soybean-no till | 972 | Agricultural Crop |
| **11** | Soybean-min till | 2,455 | Agricultural Crop |
| **12** | Soybean-clean | 593 | Agricultural Crop |
| **13** | Wheat | 205 | Agricultural Crop |
| **14** | Woods | 1,265 | Forest / Canopy |
| **15** | Buildings-Grass-Trees-Drives | 386 | Urban / Mixed |
| **16** | Stone-Steel-Towers | 93 | Man-made Structure |
| **0** | *Unlabeled Background* | 10,776 | Non-classified Pixels |

---
## Citation & Related Publications
**Link / DOI:** [https://ieeexplore.ieee.org/document/7912965]
