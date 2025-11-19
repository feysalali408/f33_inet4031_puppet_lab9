# Install Apache
package { 'apache2':
  ensure => installed,
}

# Install PHP
package { 'php':
  ensure  => installed,
  require => Package['apache2'],
  notify  => Service['apache2'],
}

# Install remaining PHP modules
package { 'libapache2-mod-php':
  ensure  => installed,
  require => Package['php'],
}

package { 'php-cli':
  ensure  => installed,
  require => Package['php'],
}

package { 'php-mysql':
  ensure  => installed,
  require => Package['php'],
}

# Create phpinfo.php file
file { '/var/www/html/phpinfo.php':
  source  => '/home/f33/f33_inet4031_puppet_lab9/phpinfo.php',
  require => Package['apache2'],
  notify  => Service['apache2'],
}

# Start and enable Apache service
service { 'apache2':
  ensure  => running,
  enable  => true,
  require => [Package['apache2'], Package['php']],
}

# Install MariaDB (MySQL server)
package { 'mariadb-server':
  ensure => installed,
}

# Enable MariaDB service
service { 'mariadb':
  ensure  => running,
  enable  => true,
  require => Package['mariadb-server'],
}
