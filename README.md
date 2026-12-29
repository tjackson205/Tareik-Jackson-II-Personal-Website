![Tareik Jackson II — Cloud and Network Engineering, Bowie, Maryland](assets/tareik-network.svg)

<p align="center">
  <a href="#projects">Projects</a> &nbsp; · &nbsp;
  <a href="#experience">Experience</a> &nbsp; · &nbsp;
  <a href="#technical-skills">Technical skills</a> &nbsp; · &nbsp;
  <a href="#leadership">Leadership</a> &nbsp; · &nbsp;
  <a href="https://www.linkedin.com/in/tareik-jackson-ii-80a61724a/">LinkedIn</a> &nbsp; · &nbsp;
  <a href="mailto:tareik.jackson05@gmail.com">Email</a>
</p>

I’m a senior at **Bowie State University** looking for an entry-level role in cloud or network engineering. I like figuring out what’s happening on a network and writing tools that make it easier to see. That’s led me from tracing packets in my home lab to building a passive network sensor on AWS.

**B.S. in Computer Technology** · Expected May 2027 · 3.7 GPA · Adobe Premier Scholar

## Projects

### [Linux health monitor](linux-health-monitor/)

I wrote a Bash script that checks CPU, memory, disk usage, network reachability, and cron status every five minutes. Each run appends a timestamped report to a daily log.

To test the warning logic, I lowered the memory threshold to 10%. The monitor flagged 24.97% usage. After I restored the 80% threshold, the next scheduled report showed a healthy system.

[Read the script](linux-health-monitor/scripts/monitor.sh) · [See the warning test](linux-health-monitor/screenshots/warning.webp) · [See the scheduled run](linux-health-monitor/screenshots/cron.webp)

### AWS passive network sensor

During my 2026 network security internship, I built a sensor on EC2 using YAF. I used Bash and Python to send packet captures to S3 and flow metadata to PostgreSQL on Amazon RDS. That let me query traffic records separately from the raw captures.

### Azure infrastructure and disaster recovery

At Bowie State, I deployed a segmented Azure network with a jumpbox, a domain controller, and a private Windows file server. I synchronized files with Azure File Sync, configured vault backups, and ran a test failover using Azure Site Recovery.

### Network and virtualization home lab

I built a Proxmox VE lab with pfSense and Linux and Windows virtual machines. I configured DHCP, NAT, and firewall rules, then used Wireshark and Linux networking tools to investigate connectivity across network segments.

## Experience

**Network Security Intern · Naval Research Enterprise Internship Program**  
Washington, DC

| Term | What I worked on |
| --- | --- |
| May – July 2026 | Built the AWS network sensor and automated packet capture and flow processing. |
| May – July 2025 | Configured network infrastructure and used Ansible to automate recurring configuration tasks. |
| May 2024 – January 2025 | Automated VM image creation with Packer and built isolated security testing environments using CAPEv2. |

**Optical Science Intern · Science & Engineering Apprentice Program**  
Washington, DC · June – August 2022

I ran optical experiments and wrote Python and MATLAB scripts to collect, analyze, and store measurements.

## Technical skills

| Area | Tools and technologies |
| --- | --- |
| Networking and security | TCP/IP, VLANs, DNS, DHCP, VPNs, routing and switching, pfSense, Wireshark, tcpdump, YAF, SiLK |
| Cloud and virtualization | AWS EC2, S3, RDS, Microsoft Azure, Azure File Sync, Azure Backup, Site Recovery, Proxmox VE |
| Systems and databases | Linux, Windows Server 2022, Active Directory, PostgreSQL |
| Automation and version control | Python, Bash, Ansible, Packer, Git, GitHub, GitLab |

## Leadership

At Bowie State, I serve as **president of Alpha Phi Alpha’s Eta Zeta Chapter** and **Street Team Director for the Campus Activities Board**. I coordinate service projects and campus events, and I lead tours for prospective students and families.

As an assistant camp director in Prince George’s County, I teach introductory Python and cybersecurity through hands-on activities.

---

**Get in touch** · [tareik.jackson05@gmail.com](mailto:tareik.jackson05@gmail.com) · [LinkedIn](https://www.linkedin.com/in/tareik-jackson-ii-80a61724a/)
