%% Project 2 - Predicting Concrete Compressive Strength
% Valerija Butakova

clear;
clc;
close all;
if ~isfolder('figures')
    mkdir('figures');
end

%% Part A - Load and Inspect Data

data = readtable('data/Concrete_Data.xls', 'VariableNamingRule', 'preserve');

% Rename columns for easier use
data.Properties.VariableNames = {'Cement', 'Slag', 'FlyAsh', ...
    'Water', 'Superplasticizer', 'CoarseAggregate', ...
    'FineAggregate', 'Age', 'Strength'};

% Inspect the dataset
disp(data(1:5,:));
size(data)
disp(data.Properties.VariableNames);

% Check for missing values
sum(ismissing(data))

summary(data);

%% Part B - Exploratory Data Analysis

% Distribution of concrete strength
figure;
theme light;
histogram(data.Strength);
title('Distribution of Concrete Compressive Strength');
xlabel('Compressive Strength (MPa)');
ylabel('Frequency');
grid on;
saveas(gcf, 'figures/strength_histogram.png');

% Age versus strength
figure;
theme light;
scatter(data.Age, data.Strength, 'filled');
title('Curing Age vs Compressive Strength');
xlabel('Age (days)');
ylabel('Compressive Strength (MPa)');
grid on;
saveas(gcf, 'figures/age_vs_strength.png');

% Cement content versus strength
figure;
theme light;
scatter(data.Cement, data.Strength, 'filled');
title('Cement Content vs Compressive Strength');
xlabel('Cement Content (kg/m^3)');
ylabel('Compressive Strength (MPa)');
grid on;
saveas(gcf, 'figures/cement_vs_strength.png');

% Correlation between variables
R = corrcoef(table2array(data));

figure;
theme light;
heatmap(data.Properties.VariableNames, ...
    data.Properties.VariableNames, R);
title('Correlation Between Concrete Variables');
xlabel('Variables');
ylabel('Variables');
saveas(gcf, 'figures/correlation_heatmap.png');

%% Part C - Data Preparation

X = data{:,1:8};
y = data.Strength;

% Split data into 80% training and 20% testing
rng(1);
cv = cvpartition(size(X,1), 'HoldOut', 0.2);

Xtrain = X(training(cv),:);
ytrain = y(training(cv));

Xtest = X(test(cv),:);
ytest = y(test(cv));

% Check training and testing sizes
size(Xtrain)
size(Xtest)

%% Part D - Train Regression Models

% Linear regression
linearModel = fitlm(Xtrain, ytrain);

% Decision tree regression
treeModel = fitrtree(Xtrain, ytrain);

% Bagged regression trees
forestModel = fitrensemble(Xtrain, ytrain, ...
    'Method', 'Bag', 'NumLearningCycles', 100);

% Predict strength using the testing data
linearPred = predict(linearModel, Xtest);
treePred = predict(treeModel, Xtest);
forestPred = predict(forestModel, Xtest);

%% Part E - Model Evaluation

[mae1, rmse1, r21] = modelMetrics(ytest, linearPred);
[mae2, rmse2, r22] = modelMetrics(ytest, treePred);
[mae3, rmse3, r23] = modelMetrics(ytest, forestPred);

% Compare model performance
Model = {'Linear Regression'; 'Decision Tree'; 'Bagged Trees'};
MAE = [mae1; mae2; mae3];
RMSE = [rmse1; rmse2; rmse3];
R2 = [r21; r22; r23];

results = table(Model, MAE, RMSE, R2);
disp(results);

% Find the best model based on RMSE
[~, bestIndex] = min(RMSE);
disp('Best performing model:');
disp(Model{bestIndex});

%% Part F - Model Visualization

% Predicted versus actual strength
figure;
theme light;
scatter(ytest, forestPred, 'filled');
hold on;
plot([min(ytest) max(ytest)], ...
    [min(ytest) max(ytest)], 'r--');
hold off;
title('Predicted vs Actual Concrete Strength');
xlabel('Actual Strength (MPa)');
ylabel('Predicted Strength (MPa)');
grid on;
saveas(gcf, 'figures/predicted_vs_actual.png');

% Residual plot
residuals = ytest - forestPred;

figure;
theme light;
scatter(forestPred, residuals, 'filled');
yline(0, 'r--');
title('Residual Plot - Bagged Trees');
xlabel('Predicted Strength (MPa)');
ylabel('Residual (MPa)');
grid on;
saveas(gcf, 'figures/residual_plot.png');

% Predictor importance
importance = predictorImportance(forestModel);

figure;
theme light;
bar(importance);
xticks(1:8);
xticklabels(data.Properties.VariableNames(1:8));
xtickangle(45);
title('Predictor Importance - Bagged Trees');
xlabel('Input Variables');
ylabel('Importance');
grid on;
saveas(gcf, 'figures/feature_importance.png');

%% User-Defined Function

function [mae, rmse, r2] = modelMetrics(actual, predicted)

error = actual - predicted;

mae = mean(abs(error));
rmse = sqrt(mean(error.^2));
r2 = 1 - sum(error.^2) / sum((actual - mean(actual)).^2);

end