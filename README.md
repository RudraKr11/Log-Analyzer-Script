# Log Analyzer Script

This project is a simple Bash script that analyzes web server log files and generates a readable summary of activity and errors. It is designed to give quick insights into traffic patterns and system health using standard Unix tools.

---

## Features

* Total number of requests
* Top 5 IP addresses making requests
* Top 5 most requested URLs
* HTTP status code breakdown
* Error rate calculation
* Basic alert if error rate is high

---

## Project Structure

```
log-analyzer/
│
├── log_analyzer.sh   # Main script
├── sample.log        # Sample input file (not required)
├── reports/          # Generated reports
└── .gitignore
```

---

## How to Run

### 1. Clone the repository

```
git clone https://github.com/RudraKr11/Log-Analyzer-Script.git
cd Log-Analyzer-Script
```

### 2. Give execute permission

```
chmod +x log_analyzer.sh
```

### 3. Run the script

```
./log_analyzer.sh
```

---

## Example Output

```
LOG ANALYZER REPORT
--------------------
Total Requests: 10

Top IPs:
192.168.1.1
192.168.1.2

Top URLs:
/index.html

Error Rate: 40%
High error rate!
```

---

## Notes

* The script works with standard Nginx/Apache access log formats.
* Make sure the log file path inside the script is correct.
* Reports are automatically saved in the `reports/` directory.

---

## Author

Rudra
