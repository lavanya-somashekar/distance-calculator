# Distance Calculator API

This Ruby on Rails API accepts a `customers.txt` file (JSON lines format), processes customer data, and returns the names and user IDs of customers within 100km of the Mumbai office, sorted by user ID.

## Mumbai Office Coordinates
- Latitude: 19.0590317
- Longitude: 72.7553452

## API Endpoint


### POST `/api/v1/customers/upload`
- **Description:** Upload a `customers.txt` file to filter customers within 100km of Mumbai.
- **Request:**
  - Content-Type: `multipart/form-data`
  - Parameter: `file` (the `customers.txt` file)
  - Each line in the file must be a valid JSON object. The `latitude` and `longitude` fields can be strings or numbers (strings are recommended for compatibility):

    Example line:
    ```json
    {"user_id": 1, "name": "Vivaan Sharma", "latitude": "19.0590317", "longitude": "72.7553452"}
    ```

- **Response:**
  - `200 OK` with JSON: `{ customers: [ { name: string, user_id: integer }, ... ] }`
  - `400 Bad Request` if no file is uploaded
  - `422 Unprocessable Entity` if the file format is invalid

#### Example Request (curl)
```sh
curl -F "file=@customers.txt" http://localhost:3001/api/v1/customers/upload
```

#### Example Response
```json
{
  "customers": [
    { "name": "Alice", "user_id": 1 },
    { "name": "Charlie", "user_id": 3 }
  ]
}
```

## Setup Instructions

1. **Install dependencies:**
   ```sh
   bundle install
   ```
2. **Setup the database:**
   ```sh
   rails db:create db:migrate
   ```
3. **Run the server:**
   ```sh
   rails server
   ```
4. **Run tests:**
   ```sh
   bundle exec rspec
   ```

## Notes
- The API uses the Haversine formula for distance calculation.
- Only customers within 100km of the Mumbai office are returned, sorted by `user_id` ascending.
- The endpoint expects a file in JSON lines format, one customer per line.
