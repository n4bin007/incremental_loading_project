from etl.raw.load_raw import load_raw_data
from etl.stg.transform import transform_data
from etl.final.load_final import (
    load_dimensions,
    load_fact,
    truncate_staging
)

if __name__ == "__main__":

    # Step 1: Load raw CSV into staging table
    print("Loading raw data into staging...")
    load_raw_data()

    # Step 2: Clean and transform staging data
    print("Transforming staging data...")
    transform_data()

    # Step 3: Load dimension tables
    print("Loading dimension tables...")
    load_dimensions()

    # Step 4: Load fact table
    print("Loading fact table...")
    load_fact()

    # Step 5: Clear staging tables
    print("Clearing staging table...")
    truncate_staging()

    print("Pipeline Completed Successfully!")