## Setup

1. [Install Pluto](https://pluto-lang.org/docs/Getting%20Started#apt-repository) to make `libpluto.so` available.
2. Update your Apache2 config, e.g.:
```
<VirtualHost *:80>
	ServerName YOUR_DOMAIN_HERE
	DocumentRoot /var/www/YOUR_DOMAIN_HERE
</VirtualHost>
<Directory /var/www/YOUR_DOMAIN_HERE>
	RewriteEngine on
	RewriteCond %{REQUEST_FILENAME} -f
	RewriteRule ^(.*).pluto$ /pluto_backend/invoke.php [E=INVOKE_FILENAME:%{REQUEST_FILENAME}]
	RewriteCond %{REQUEST_FILENAME} -f
	RewriteRule ^(.*).plutw$ /pluto_backend/invoke.php [E=INVOKE_FILENAME:%{REQUEST_FILENAME}]
	RewriteCond %{REQUEST_FILENAME}\.pluto -f
	RewriteRule ^(.*)$ /pluto_backend/invoke.php [E=INVOKE_FILENAME:%{REQUEST_FILENAME}.pluto]
	RewriteCond %{REQUEST_FILENAME}\.plutw -f
	RewriteRule ^(.*)$ /pluto_backend/invoke.php [E=INVOKE_FILENAME:%{REQUEST_FILENAME}.plutw]
	RewriteCond %{REQUEST_FILENAME} -d
	RewriteCond %{REQUEST_FILENAME}index\.pluto -f
	RewriteRule ^(.*)$ /pluto_backend/invoke.php [E=INVOKE_FILENAME:%{REQUEST_FILENAME}index.pluto]
	RewriteCond %{REQUEST_FILENAME} -d
	RewriteCond %{REQUEST_FILENAME}index\.plutw -f
	RewriteRule ^(.*)$ /pluto_backend/invoke.php [E=INVOKE_FILENAME:%{REQUEST_FILENAME}index.plutw]
</Directory>
```

## What is .plutw?

This file extension indicates that the file should be processed by [pluto-templating-engine](https://github.com/PlutoLang/pluto-templating-engine), allowing for _code_ like this:
```twig
<p>Hello from {{ _SERVER.REQUEST_URI }}</p>
```

See also: [example.plutw](example.plutw).

## Docker

You can test this project with Docker; run:
```
docker build -t pluto-backend .
docker run --rm -it -p 8080:80 pluto-backend
```
Then visit: <http://localhost:8080/example.plutw>
