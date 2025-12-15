whoami
uname -a 
[200~lsb_release -a || cat /etc/os-release~
lsb_release -a || cat /etc/os-release
apt update && apt upgrade -y
apt install nginx -y
systemctl start nginx
systemctl enable nginx
systemctl status nginx
ды
ls
mkdir -p /var/www/static-site/{css,images}
ls
cd /var/www/static-site/
ls
cd ..
nano /var/www/static-site/index.html
nano /var/www/static-site/css/style.css
curl -o /var/www/static-site/images/nginx.png https://nginx.org/nginx.png
nano /etc/nginx/sites-available/static-site
ln -s /etc/nginx/sites-available/static-site /etc/nginx/sites-enabled/
rm /etc/nginx/sites-enabled/default
nginx -t
systemctl reload nginx
