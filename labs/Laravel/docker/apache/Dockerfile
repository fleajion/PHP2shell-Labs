FROM httpd:2.4-bookworm

RUN sed -i \
        -e '/^#LoadModule proxy_module /s/^#//' \
        -e '/^#LoadModule proxy_fcgi_module /s/^#//' \
        -e '/^#LoadModule rewrite_module /s/^#//' \
        -e 's#^DocumentRoot ".*"#DocumentRoot "/var/www/html/public"#' \
        -e 's#^<Directory "/usr/local/apache2/htdocs">#<Directory "/var/www/html/public">#' \
        -e 's#    AllowOverride None#    AllowOverride All#' \
        /usr/local/apache2/conf/httpd.conf \
    && printf '\nInclude conf/extra/laravel.conf\n' >> /usr/local/apache2/conf/httpd.conf

COPY laravel.conf /usr/local/apache2/conf/extra/laravel.conf
