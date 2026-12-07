# Project 2: Machine Learning for Engineering

## Predicting Concrete Compressive Strength

Student: Valerija Butakova

## Project Description

This project uses MATLAB to predict concrete compressive strength based on mixture composition and curing age. Three regression models were trained and compared: linear regression, decision tree regression, and bagged regression trees.

## Dataset

The Concrete Compressive Strength dataset was obtained from the UCI Machine Learning Repository. It contains 1,030 observations, eight input variables, and one output variable.

Dataset source:
https://archive.ics.uci.edu/dataset/165/concrete+compressive+strength

DOI: https://doi.org/10.24432/C5PK67

The dataset is included in the data folder.

## Software Requirements

- MATLAB R2026b Update 3
- Statistics and Machine Learning Toolbox

## Running the Project

1. Download or clone this repository.
2. Open MATLAB.
3. Set the current MATLAB folder to the main project folder.
4. Open concrete_ml.m.
5. Run the entire script.

The script displays the dataset statistics and model evaluation results in the Command Window. All seven figures are saved automatically in the figures folder.

## Results

| Model | MAE (MPa) | RMSE (MPa) | R² |
|---|---:|---:|---:|
| Linear Regression | 8.7776 | 10.9560 | 0.60833 |
| Decision Tree | 5.2947 | 7.4524 | 0.81879 |
| Bagged Trees | 4.4123 | 5.9287 | 0.88531 |

The bagged trees model performed the best across all three evaluation metrics. Curing age, cement content, and water content were identified as the most important predictors in this model.

## Repository Contents

- concrete_ml.m: MATLAB code
- data/: Original concrete dataset
- figures/: Seven figures generated in MATLAB
- report.pdf: Final project report

## Reference

Yeh, I. (1998). Concrete Compressive Strength [Dataset]. UCI Machine Learning Repository. https://doi.org/10.24432/C5PK67
