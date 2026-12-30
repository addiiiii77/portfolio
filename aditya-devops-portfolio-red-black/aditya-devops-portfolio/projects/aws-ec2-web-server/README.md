# Project 01 — Deploy a Website on AWS EC2

**Level:** Beginner  
**Stack:** AWS EC2 · Ubuntu Server · Apache · HTML

## Goal
Launch an Ubuntu EC2 virtual machine, install Apache, and serve a small static web page over HTTP.

> This is a practical lab guide and starter code. It is not evidence of a completed deployment until you perform the steps, verify the website, and add your own screenshots.

## Architecture
`Browser → Internet → EC2 Public IPv4 → Security Group (HTTP/80) → Apache → index.html`

## 1. Launch an EC2 instance
- Open AWS Console → EC2 → Launch instance.
- Choose an Ubuntu Server LTS image.
- Choose an instance type eligible for your account's current free-tier offer, if available.
- Create or select a key pair and store the private key safely.
- Use a security group that allows SSH (TCP 22) from **your own IP only** and HTTP (TCP 80) from `0.0.0.0/0`.
- Launch the instance.

Review current AWS pricing before launching. Free-tier eligibility and limits can change; stop or terminate resources you no longer need.

## 2. Connect over SSH
From PowerShell, go to the folder containing your `.pem` file and run (replace placeholders):

```powershell
ssh -i ".\\your-key.pem" ubuntu@YOUR_EC2_PUBLIC_IP
```

If Windows reports a permissions issue with the key, use Windows file properties to restrict access to your account, or consult the AWS SSH connection instructions for your setup.

## 3. Install Apache
Run on the Ubuntu instance:

```bash
sudo apt update
sudo apt install apache2 -y
sudo systemctl enable --now apache2
sudo systemctl status apache2
```

## 4. Deploy the sample page
Copy the included `index.html` to the Apache web root. If you are running commands from the project directory on the instance:

```bash
sudo cp index.html /var/www/html/index.html
sudo chown www-data:www-data /var/www/html/index.html
```

Alternatively, create `/var/www/html/index.html` with a text editor and paste the sample HTML from this folder.

## 5. Verify
Open `http://YOUR_EC2_PUBLIC_IP` in a browser. You should see the sample page. If it does not load, check:
- EC2 instance is running and has a public IPv4 address.
- Security group inbound rule allows TCP 80.
- Apache is active: `sudo systemctl status apache2`.
- Server firewall rules, if enabled.

## 6. Useful commands
```bash
sudo systemctl status apache2
sudo systemctl restart apache2
sudo systemctl stop apache2
sudo journalctl -u apache2 --no-pager -n 50
curl -I http://localhost
```

## 7. Evidence to add to your portfolio
After you successfully complete the lab, save your own screenshots in the `screenshots/` folder:
1. EC2 instance details (hide public IP if sharing publicly).
2. Apache service status showing active.
3. Your deployed page in a browser.

Then update the project status on your portfolio from “Starter project” to “Completed” only after verifying it.

## Cleanup
When finished, terminate the EC2 instance if you no longer need it. Check the EC2 Volumes page for any EBS volumes that remain and review billing. A stopped instance can still incur charges for attached storage and other resources.

## Sample page
The `index.html` file in this folder is a simple page you can deploy.
