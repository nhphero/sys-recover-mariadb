sudo rm -rf sst
chmod -R 777 sst
sudo chmod -R 777 sst
docker-compose  up 
docker-compose down -v && docker-compose up 
sudo su 
docker-compose down -v && docker-compose up 
docker-compose ps
docker-compose down -v && docker-compose up 
sudo su
docker exec mariadb-recovered-container mysqldump -u root -p'root' --all-databases > final-backup.sql
docker exec -it mariadb-recovered-container /bin/bash
sudo chown -R 999:999 sst/.sst/
cd sst/.sst/
ls -lh ./*.ibd | head
cd ..
sudo chown -R 999:999 sst
nano docker-compose.yml
docker-compose exec db ctms@002dprod@002dclient@002d1 users
docker-compose exec db recover.sh ctms@002dprod@002dclient@002d1 users
docker-compose exec db bash
docker-compose exec db recover.sh ctms@002dprod@002dclient@002d1 users
docker-compose exec db bash
1
docker-compose exec db bash
docker-compose exec db recover.sh ctms@002dprod@002dclient@002d1 users
docker-compose exec db bash
docker-compose exec db recover.sh ctms@002dprod@002dclient@002d1 users
docker-compose exec db recover.sh ctms@002dprod@002dclient@002d1 bpm_approval_stage
docker-compose exec db recover.sh ctms@002dprod@002dclient@002d1 bpm_approval_stage_user
docker-compose exec db recover.sh ctms@002dprod@002dclient@002d1 bpm_approval_comment
docker-compose exec db recover.sh ctms@002dprod@002dclient@002d1 ctms_contract
chmod +x recover.sh 
docker-compose down -v && docker-compose up -d
docker-compose down -v && docker-compose up 
sudo rm -rf new/*
docker-compose down -v && docker-compose up 
docker-compose down -v --remove-orphans && docker-compose up 
rm -rf new/*
sudo rm -rf new/*
docker-compose down -v --remove-orphans && docker-compose up 
sudo rm -rf new/*
docker-compose down -v --remove-orphans && docker-compose up 
sudo rm -rf new/*
docker-compose down -v --remove-orphans && docker-compose up 
sudo rm -rf new/*
docker-compose down -v --remove-orphans && docker-compose up 
sudo rm -rf new/*
docker-compose down -v --remove-orphans && docker-compose up 
