# MiptShop

## How to run? 

### Linux update
```bash
sudo apt update
sudo apt upgrade
```
### JDK installation
```
sudo apt install openjdk-11-jdk
```

check whether it's installed
```
java -version
```
### Maven installation
```
sudo apt install maven
```
check whether it's installed
```
mvn -version
```

### MySQL installation
```
sudo apt install mysql-server
sudo mysql_secure_installation
```
If you have no option to set password(on modern systems):
```
sudo mysql
ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY 'YourNewStrongPassword';
FLUSH PRIVILEGES;
EXIT;

# try to rerun:
mysql -u root -p # it should ask a 'YourNewStrongPassword'
```

### Tomcat installation
check official web site [Apache Tomcat](https://tomcat.apache.org/download-90.cgi)
```
wget https://dlcdn.apache.org/tomcat/tomcat-9/v9.0.117/bin/apache-tomcat-9.0.117.tar.gz
tar -xvf apache-tomcat-9.0.117.tar.gz
sudo mv -r apache-tomcat-9.0.117/* /opt/tomcat9
sudo chmod +x /opt/tomcat9/bin/*.sh

nano ~/.bashrc

# make at the end of the file
# export CATALINA_HOME=/opt/tomcat9

source ~/.bashrc
```

### Set password 
open src/main/java/com/shop/dao/DBConnection.java
and set user, by default it root, and 'YourNewStrongPassword'
```
private static final String USER     = "root";
private static final String PASSWORD = "1111";
```

### Deployment
```
mysql -u root -p < database/init.sql

mvn clean package
cp target/miptshop.war $CATALINA_HOME/webapps/
$CATALINA_HOME/bin/startup.sh
```

page will be available on [http://localhost:8080/miptshop/](http://localhost:8080/miptshop/)

**shutdown**
```
$CATALINA_HOME/bin/shutdown.sh
```
### Clear SQL data base
```
mysql -u root -p

# DROP DATABASE miptshop;
# EXIT;

# rerun again:
# mysql -u root -p < database/init.sql
```