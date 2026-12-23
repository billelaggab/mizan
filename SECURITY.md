# Security Policy

## Supported versions

| Version | Supported |
|---|---|
| 1.0.x | Yes |
| Older versions | No |

## Reporting a vulnerability

Please do not disclose security vulnerabilities in public issues, discussions or pull requests.

1. Use GitHub's private vulnerability reporting from the repository's **Security** tab, if available.
2. If private reporting is unavailable, open a minimal issue asking the maintainer for a private channel without including exploit details or personal data.

The maintainer will acknowledge the report, investigate it and coordinate a fix and disclosure where appropriate.

## Scope

This policy covers the Mizan Android app source code, Android configuration, documentation and the hosted privacy policy in this repository.

## Secrets and release material

The following must never be committed to the repository:

- Android signing keystores (`*.jks`, `*.keystore`) and their passwords.
- `android/key.properties` or copies of Gradle signing properties.
- Production AdMob account credentials or private configuration that is not meant to be public.
- Personal data from crash reports, screenshots or device logs.

Google Play Console account access, AdMob account access and signing-key recovery are outside the scope of this repository; secure those accounts with strong authentication and backups.
