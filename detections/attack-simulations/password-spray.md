# Simulation: Password Spray Against Entra ID

## Objective
Verify that Microsoft Sentinel detects a password spray attack: a single source IP attempting failed sign-ins against many different user accounts.

## Environment
- Microsoft Entra ID tenant (lab) with [NUMBER] test user accounts
- Microsoft Sentinel workspace connected to the Entra ID Sign-in logs data connector
- Detection rule: detections/password-spray.kql
- All accounts and data are synthetic. No production systems were involved.

## Method
1. Created [NUMBER] test users (for example, test.user1 to test.user8) with MFA enabled on a subset.
2. From a single IP address, attempted sign-in at the Microsoft login portal using one incorrect password against each test account.
3. Repeated the attempts across all accounts to exceed the detection thresholds (at least 5 distinct users and 10 failed attempts within one hour).
4. Waited for the sign-in logs to ingest into Sentinel, then ran the detection query.

## Expected Telemetry
- SigninLogs entries with ResultType 50126 (invalid username or password)
- Multiple distinct UserPrincipalName values sharing one IPAddress
- Short time window between attempts

## Results
- Failed attempts generated: [NUMBER]
- Distinct accounts targeted: [NUMBER]
- Log ingestion delay before events appeared: [MINUTES]
- Detection query returned the source IP: [YES / NO]
- Analytics rule created an alert: [YES / NO], after [MINUTES]

## Tuning
- [Describe any threshold you changed and why, or write "No changes needed."]

## Detection Limitations
- Low-and-slow sprays spread across many hours may stay under the threshold.
- Attackers using many rotating IPs would not group under one IPAddress.
- Entra Smart Lockout may stop attempts before the volume threshold is reached.

## MITRE ATT&CK
- T1110.003: Brute Force: Password Spraying

## Evidence
See screenshots/password-spray-alert.png
