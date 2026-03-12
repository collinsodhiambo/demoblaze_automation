# DemoBlaze E-Commerce Automation Project

This repository contains an automated testing suite for the [DemoBlaze](https://www.demoblaze.com/) e-commerce website and a sample API. It demonstrates web UI automation using SeleniumLibrary and API automation using RequestsLibrary.

## Project Structure
* `tests/` - Contains the Robot Framework test suites (`web_automation.robot`, `api_automation.robot`).
* `resources/` - Contains `common.robot` for shared variables (like URLs and Browser configurations) and setup/teardown keywords.
* `results/` - Automatically generated execution reports and logs (ignored via `.gitignore`).

## Prerequisites
To run this project, you need the following installed:
* Python (3.7 or higher)
* A web browser (Google Chrome is the default)
* The corresponding browser driver (e.g., `chromedriver`) added to your system PATH.

## Installation

1. Clone this repository:
   ```bash
   git clone <your-repository-url>
   cd demoblaze_automation
   ```

2. (Optional but recommended) Create and activate a virtual environment:
   ```bash
   python -m venv venv
   source venv/bin/activate  # On Windows use: venv\Scripts\activate
   ```

3. Install the required libraries:
   ```bash
   pip install robotframework robotframework-seleniumlibrary robotframework-requests
   ```
   *(Alternatively, run `pip install -r requirements.txt` if you generated a requirements file).*

## Running the Tests

To execute the entire test suite (both Web and API tests), run the following command from the root directory:
```bash
robot -d results tests/
```
*Note: The `-d results` flag ensures all logs, output XML, and HTML reports are cleanly routed into the `results/` folder.*

## Known Limitations & Assumptions
* **Public Test Environment:** DemoBlaze is a public demo application. Occasional latency, server errors, or database lag may cause intermittent test failures outside the control of the automation script.
* **Database Synchronization:** A mandatory `Sleep 3s` was introduced after user registration to allow the backend database time to synchronize the new user before attempting login.
* **Alert Inconsistencies:** The text for JavaScript alerts on DemoBlaze can occasionally change or feature inconsistent punctuation. The script utilizes `Handle Alert` to bypass strict string matching where necessary.
