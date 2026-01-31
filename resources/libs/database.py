# acesso ao banco de dados.
from robot.api.deco import  keyword
from pymongo import MongoClient
import bcrypt

cliente = MongoClient('mongodb+srv://QA:xperience@cluster0.zgtxjsk.mongodb.net/?appName=Cluster0')

db = cliente['markdb']

# Exclui o usuário.
@keyword('Remove user from database')
def remove_user(email):
    users = db['users']
    users.delete_many({'email': email})
    print('romoving user by ' + email)



# Inserir um novo usuario no banco
@keyword('Insert user from database')
def insert_user(user):
  
    hash_pass = bcrypt.hashpw(user['password'].encode('utf-8'), bcrypt.gensalt(8))
  
    doc={
        'name': user['name'],
        'email': user['email'],
        'password': hash_pass
    }

    users = db['users']
    users.insert_one(doc)
    print(user) 