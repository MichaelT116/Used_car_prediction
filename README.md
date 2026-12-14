# Project Overview
This project explores the factors influencing used vehicle prices in the United States and develops machine learning models to predict used vehicle list prices.

The project combines SQL for exploration with Python for exploratory data analysis, data preprocessing, feature engineering, and predictive modeling. Multiple ML models were developed and compared, with a tuned XGBoost model achieving the strongest documented performance.

# Tools and Technologies
- Programming: Python
- Database: MySQL
- Data Analysis: pandas, NumPy
- Data Visualization: Matplotlib, Seaborn
- Machine Learning: scikit-learn, XGBoost
- Environment: Jupyter Notebook, VS Code

# Dataset
The project uses the US Used Cars Dataset (https://www.kaggle.com/datasets/ananaymital/us-used-cars-dataset) from Kaggle.

The dataset contains used vehicle listing information, including prices, mileage, vehicle specifications, manufacturer, model years, and other listing attributes.

# Project Workflow
1. SQL Database and Exploration
- Used MySQL to create a database and import the vehicle listing data.
- SQL queries were used to explore pricing patterns and relationships, including:
    - Average vehicle prices by manufacturer.
    - Price differences across mileage categories.
    - Relationships between vehicle age and average price. 
    - Average prices by manufacturer and vehicle age.
    - Days on market across vehicle age categories.
    - Relationships between owner count and days on market.

A smaller table was created for exploratory analysis due to database connection limitations when working with the larger dataset.

2. Python Exploratory Data Analysis
- Used Python to analyze the dataset and identify patterns in vehicle pricing.

- Areas explored include:
    - Missing values and data distributions.
    - Relationships between price and numerical features such as horsepower, engine displacement, and mileage.
    - Pricing differences across body types and manufacturers.
    - Relationships between vehicle characteristics and average listing price.

Matplotlib and Seaborn were used to visualize distributions, correlations, and pricing patterns.

3. Data Preprocessing and Feature Engineering
- Prepared the data for machine learning by:
    - Removing identifiers and free-text columns that were not needed for modeling.
    - Handling missing numerical and categorical values.
    - Converting vehicle specifications and measurements into numerical formats.
    - Encoding categorical variables.
    - Applying feature transformations and scaling using scikit-learn preprocessing pipelines.

4. Machine Learning and Model Evaluation
- Developed and compared multiple regression models to predict used vehicle prices:
    - Random Forest Regressor
    - Tuned Random Forest Regressor
    - XGBoost Regressor
    - Tuned XGBoost Regressor

- Models were evaluated using:
    - MAE: Mean Absolute Error
    - RMSE: Root Mean Squared Error
    - R2: Coefficient of Determination

The tuned XGBoost model achieved the strongest documented performance among the models evaluated.

5. Model Pipeline
- A reusable ML pipeline combining preprocessing and the XGBoost model was saved as `used_car_price_prediction_pipeline.pkl`.

The saved pipeline was reloaded successfully in the notebook.