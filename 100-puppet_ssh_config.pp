# This is a puppet manifest for SecurePay's infrastructure. 
# It makes sure that all users are forced to use a private ssh key and at no point should ssh server authention fall back to password authentication which is less secure.
# 
include stdlib

file_line { 'Decline Password Authentication':
ensure => present,
path => '/home/mk/.ssh/config',
line   => 'PasswordAuthentication no',
match  => '^#?\s*PasswordAuthentication',
}

file_line { 'Identity file location':
ensure => present,
path   => '/home/mk/.ssh/config',
line   => 'IdentityFile ~/.ssh/school',
match  => '^#?\s*IdentityFile',
}

file_line { 'Limit authentication to set identities only':
ensure => present,
path   => '/home/mk/.ssh/config',
line   => '    IdentitiesOnly yes',
match  => '^#?\s*IdentitiesOnly',
}


