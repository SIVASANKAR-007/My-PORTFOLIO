import pymysql
__cnx = None

def get_sql_connection():
    global __cnx
    if __cnx is None:
        __cnx = pymysql.connect(user='root',password='SANKAR@07',
                                host='localhost',
                                database='gs')
    return __cnx