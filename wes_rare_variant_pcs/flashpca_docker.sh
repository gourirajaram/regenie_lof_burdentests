 
#on the UKB-RAP ttyd tool 
docker pull nikhilmilind/flashpca2 #downloads newer image for the docker image
docker images #to check if required docker image is created
docker save docker.io/nikhilmilind/flashpca2:latest | gzip > flashpca2.tar.gz
ls -l #check that the created .tar.gz file is in the root directory
dx upload flashpca2.tar.gz
