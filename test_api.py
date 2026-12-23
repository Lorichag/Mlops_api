import os
import requests
import pandas as pd

path_kedro = "/home/loric/Documents/MLops/Mlops_Projet/notebooks/purchase-predict/data/03_primary"
dataset = pd.read_csv(os.path.join(path_kedro, "primary.csv"))
dataset = dataset.drop(["user_session", "user_id", "purchased"], axis=1)

dataset.sample(n=10).to_json()

response =requests.post(
    "http://34.173.193.6:80/predict",  # Remplacer par l'adresse IP de l'instance Docker
    json=dataset.sample(n=10).to_json(),
)

print(response.status_code)
print(response.json())