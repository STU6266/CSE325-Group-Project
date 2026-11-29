# RT-21 — Railway HTTPS Warning Review (29 November 2026)

## Observation

The Railway ASP.NET Core runtime logged:

`Failed to determine the https port for redirect.`

The .NET application listens on internal HTTP port `8080`; the Railway public domain terminates TLS at its own edge. Steven confirmed that the public website opens with HTTPS and without browser certificate warnings.

## Explanation

Microsoft documents that `UseHttpsRedirection()` logs this warning when the server cannot discover an internal HTTPS port. Railway documents automatic TLS certificates for public domains and automatic HTTP-to-HTTPS redirection at its network edge. Its service proxy forwards requests to the app, so the absence of an internal HTTPS listener does not establish that public HTTPS is broken.

- Microsoft: https://learn.microsoft.com/en-us/aspnet/core/security/enforcing-ssl?view=aspnetcore-10.0
- Railway: https://docs.railway.com/networking/public-networking
- Railway security: https://docs.railway.com/enterprise/security
- Railway edge proxy: https://docs.railway.com/networking/edge-networking

## Decision

No urgent code change is needed solely to suppress this specific warning for the **CSE 325 course demo**. Introducing untrusted forwarded-header configuration without verifying the proxy trust boundary could create an unnecessary security risk. Public HTTPS is handled at the Railway edge.

If the app becomes a real production service, verify trusted proxies, forwarded headers, real user email verification, backups and key encryption in a separate hardening review.

**Trello:** The HTTPS review checklist item on RT-21 is complete. Remaining release blockers are David's RT-20/RT-25 results and final sign-off.
