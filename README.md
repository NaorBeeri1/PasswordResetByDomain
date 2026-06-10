# Password Reset By Domain

A highly dynamic, multi-domain Active Directory administration utility engineered to locate and reset user accounts across an entire Active Directory forest. 

The script intelligently resolves inputs as either a `SamAccountName` or a `mail` attribute, applies domain-tailored password complexities using an integrated hash-map matrix, enforces standard security lifecycles, and automatically pipe-logs the execution details to a standalone text report.

## Features
* **Smart Identity Resolution:** Evaluates administrative input strings dynamically to filter accounts via standard username string sequences or corporate SMTP mail maps.
* **Cross-Forest Iteration:** Crawls across all trusted domains within the discovered forest (`Get-ADForest`) to safely target accounts across isolated directory clusters.
* **Domain-Specific Password Mapping:** Utilizes a custom hash table structure to bind precise, contextual complexity rules or standard default passwords to specific organizational boundaries.
* **Comprehensive Account Remediation:** Resets the target credentials securely via secure system streams, forces a change flag sequence upon the next user logon attempt, and automatically clears active lock statuses (`LockedOut`).
* **Text Reporting Sandbox:** Bypasses missing reporting components by writing execution confirmations straight to a secure local text block, instantly opening the results in Notepad for administrative visibility.

## Prerequisites
* **Windows OS** with PowerShell 5.1+
* **RSAT Active Directory Tools** installed (`ActiveDirectory` module)
* **Forest-wide Administrative Privileges** to execute object adjustments across multi-domain target targets.

## Usage
1. Execute the script from an elevated administrative PowerShell environment.
2. Provide either the target user's **Username** or their **Email Address** at the interactive input console request prompt.
3. The script will automatically parse your forest domains, apply the mapped matching policy password, handle compliance flags, and launch a localized Notepad output tracking document (`Password_Reset_Result.txt`) validating completion.
