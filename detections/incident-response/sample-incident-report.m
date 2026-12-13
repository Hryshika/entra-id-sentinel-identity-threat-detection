# Incident Report: Password Spray Against Entra ID Test Tenant

- Date: [DATE OF YOUR SIMULATION]
- Severity: Medium
- Status: Closed (lab simulation)
- Analyst: [YOUR NAME]

## Summary
A simulated password spray attack was run against [NUMBER] test accounts from a single IP address. Microsoft Sentinel detected the activity through a custom KQL analytics rule. The response followed the compromised account playbook, and no accounts were compromised.

## Timeline (times from SigninLogs and Sentinel)
- [TIME]: First failed sign-in attempt recorded
- [TIME]: Last failed sign-in attempt recorded
- [TIME]: Sentinel alert generated
- [TIME]: Alert triaged and classified as true positive
- [TIME]: Containment actions completed

## Detection
- Rule: detections/password-spray.kql
- Data source: SigninLogs
- Indicators: ResultType 50126, multiple distinct users from one source IP

## Analysis
- Distinct accounts targeted: [NUMBER]
- Successful sign-ins from the source IP: [NUMBER, likely 0]
- Source IP: [REDACTED]

## Actions Taken
- Reviewed sign-in logs for all targeted accounts
- Confirmed no successful authentication from the source
- Blocked the source IP in a Conditional Access named location
- Documented findings per the compromised account playbook

## Root Cause
Test accounts were exposed to repeated authentication attempts from an untrusted source. [ADD ANY LAB-SPECIFIC CAUSE, for example, MFA not enforced on some accounts.]

## Recommendations
- Enforce MFA for all users through Conditional Access
- Block legacy authentication protocols
- Enable Entra Smart Lockout with tuned thresholds
- Add an analytic for repeated failures followed by a success from the same IP

## MITRE ATT&CK
- T1110.003: Brute Force: Password Spraying
