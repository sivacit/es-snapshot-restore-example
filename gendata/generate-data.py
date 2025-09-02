import json
from faker import Faker

fake = Faker()
with open("patients-bulk-10k.ndjson", "w") as f:
    for i in range(1, 10001):
        pid = f"pat-{i:05d}"
        action = {"index": {"_index": "hc-patients", "_id": pid}}
        patient = {
            "patient_id": pid,
            "name": fake.name(),
            "gender": fake.random_element(["male", "female"]),
            "birthDate": fake.date_of_birth(minimum_age=0, maximum_age=100).isoformat(),
            "address": {
                "city": fake.city(),
                "state": fake.state_abbr(),
                "country": "IN",
                "postalCode": fake.postcode()
            }
        }
        f.write(json.dumps(action) + "\n")
        f.write(json.dumps(patient) + "\n")
