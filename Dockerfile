# Sử dụng Tomcat base image
FROM tomcat:9.0-jdk17

# Xóa app mặc định ROOT
RUN rm -rf /usr/local/tomcat/webapps/ROOT

# Copy WAR từ dist (NetBeans build ra)
COPY dist/bai7_2_thelast.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080
CMD ["catalina.sh", "run"]
