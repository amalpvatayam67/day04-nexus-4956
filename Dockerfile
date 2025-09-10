# Day 4: CVE-2024-4956 in Nexus Repository 3 (vulnerable < 3.68.1)
# Advisory confirms: specially crafted URL can download arbitrary files pre-auth. 
# We'll run 3.68.0 and drop a flag at /opt/flag.txt.
# Ports: Nexus listens on 8081 by default.
FROM sonatype/nexus3:3.68.0

USER root
# our tiny wrapper writes a random flag then starts Nexus
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

EXPOSE 8081
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
