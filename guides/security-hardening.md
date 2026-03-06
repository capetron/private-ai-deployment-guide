# Security Hardening Guide for Private AI Deployments

## 1. Network Security

- [ ] Deploy AI infrastructure on a dedicated VLAN or network segment
- [ ] Implement firewall rules allowing only necessary traffic (API port, management)
- [ ] Disable all unnecessary network services on AI servers
- [ ] Use TLS 1.2+ for all API communications
- [ ] Consider mutual TLS (mTLS) for service-to-service communication
- [ ] Implement network monitoring and intrusion detection
- [ ] Block outbound internet access from AI servers (air-gap if possible)
- [ ] Use VPN or zero-trust network access for remote API access

## 2. Authentication and Authorization

- [ ] Require API key or OAuth 2.0 token for all API requests
- [ ] Implement role-based access control (RBAC) for different user groups
- [ ] Enforce MFA for administrative access to AI infrastructure
- [ ] Rotate API keys on a defined schedule (90 days recommended)
- [ ] Log all authentication attempts (successful and failed)
- [ ] Implement rate limiting per user/API key
- [ ] Use service accounts with least-privilege for application integrations

## 3. Data Protection

- [ ] Encrypt model storage at rest (LUKS, BitLocker, or filesystem-level encryption)
- [ ] Encrypt all API traffic in transit (TLS 1.2+)
- [ ] Implement prompt/response logging with PII redaction
- [ ] Define data retention policies for conversation logs
- [ ] Classify data that may be submitted to the AI system
- [ ] Implement DLP rules to prevent sensitive data in prompts (optional guardrail)
- [ ] Ensure model weights are stored with appropriate access controls

## 4. Model Security

- [ ] Verify model integrity via checksums (SHA-256) after download
- [ ] Maintain a software bill of materials (SBOM) for all models
- [ ] Evaluate models for known vulnerabilities before deployment
- [ ] Implement input validation to prevent prompt injection attacks
- [ ] Deploy output filtering/guardrails for sensitive topics
- [ ] Test models against adversarial prompts before production use
- [ ] Document model provenance (source, version, license)

## 5. System Hardening

- [ ] Apply CIS benchmarks to the host operating system
- [ ] Disable unnecessary services and remove unused software
- [ ] Enable automatic security updates for the OS
- [ ] Configure host-based firewall (in addition to network firewall)
- [ ] Implement disk encryption for all volumes
- [ ] Use containers with minimal base images (distroless or Alpine)
- [ ] Run inference processes as non-root users
- [ ] Implement resource limits (CPU, memory, GPU) to prevent DoS

## 6. Monitoring and Logging

- [ ] Log all API requests (timestamp, user, model, token count)
- [ ] Log GPU utilization, memory, and temperature
- [ ] Alert on unusual usage patterns (spike in requests, new models loaded)
- [ ] Monitor for unauthorized access attempts
- [ ] Forward logs to a centralized SIEM
- [ ] Retain logs per compliance requirements (1-7 years)
- [ ] Implement health checks and uptime monitoring

## 7. Compliance Considerations

### HIPAA
- Ensure AI servers are within the HIPAA security boundary
- Log all PHI access through the AI system
- Implement automatic PHI detection and redaction in logs
- Include AI systems in the security risk assessment

### CMMC
- Include AI infrastructure in the SSP and system boundary
- Ensure all 110 NIST 800-171 controls apply to the AI environment
- Document AI-specific risks in the risk assessment

### SOC 2
- Include AI systems in the trust service criteria scope
- Document AI processing controls and monitoring
- Include AI in the annual SOC 2 audit scope

---

*Hardening guide by [Petronella Technology Group](https://petronellatech.com). For security assessments, contact 919-348-4912.*
