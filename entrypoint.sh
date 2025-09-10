#!/usr/bin/env sh
set #!/usr/bin/env sh
set -e

# Write a fresh flag (not stored in git)
if [ ! -f /opt/flag.txt ]; then
  RAND="$(tr -dc 'A-Z0-9' </dev/urandom | head -c 8)"
  echo "FLAG{DAY4_NEXUS_${RAND}}" > /opt/flag.txt
  chmod 644 /opt/flag.txt
fi

# Hand off to the real Nexus launcher
exec /opt/sonatype/nexus/bin/nexus run
-e

# Write a fresh flag (not stored in git)
if [ ! -f /opt/flag.txt ]; then
  RAND="$(tr -dc 'A-Z0-9' </dev/urandom | head -c 8)"
  echo "FLAG{DAY4_NEXUS_${RAND}}" > /opt/flag.txt
  chmod 644 /opt/flag.txt
fi

# Hand off to the real Nexus launcher
exec /opt/sonatype/nexus/bin/nexus run
