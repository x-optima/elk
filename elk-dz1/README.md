# Домашнее задание к занятию "ELK" - Кучин Виталий



### Инструкция по выполнению домашнего задания

   1. Сделайте `fork` данного репозитория к себе в Github и переименуйте его по названию или номеру занятия, например, https://github.com/имя-вашего-репозитория/git-hw или  https://github.com/имя-вашего-репозитория/7-1-ansible-hw).
   2. Выполните клонирование данного репозитория к себе на ПК с помощью команды `git clone`.
   3. Выполните домашнее задание и заполните у себя локально этот файл README.md:
      - впишите вверху название занятия и вашу фамилию и имя
      - в каждом задании добавьте решение в требуемом виде (текст/код/скриншоты/ссылка)
      - для корректного добавления скриншотов воспользуйтесь [инструкцией "Как вставить скриншот в шаблон с решением](https://github.com/netology-code/sys-pattern-homework/blob/main/screen-instruction.md)
      - при оформлении используйте возможности языка разметки md (коротко об этом можно посмотреть в [инструкции  по MarkDown](https://github.com/netology-code/sys-pattern-homework/blob/main/md-instruction.md))
   4. После завершения работы над домашним заданием сделайте коммит (`git commit -m "comment"`) и отправьте его на Github (`git push origin`);
   5. Для проверки домашнего задания преподавателем в личном кабинете прикрепите и отправьте ссылку на решение в виде md-файла в вашем Github.
   6. Любые вопросы по выполнению заданий спрашивайте в чате учебной группы и/или в разделе “Вопросы по заданию” в личном кабинете.
   
Желаем успехов в выполнении домашнего задания!
   
### Дополнительные материалы, которые могут быть полезны для выполнения задания

1. [Руководство по оформлению Markdown файлов](https://gist.github.com/Jekins/2bf2d0638163f1294637#Code)

---

### Задание 1
1) В Яндекс Облаке создана ВМ.
2) При помощи ansible playbook1.yml разворачиваем стек ELK + NGINX + FILEBEAT. 
3) Читаем сначала cluster_name командой curl -X GET '93.77.183.163:9200/_cluster/health?pretty'. Его название \"docker-cluster\"потому что устнаовлен из контейнера.
4) Изменить параметр можно только перезапустив новый контейнер.Пишем новый плейбук playbook_change_cluster_name.yml.    
6) Пару раз запустим для проверки работы. Параметр случайным образом меняется.   


Ссылка на Ansible playbook1.yml    

<a href="../playbook1.yml" target="_blank"> Файл playbook1.yml</a> 

Ссылка на Ansible playbook_change_cluster_name.yml  

<a href="../playbook_change_cluster_name.yml" target="_blank"> Файл playbook_change_cluster_name.yml</a> 


Скриншоты.  
![Задание 1. Скриншот 1](screenshots/scr1_1.png)  
![Задание 1. Скриншот 2](screenshots/scr1_2.png)  
![Задание 1. Скриншот 3](screenshots/scr1_3.png)  
![Задание 1. Скриншот 4](screenshots/scr1_4.png)  


### Задание 2

1) Kibana работает.  
2) В DevTools->Console слева пишем запрос "GET /_cluster/health?pretty", нажимаем кнопку Pay, справа получаем ответ.



Скриншоты.  
![Задание 2. Скриншот 1](screenshots/scr2_1.png)  
![Задание 2. Скриншот 2](screenshots/scr2_2.png)




### Задание 3
1) В плейбуке Logstash настроен.  
2) Проверим, что nginx работает и сгенерируем трафик curl http://93.77.183.163:8080.  
3) В Kibana настроим DataView.  
4) Просмотрим логи в Discover.  

Скриншоты.  
![Задание 3. Скриншот 1](screenshots/scr3_1.png)  
![Задание 3. Скриншот 2](screenshots/scr3_2.png)  
![Задание 3. Скриншот 3](screenshots/scr3_3.png)  


### Задание 4
1) Filebeat настроен в плейбуке.



Скриншоты.  
![Задание 4. Скриншот 1](screenshots/scr4_1.png)  

### Задание 5*
1) Создаём новую ВМ в Яндекс Облаке.  
2) Создаем новый плейбук и разворачиваем в нём стек:   

### Архитектура
| **POSTGRESQL** | **FILEBEAT** | **LOGSTASH** | **ELASTICSEARCH** | **KIBANA** |
|----------------|--------------|--------------|-------------------|------------|
| **Генерирует SQL логи**<br>`log_statement=all`<br>`INSERT, SELECT, UPDATE...` | **Собирает логи**<br>`/var/log/postgresql/*.log`<br>`log_app=postgres-filebeat` | **Парсит GROK**<br>`pg_timestamp \| pg_pid \| user \| db \| pg_message`<br>`app=postgresql` | **Хранит индексы**<br>`postgres-logs-2026.02.07`<br>`JSON документы` | **Визуализирует**<br>`http://62.84.119.128:5601`<br>`Discover \| Dashboard \| Maps` |
  
3) - Запущены 5 контейнеров: elasticsearch, postgres, filebeat, logstash, kibana    
     
   - Созданы PostgreSQL логи: /opt/postgres/logs/postgresql-*.log (0644)  
     
   - Filebeat читает логи и передаёт в Logstash:5044  
     
   - Logstash парсит данные при помощи шаблона GROK (time|pid|info|level|msg)  
     
   - Elasticserach получает данные postgres-logs-2026.02.07  
     
   - Kibana: http://62.84.119.128:5601/app/discover  
          Индекс : postgres-logs-*  
          Фильтр : app:"postgresql"  


Ссылка на Ansible playbook_postgresql.yml

<a href="../playbook_postgresql.yml" target="_blank"> Файл playbook_postgresql.yml</a> 


Скриншоты.  
![Задание 5. Скриншот 1](screenshots/scr5_1.png)  
![Задание 5. Скриншот 2](screenshots/scr5_2.png)
![Задание 5. Скриншот 3](screenshots/scr5_3.png)  
![Задание 5. Скриншот 4](screenshots/scr5_4.png)
![Задание 5. Скриншот 5](screenshots/scr5_5.png)  
![Задание 5. Скриншот 6](screenshots/scr5_6.png)  

