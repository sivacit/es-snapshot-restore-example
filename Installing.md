# Installing Kibana

Here’s how to fix it cleanly on Ubuntu Noble (24.04) (and newer systems that enforce trusted.gpg.d):

1. Fetch and store the Elastic GPG key
```
sudo mkdir -p /usr/share/keyrings
wget -qO - https://artifacts.elastic.co/GPG-KEY-elasticsearch | \
  sudo gpg --dearmor -o /usr/share/keyrings/elasticsearch-keyring.gpg
```
📦 2. Update your APT repo definition

Edit (or recreate) /etc/apt/sources.list.d/elastic-7.x.list so it looks like this:
```
deb [signed-by=/usr/share/keyrings/elasticsearch-keyring.gpg] https://artifacts.elastic.co/packages/7.x/apt stable main
```

🔄 3. Refresh and install
```
sudo apt-get update
sudo apt-get install kibana=7.4.2
```

If you only need the latest 7.x version (not pinned to 7.4.2):
```
sudo apt-get install kibana
```
✅ 4. Verify key presence
```
apt-key list | grep Elastic
```
# (won’t show if you used keyrings — instead:)
```
gpg --no-default-keyring --keyring /usr/share/keyrings/elasticsearch-keyring.gpg --list-keys
```