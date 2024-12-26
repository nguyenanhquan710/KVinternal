pabot --processes 3 -T -d Out --variable env:staging --i KMA Testsuites
::robot --output original.xml --variable env:staging --i KMA Testsuites                          
::robot --rerunfailed original.xml --output rerun.xml --variable env:staging --i KMA Testsuites  
::rebot --merge original.xml rerun.xml                       
