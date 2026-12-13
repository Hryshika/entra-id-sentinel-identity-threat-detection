# Playbook: Compromised Cloud Account (Entra ID)

## Purpose
A repeatable process for responding to a suspected compromised identity, triggered by Sentinel detections for password spray, MFA fatigue, or impossible travel.

## Trigger
Sentinel analytics rule alert related to user sign-in activity.

## 1. Triage
- Open the alert and identify the affected user and source IP.
- Review SigninLogs for the user over the past 24 hours.
- Check: IP address, country, device, application, authentication result and MFA outcome.
- Compare against the user's normal sign-in pattern.
- Classify the alert as a false positive, benign true positive, or true positive.

## 2. Containment (true positive)
- Revoke all active sessions for the user.
- Reset the user's password.
- Review registered MFA methods and remove any that are unrecognized.
- Block the malicious source IP using a Conditional Access named location or policy.
- Escalate to the incident response lead if privileged accounts are involved.

## 3. Investigation
- Determine whether any sign-in succeeded from the suspicious source.
- Review AuditLogs for role changes, new app consents, or MFA method changes.
- Check for post-compromise activity such as mailbox rules or unusual file access.
- Identify other accounts targeted from the same IP.

## 4. Recovery
- Re-enable the account after verifying the user's identity out of band.
- Confirm MFA registration is correct and current.
- Monitor the account closely for 7 days.

## 5. Documentation and Lessons Learned
- Record the timeline, actions taken and outcome in an incident report.
- Recommend preventive controls, for example:
  - Enforce MFA for all users through Conditional Access
  - Block legacy authentication
  - Enable number matching for authenticator prompts
  - Tune detection thresholds based on observed false positives

## MITRE ATT&CK Mapping
- T1110: Brute Force
- T1621: Multi-Factor Authentication Request Generation
- T1078.004: Valid Accounts: Cloud Accounts

## Framework Alignment
- NIST CSF: Detect (DE) and Respond (RS) functions
