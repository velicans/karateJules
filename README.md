# Karate Test for Petstore API

This project contains a Karate test suite for verifying the Petstore API.

## Endpoint Tested

The test suite targets the following endpoint:

- `GET https://petstore.swagger.io/v2/store/inventory`

The test asserts that the endpoint returns a `200 OK` status.

## Prerequisites

- Java 8 or higher
- Apache Maven

## How to Run the Tests

To run the tests, execute the following command from the root of the project:

```bash
mvn test
```