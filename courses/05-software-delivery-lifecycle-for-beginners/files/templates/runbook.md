# Runbook: <service name>

## What this service does
One paragraph.

## How to check it is healthy
```bash
curl -s localhost:3000/health
```
Expected: `{"status":"ok"}`

## Alerts and what they mean
| Alert | Means | First action |
|---|---|---|
| High error rate | | Check logs, then recent deploys |
| Disk above 85% | | Clear old logs, expand volume |
| Service down | | Check process, then restart |

## Restart procedure
```bash
sudo systemctl restart <service>
```
Then verify with the health check above.

## Escalation
Who to call, and after how long.
