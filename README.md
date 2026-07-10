
# 🔍 Nginx Log Analyser Project for [roadmap.sh](https://roadmap.sh/)

This is my solution to the [Nginx Log Analyser project](https://roadmap.sh/projects/nginx-log-analyser) in the [DevOps roadmap](https://roadmap.sh/devops) from [roadmap.sh](https://roadmap.sh/)

**Table of Contents**
- [References](#references)
- [Project Requirements](#project-requirements)
- [Prerequisites](#prerequisites)
- [How To Use](#how-to-use)
- [Author](#author)

## References

- [man awk](https://www.man7.org/linux/man-pages/man1/awk.1p.html)
- [man sort](https://www.man7.org/linux/man-pages/man1/sort.1.html)
- [man uniq](https://www.man7.org/linux/man-pages/man1/uniq.1.html)
- [man head](https://www.man7.org/linux/man-pages/man1/head.1.html)

## Project Requirements

Create a shell script that reads the log file and provides the following information:
- [x] Top 5 IP addresses with the most requests
- [x] Top 5 most requested paths
- [x] Top 5 response status codes
- [x] Top 5 user agents

Here is an example of what the output should look like:
```text
Top 5 IP addresses with the most requests:
45.76.135.253 - 1000 requests
142.93.143.8 - 600 requests
178.128.94.113 - 50 requests
43.224.43.187 - 30 requests
178.128.94.113 - 20 requests

Top 5 most requested paths:
/api/v1/users - 1000 requests
/api/v1/products - 600 requests
/api/v1/orders - 50 requests
/api/v1/payments - 30 requests
/api/v1/reviews - 20 requests

Top 5 response status codes:
200 - 1000 requests
404 - 600 requests
500 - 50 requests
401 - 30 requests
304 - 20 requests
```

## Prerequisites

- Linux OS (AlamLinux 9.5 Minimal)

## How To Use

0. Clone the repository
```bash
git clone https://github.com/torshin5ergey/roadmapsh-nginx-log-analyser.git
cd roadmapsh-nginx-log-analyser
```
1. Ensure the `nginx-log-analyser.sh` script is executable
```bash
chmod +x nginx-log-analyser.sh
```
2. Run the script
   - Analyse the default log file:
   ```bash
   ./nginx-log-analyser.sh
   ```
   - Analyse a custom log file:
   ```bash
   ./nginx-log-analyser.sh /var/log/nginx/myapp-access.log
   ```

## Author

Sergey Torshin [@torshin5ergey](https://github.com/torshin5ergey)
