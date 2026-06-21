 Automated Incident Response & Active Defense System

 Project Overview
 I believe the best way to understand Network Security and Operating Systems is by building real-world defensive mechanisms. In this project, I successfully configured an automated threat detection and response pipeline.

  Tech Stack Used
 *SIEM: Wazuh Manager & Agent
 *OS / Servers: Ubuntu Server, Kali Linux
 *Security Control: UFW Firewall

 The Scenario & Workflow
1. The Attack: Simulated an SSH Brute-Force attack using Hydra from an external machine (Kali Linux).
2. Detection: Configured Wazuh agents on the Ubuntu server to monitor log events and detect repeated authentication failures.
3. Active Defense: Implemented an Active Defense script where the Wazuh manager instantly triggered the UFW firewall to drop the attacker's IP upon detecting the breach.
4. Automated Recovery: Set a timeout rule to automatically unblock the IP after 60 seconds.
